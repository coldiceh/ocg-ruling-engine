#!/usr/bin/env python3
"""Record YGOPro replays (.yrp) as MP4 with the real YGOPro client on a virtual X screen (Xvfb).

usage:
  record_replay.py --out OUT.mp4 --script-dir DIR --db DIR [--client DIR] [options] REPLAY.yrp [REPLAY2.yrp ...]
  record_replay.py --out OUT.mp4 --script-dir DIR --db DIR --steps @CLICKS.txt PUZZLE.lua   (puzzle mode)

  --script-dir  engine card scripts (the script/ folder the replay was recorded with)
  --db          folder with cards.cdb and strings.conf (or give --cdb / --strings separately)
  --client      client folder: ygopro binary + textures/ fonts/ pics/ lflist.conf system.conf
                (set --client or YGOPRO_CLIENT to the matching build)
  --lua         puzzle script of a single-mode replay; default: the file named in the replay
                ("./single/<name>.lua"), looked up next to the .yrp
  Several replays are recorded one after another (one client run each) and joined into OUT.mp4.

How it works: every client run gets a fresh folder (client files linked, scripts/database/puzzle
copied in, system.conf with the window size), an Xvfb screen of the same size whose framebuffer
is mapped as a file (-fbdir), and the client is started with "-r replay/<name>.yrp", its own
command-line switch for opening a replay. The script watches the framebuffer:
  start: as soon as the duel field is drawn (both LP bars visible) and the menu fade-outs are
         over, the client is paused (SIGSTOP), ffmpeg x11grab is started, and the client resumes
         once ffmpeg is capturing, so the video starts on the opening board and misses no frame.
  end:   the client ends a replay with its message box "录像结束。" and waits for OK. When a message
         box is fully drawn the recording runs on for --hold seconds, ffmpeg is stopped, and OK is
         clicked inside Xvfb (xdotool), which closes the client (exit-on-return of "-r").
         A message box with another text (a card's hint message, or "Error occurs." when the
         replay does not fit the scripts/core) is held, clicked away and reported; recording goes
         on in a new segment that is joined to the first. "Error occurs." makes the run fail (ok=false).
The text checks use the reference pictures record_replay_ref/msgbox_{end,error}_<W>x<H>.png; without
them (other sizes) any message box after which the client exits counts as the end.

Puzzle mode (for checks that live in a menu, not in a replay): give a .lua puzzle instead of a .yrp
plus --steps; the client opens it with "-s" (single mode, the human plays every decision), the
recording starts the same way, then the click script is played inside Xvfb with the mouse pointer
drawn, and the recording stops when the script ends. Steps: "move X Y" (hover: card text and
tooltip show), "click X Y", "wait SECONDS", "park" (pointer to the top-right corner); separated by
";" or newlines, "#" starts a comment, "@FILE" reads them from a file. Coordinates are screen pixels
of the --size window, so a click script only fits the size it was written for.

Requires: Xvfb, xdotool, xsetroot, ffmpeg (libx264), python3 numpy + Pillow.
"""
import argparse
import json
import lzma
import mmap
import os
import re
import shutil
import signal
import struct
import subprocess
import sys
import tempfile
import threading
import time

import numpy as np
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT_CLIENT = os.environ.get("YGOPRO_CLIENT", os.path.join(os.getcwd(),"client"))
REF_DIR = os.path.join(HERE, "record_replay_ref")
BASE_W, BASE_H = 1024, 640          # GAME_WINDOW_WIDTH/HEIGHT: the client's layout is scaled from this
CLIENT_LINKS = ("ygopro", "textures", "fonts", "pics", "lflist.conf", "sound")

REPLAY_ID_YRP1, REPLAY_ID_YRP2 = 0x31707279, 0x32707279
REPLAY_COMPRESSED, REPLAY_TAG, REPLAY_SINGLE_MODE = 0x1, 0x2, 0x8


def log(msg):
    print(f"[record_replay {time.strftime('%H:%M:%S')}] {msg}", file=sys.stderr, flush=True)


# ---------------------------------------------------------------- replay file
def read_yrp_info(path):
    raw = open(path, "rb").read()
    rid, version, flag, seed, datasize, _ = struct.unpack("<6I", raw[:24])
    props = raw[24:32]
    if rid not in (REPLAY_ID_YRP1, REPLAY_ID_YRP2):
        raise SystemExit(f"{path}: not a YGOPro replay (id {rid:#x})")
    off = 80 if rid == REPLAY_ID_YRP2 else 32
    data = raw[off:]
    if flag & REPLAY_COMPRESSED:
        d = props[0]
        lc, lp, pb = d % 9, (d // 9) % 5, d // 45
        dict_size = struct.unpack("<I", props[1:5])[0]
        dec = lzma.LZMADecompressor(format=lzma.FORMAT_RAW, filters=[
            {"id": lzma.FILTER_LZMA1, "dict_size": dict_size, "lc": lc, "lp": lp, "pb": pb}])
        data = dec.decompress(data, max_length=datasize)
    names = 4 if flag & REPLAY_TAG else 2
    o = names * 40 + 16
    info = {"version": hex(version), "flag": hex(flag), "single": bool(flag & REPLAY_SINGLE_MODE), "script": None}
    if info["single"]:
        slen = struct.unpack("<H", data[o:o + 2])[0]
        script = data[o + 2:o + 2 + slen].decode("utf-8", "replace")
        if not script.startswith("./single/") or "/" in script[9:] or "\\" in script[9:]:
            raise SystemExit(f"{path}: puzzle path {script!r} is not ./single/<name>.lua")
        info["script"] = script[9:]
    return info


# ---------------------------------------------------------------- screen
class Framebuffer:
    """The Xvfb screen as a numpy view of its -fbdir XWD file (no X round trips)."""

    def __init__(self, path):
        self.f = open(path, "rb")
        self.mm = mmap.mmap(self.f.fileno(), 0, access=mmap.ACCESS_READ)
        h = struct.unpack(">25I", self.mm[:100])
        header_size, byte_order, bpp, bpl, ncolors = h[0], h[7], h[11], h[12], h[19]
        self.w, self.h = h[4], h[5]
        if bpp != 32:
            raise RuntimeError(f"framebuffer has {bpp} bits per pixel, expected 32 (use a 24-bit screen)")
        px = np.frombuffer(self.mm, dtype=np.uint8, count=self.h * bpl, offset=header_size + ncolors * 12)
        self.px = px.reshape(self.h, bpl)[:, :self.w * 4].reshape(self.h, self.w, 4)   # live view, no copy
        self.channels = [2, 1, 0] if byte_order == 0 else [1, 2, 3]

    def crop(self, x0, y0, x1, y1):
        return self.px[y0:y1, x0:x1][:, :, self.channels].astype(np.int16)    # a copy of the current pixels

    def save(self, path):
        Image.fromarray(self.px[:, :, self.channels]).save(path)


class Layout:
    """Where the client draws the things the script looks for (game.cpp Resize/ResizeWin, base 1024x640)."""

    def __init__(self, w, h):
        xs, ys = w / BASE_W, h / BASE_H
        # LP bars (DrawMisc: base x 330-625 and 689-985, y 10-30); sample their middle
        self.lp = [(int(360 * xs), int(15 * ys), int(600 * xs), int(26 * ys)),
                   (int(715 * xs), int(15 * ys), int(960 * xs), int(26 * ys))]
        # wMessage: ResizeWin(490, 200, 840, 340) keeps its 350x140 size and moves its centre
        self.mx, self.my = int((490 + 175) * xs - 175), int((200 + 70) * ys - 70)
        self.msg = (self.mx, self.my, self.mx + 350, self.my + 140)
        self.ok = (self.mx + 175, self.my + 117)      # btnMsgOK (130,105)-(220,130), centre
        ref = os.path.join(REF_DIR, f"msgbox_end_{w}x{h}.png")
        self.ref = np.array(Image.open(ref).convert("RGB"), dtype=np.int16) if os.path.exists(ref) else None
        err = os.path.join(REF_DIR, f"msgbox_error_{w}x{h}.png")        # "Error occurs." (MSG_RETRY)
        self.err = np.array(Image.open(err).convert("RGB"), dtype=np.int16) if os.path.exists(err) else None

    def field_started(self, fb):
        for x0, y0, x1, y1 in self.lp:
            c = fb.crop(x0, y0, x1, y1).reshape(-1, 3)
            red = (c[:, 0] > 60) & (c[:, 0] > 2.5 * c[:, 1]) & (c[:, 2] < 40)     # red bar, yellow digits on it
            if red.mean() < 0.6:
                return False
        return True

    @staticmethod
    def _text_iou(box, ref):
        dark = box[20:100, 20:330].mean(2) < 90
        ref_dark = ref[20:100, 20:330].mean(2) < 90
        return (dark & ref_dark).sum() / max(1, (dark | ref_dark).sum())

    def message_box(self, fb):
        """None, or 'end' / 'error' / 'other' / 'box' (box: no reference picture for this size)."""
        box = fb.crop(*self.msg)
        title, button = box[1:19, 1:349], box[105:130, 130:220]
        if self.ref is not None:
            if np.abs(title - self.ref[1:19, 1:349]).mean() > 14 or np.abs(button - self.ref[105:130, 130:220]).mean() > 14:
                return None
            if self._text_iou(box, self.ref) > 0.7:
                return "end"
            if self.err is not None and self._text_iou(box, self.err) > 0.7:
                return "error"
            return "other"
        t = title.reshape(-1, 3).mean(0)
        b = button.reshape(-1, 3).astype(float)
        bm = b.mean(0)
        if not (t[2] > t[0] + 25 and t[2] > t[1] + 25 and t.mean() < 110):     # active caption: dark blue
            return None
        if not (abs(bm[0] - bm[1]) < 8 and abs(bm[1] - bm[2]) < 8 and 110 < bm.mean() < 190):
            return None
        return "box"


# ---------------------------------------------------------------- processes
class Segment:
    """One ffmpeg x11grab capture."""

    def __init__(self, display, size, fps, crf, path, mouse=False):
        self.path = path
        cmd = ["ffmpeg", "-hide_banner", "-loglevel", "error", "-y",
               "-f", "x11grab", "-draw_mouse", "1" if mouse else "0", "-framerate", str(fps), "-video_size", size,
               "-i", f"{display}.0+0,0",
               "-c:v", "libx264", "-preset", "veryfast", "-crf", str(crf), "-pix_fmt", "yuv420p",
               "-movflags", "+faststart", "-progress", "pipe:1", "-stats_period", "0.1", path]
        self.p = subprocess.Popen(cmd, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        self.started = threading.Event()
        self.err = []
        threading.Thread(target=self._progress, daemon=True).start()
        threading.Thread(target=lambda: self.err.extend(self.p.stderr.read().decode("utf-8", "replace").splitlines()),
                         daemon=True).start()

    def _progress(self):
        for line in self.p.stdout:
            m = re.match(rb"(frame|out_time_us)=(\d+)", line)
            if m and int(m.group(2)) > 0:
                self.started.set()

    def wait_started(self, timeout=15):
        if not self.started.wait(timeout):
            raise RuntimeError(f"ffmpeg did not start capturing: {' | '.join(self.err[-5:])}")

    def stop(self):
        if self.p.poll() is None:
            try:
                self.p.stdin.write(b"q")
                self.p.stdin.flush()
                self.p.stdin.close()
            except BrokenPipeError:
                pass
            try:
                self.p.wait(30)
            except subprocess.TimeoutExpired:
                self.p.send_signal(signal.SIGINT)
                self.p.wait(10)
        if self.p.returncode not in (0, 255) or not os.path.exists(self.path):
            raise RuntimeError(f"ffmpeg failed ({self.p.returncode}): {' | '.join(self.err[-5:])}")


def free_display():
    for n in range(91, 200):
        if not os.path.exists(f"/tmp/.X{n}-lock") and not os.path.exists(f"/tmp/.X11-unix/X{n}"):
            return f":{n}"
    raise RuntimeError("no free X display number")


def xdotool(display, *args):
    subprocess.run(["xdotool", *args], env={**os.environ, "DISPLAY": display}, check=False,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def duration(path):
    r = subprocess.run(["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", path],
                       capture_output=True, text=True)
    try:
        return round(float(r.stdout.strip()), 2)
    except ValueError:
        return None


# ---------------------------------------------------------------- one replay
def prepare_run_dir(args, src, info, run):
    client = os.path.abspath(args.client)
    for name in CLIENT_LINKS:
        if os.path.exists(os.path.join(client, name)):
            os.symlink(os.path.join(client, name), os.path.join(run, name))
    if not os.path.exists(os.path.join(run, "ygopro")):
        raise SystemExit(f"{client}: no ygopro binary")
    w, h = args.size.split("x")
    conf = open(os.path.join(client, "system.conf"), encoding="utf-8").read()
    conf = re.sub(r"(?m)^window_width = .*$", f"window_width = {w}", conf)
    conf = re.sub(r"(?m)^window_height = .*$", f"window_height = {h}", conf)
    conf = re.sub(r"(?m)^window_maximized = .*$", "window_maximized = 0", conf)
    open(os.path.join(run, "system.conf"), "w", encoding="utf-8").write(conf)
    # engine files are copied, never linked or changed
    shutil.copy(args.cdb, os.path.join(run, "cards.cdb"))
    shutil.copy(args.strings, os.path.join(run, "strings.conf"))
    shutil.copytree(args.script_dir, os.path.join(run, "script"))
    os.makedirs(os.path.join(run, "replay"))
    os.makedirs(os.path.join(run, "single"))
    name = os.path.basename(src)
    if not info["puzzle_mode"]:
        shutil.copy(src, os.path.join(run, "replay", name))
    missing_pics = []
    if info["single"]:
        lua = src if info["puzzle_mode"] else \
            args.lua or os.path.join(os.path.dirname(os.path.abspath(src)), info["script"])
        if not os.path.exists(lua):
            raise SystemExit(f"puzzle script {info['script']} not found (looked for {lua}; give --lua)")
        shutil.copy(lua, os.path.join(run, "single", info["script"]))
        codes = sorted(set(re.findall(r"Debug\.AddCard\((\d+)", open(lua, encoding="utf-8").read())))
        missing_pics = [c for c in codes if not os.path.exists(os.path.join(client, "pics", c + ".jpg"))]
    return "replay/" + name, missing_pics


def parse_steps(text):
    """Click script for puzzle mode: 'move X Y', 'click X Y', 'wait SECONDS', 'park'; ';' or newlines, '#' comments."""
    if text.startswith("@"):
        text = open(text[1:], encoding="utf-8").read()
    steps = []
    for raw in re.split(r"[;\n]", text):
        cmd = raw.split("#", 1)[0].replace(",", " ").split()
        if not cmd:
            continue
        if cmd[0] in ("move", "click") and len(cmd) == 3:
            steps.append((cmd[0], int(cmd[1]), int(cmd[2])))
        elif cmd[0] == "wait" and len(cmd) == 2:
            steps.append(("wait", float(cmd[1])))
        elif cmd == ["park"]:
            steps.append(("park",))
        else:
            raise SystemExit(f"bad step: {raw.strip()!r}")
    return steps


def run_steps(display, steps, park, cl):
    for st in steps:
        if cl.poll() is not None:
            raise RuntimeError(f"client exited ({cl.returncode}) during the click script")
        if st[0] == "wait":
            time.sleep(st[1])
        elif st[0] == "park":
            xdotool(display, "mousemove", str(park[0]), str(park[1]))
        elif st[0] == "move":
            xdotool(display, "mousemove", str(st[1]), str(st[2]))
        else:
            xdotool(display, "mousemove", str(st[1]), str(st[2]))
            time.sleep(0.25)                 # let the client see the pointer arrive (hover) before the click
            xdotool(display, "click", "1")


def record_one(args, src, out_path, work, steps=None):
    puzzle_mode = src.lower().endswith(".lua")
    if puzzle_mode:
        info = {"single": True, "script": os.path.basename(src), "puzzle_mode": True}
    else:
        info = read_yrp_info(src)
        info["puzzle_mode"] = False
    run = tempfile.mkdtemp(prefix="run-", dir=work)
    rel, missing_pics = prepare_run_dir(args, src, info, run)
    if missing_pics:
        log(f"warning: no card picture in {args.client}/pics for {', '.join(missing_pics)}")
    w, h = (int(v) for v in args.size.split("x"))
    lay = Layout(w, h)
    display = free_display()
    fbdir = os.path.join(run, "fb")
    os.makedirs(fbdir)
    procs = {}
    result = {("puzzle_file" if puzzle_mode else "replay"): os.path.abspath(src), "puzzle": info["script"],
              "messages": []}
    segments = []
    try:
        procs["xvfb"] = subprocess.Popen(["Xvfb", display, "-screen", "0", f"{w}x{h}x24", "-fbdir", fbdir,
                                          "-nolisten", "tcp", "-noreset"],
                                         stdout=subprocess.DEVNULL, stderr=open(os.path.join(run, "xvfb.log"), "w"))
        fbfile = os.path.join(fbdir, "Xvfb_screen0")
        t0 = time.time()
        while subprocess.run(["xdpyinfo", "-display", display], capture_output=True).returncode != 0 \
                or not os.path.exists(fbfile):
            if time.time() - t0 > 15 or procs["xvfb"].poll() is not None:
                raise RuntimeError(f"Xvfb {display} did not start")
            time.sleep(0.1)
        fb = Framebuffer(fbfile)
        park = (w - 1, 0)                    # pointer out of the way: no hover effects on cards or buttons
        xdotool(display, "mousemove", str(park[0]), str(park[1]))
        if puzzle_mode:                      # the client window has no cursor of its own: show an arrow
            subprocess.run(["xsetroot", "-cursor_name", "left_ptr"], env={**os.environ, "DISPLAY": display},
                           check=False, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        env = {**os.environ, "DISPLAY": display, "LANG": "C.UTF-8", "LC_ALL": "C.UTF-8"}
        # the client decodes strings with mbsrtowcs after setlocale(LC_CTYPE, ""): without a UTF-8
        # locale every Chinese text (buttons, messages, card names) comes out empty
        client_log = open(os.path.join(run, "client.log"), "w")
        launch = ["./ygopro", "-s", info["script"]] if puzzle_mode else ["./ygopro", "-r", rel]
        procs["client"] = cl = subprocess.Popen(launch, cwd=run, env=env,
                                                stdout=client_log, stderr=subprocess.STDOUT)
        t0 = time.time()
        while not lay.field_started(fb):
            if cl.poll() is not None:
                raise RuntimeError(f"client exited ({cl.returncode}) before the duel field was drawn")
            if time.time() - t0 > 60:
                raise RuntimeError("duel field not drawn within 60 s (replay could not be opened?)")
            time.sleep(0.005)
        time.sleep(args.settle)               # menu/replay-list windows fade out over 10 frames
        os.kill(cl.pid, signal.SIGSTOP)
        t_start = time.time()
        seg = Segment(display, args.size, args.fps, args.crf, os.path.join(run, "seg0.mp4"), mouse=puzzle_mode)
        segments.append(seg)
        seg.wait_started()
        time.sleep(args.lead)
        os.kill(cl.pid, signal.SIGCONT)
        log(f"{os.path.basename(src)}: recording on {display}")
        if puzzle_mode:                      # the click script ends the recording; the duel just waits for input
            run_steps(display, steps, park, cl)
            seg.stop()
            result["messages"].append({"t": round(time.time() - t_start, 2), "kind": "steps done"})
        while not puzzle_mode:
            if cl.poll() is not None:
                raise RuntimeError(f"client exited ({cl.returncode}) during the replay")
            if time.time() - t_start > args.timeout:
                fb.save(os.path.join(run, "timeout.png"))
                raise RuntimeError(f"no end of replay after {args.timeout} s (screen saved to {run}/timeout.png)")
            kind = lay.message_box(fb)
            if kind is None:
                time.sleep(0.05)
                continue
            t_box = round(time.time() - t_start, 2)
            snap = os.path.join(run, f"message{len(result['messages'])}.png")
            fb.save(snap)
            time.sleep(args.hold)
            os.kill(cl.pid, signal.SIGSTOP)
            seg.stop()
            if kind == "end":
                result["messages"].append({"t": t_box, "kind": "end"})
                os.kill(cl.pid, signal.SIGCONT)
                break
            # another message: keep going in a new segment, then click OK
            nxt = Segment(display, args.size, args.fps, args.crf, os.path.join(run, f"seg{len(segments)}.mp4"))
            nxt.wait_started()
            os.kill(cl.pid, signal.SIGCONT)
            xdotool(display, "mousemove", str(lay.ok[0]), str(lay.ok[1]), "click", "1")
            xdotool(display, "mousemove", str(park[0]), str(park[1]))
            try:
                cl.wait(2.0)
            except subprocess.TimeoutExpired:
                pass
            if cl.poll() is not None:          # that box was the end after all (OK closed the client)
                nxt.stop()
                result["messages"].append({"t": t_box, "kind": "end" if kind == "box" else "end (text not recognised)",
                                           "screen": snap})
                break
            result["messages"].append({"t": t_box, "kind": kind, "screen": snap})
            if kind == "error":
                log(f"error: the client says 'Error occurs.' at {t_box} s: the replay does not fit these scripts/core")
            else:
                log(f"warning: message box at {t_box} s that is not the end of the replay (screen: {snap})")
            segments.append(nxt)
            seg = nxt
        # close the client the normal way (OK on the end message), then make sure it is gone
        if cl.poll() is None and not puzzle_mode:
            xdotool(display, "mousemove", str(lay.ok[0]), str(lay.ok[1]), "click", "1")
            try:
                cl.wait(5)
            except subprocess.TimeoutExpired:
                cl.terminate()
        parts = [s.path for s in segments]
        if len(parts) == 1:
            shutil.move(parts[0], out_path)
        else:
            concat(parts, out_path, work)
        for i, m in enumerate(result["messages"]):      # keep the screens of unexpected message boxes
            if m.get("screen"):
                keep = f"{os.path.splitext(out_path)[0]}.message{i}.png"
                shutil.copy(m["screen"], keep)
                m["screen"] = keep
        err_log = os.path.join(run, "error.log")
        if os.path.exists(err_log):
            result["client_error_log"] = open(err_log, encoding="utf-8", errors="replace").read().strip()[-2000:]
        result.update({"ok": any(m["kind"].startswith("end") or m["kind"] == "steps done" for m in result["messages"])
                       and not any(m["kind"] == "error" for m in result["messages"]),
                       "video": out_path, "seconds": duration(out_path)})
        if args.keep_run_dir:
            result["run_dir"] = run
        return result
    finally:
        for s in segments:
            if s.p.poll() is None:
                s.p.kill()
        for key in ("client", "xvfb"):
            p = procs.get(key)
            if p and p.poll() is None:
                try:
                    os.kill(p.pid, signal.SIGCONT)
                except ProcessLookupError:
                    pass
                p.terminate()
                try:
                    p.wait(5)
                except subprocess.TimeoutExpired:
                    p.kill()


def concat(parts, out_path, work):
    lst = os.path.join(work, f"concat-{os.getpid()}-{time.time_ns()}.txt")
    with open(lst, "w") as f:
        for p in parts:
            f.write("file '%s'\n" % os.path.abspath(p).replace("'", "'\\''"))
    r = subprocess.run(["ffmpeg", "-hide_banner", "-loglevel", "error", "-y", "-f", "concat", "-safe", "0",
                        "-i", lst, "-c", "copy", "-movflags", "+faststart", out_path], capture_output=True, text=True)
    if r.returncode != 0:
        raise RuntimeError(f"joining {len(parts)} parts failed: {r.stderr[-500:]}")


# ---------------------------------------------------------------- main
def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("replays", nargs="+", help=".yrp replay(s), or .lua puzzle(s) played with --steps; "
                                               "several are recorded in order and joined")
    ap.add_argument("--steps", action="append", default=[],
                    help="click script for a .lua puzzle, inline or @file (one per puzzle, in order)")
    ap.add_argument("--out", required=True, help="output .mp4")
    ap.add_argument("--script-dir", required=True, help="card script folder the replay was recorded with")
    ap.add_argument("--db", help="folder with cards.cdb and strings.conf")
    ap.add_argument("--cdb", help="cards.cdb (default: DB/cards.cdb)")
    ap.add_argument("--strings", help="strings.conf (default: DB/strings.conf)")
    ap.add_argument("--client", default=DEFAULT_CLIENT, help=f"client folder (default {DEFAULT_CLIENT})")
    ap.add_argument("--lua", help="puzzle .lua for a single-mode replay (only with one replay)")
    ap.add_argument("--size", default="1280x720", help="window/video size (default 1280x720)")
    ap.add_argument("--fps", type=int, default=30)
    ap.add_argument("--crf", type=int, default=18, help="x264 quality (default 18)")
    ap.add_argument("--hold", type=float, default=3.0, help="seconds kept after a message box is fully shown")
    ap.add_argument("--lead", type=float, default=0.5, help="seconds of the opening board before the replay runs")
    ap.add_argument("--settle", type=float, default=0.4, help="seconds for the client's menu fade-outs")
    ap.add_argument("--timeout", type=float, default=600, help="max seconds per replay")
    ap.add_argument("--keep-parts", action="store_true", help="keep each replay's own MP4 next to OUT")
    ap.add_argument("--keep-run-dir", action="store_true", help="keep the temporary client folders")
    args = ap.parse_args()
    if args.db:
        args.cdb = args.cdb or os.path.join(args.db, "cards.cdb")
        args.strings = args.strings or os.path.join(args.db, "strings.conf")
    if not (args.cdb and args.strings):
        ap.error("give --db, or --cdb and --strings")
    if args.lua and len(args.replays) > 1:
        ap.error("--lua works with one replay only")
    puzzles = [r for r in args.replays if r.lower().endswith(".lua")]
    if len(puzzles) != len(args.steps):
        ap.error(f"{len(puzzles)} puzzle(s) but {len(args.steps)} --steps")
    steps_list = [parse_steps(t) for t in args.steps]
    if not re.fullmatch(r"\d+x\d+", args.size):
        ap.error("--size is WxH")
    for p in (args.script_dir, args.cdb, args.strings, *args.replays):
        if not os.path.exists(p):
            ap.error(f"not found: {p}")
    out = os.path.abspath(args.out)
    os.makedirs(os.path.dirname(out), exist_ok=True)
    work = tempfile.mkdtemp(prefix="ygo-record-")
    results, parts = [], []
    try:
        for i, yrp in enumerate(args.replays):
            part = out if len(args.replays) == 1 else \
                os.path.join(os.path.dirname(out), f"{os.path.splitext(os.path.basename(out))[0]}"
                             f"-{os.path.splitext(os.path.basename(yrp))[0]}.mp4")
            steps = steps_list.pop(0) if yrp.lower().endswith(".lua") else None
            res = record_one(args, yrp, part, work, steps)
            results.append(res)
            parts.append(part)
            if not res["ok"]:
                break
        ok = all(r["ok"] for r in results) and len(results) == len(args.replays)
        if len(args.replays) > 1 and ok:
            concat(parts, out, work)
            if not args.keep_parts:
                for p in parts:
                    os.remove(p)
                for r in results:
                    r["video"] = None
        summary = {"ok": ok, "out": out if ok else None, "seconds": duration(out) if ok else None,
                   "client": os.path.abspath(args.client), "script_dir": os.path.abspath(args.script_dir),
                   "cdb": os.path.abspath(args.cdb), "replays": results}
        print(json.dumps(summary, ensure_ascii=False, indent=1))
        return 0 if ok else 1
    finally:
        if not args.keep_run_dir:
            shutil.rmtree(work, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())
