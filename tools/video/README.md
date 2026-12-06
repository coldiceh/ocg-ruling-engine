# 真客户端录屏

在 Linux 准备 Python、NumPy、Pillow、Xvfb、xdotool、ffmpeg、g++、make、git、Irrlicht 和 YGOPro 所需的系统开发库。客户端需要自行准备已安装游戏中的字体、纹理和卡图，仓库不再分发整套游戏美术。

```bash
python3 build/runtime.py build/after --profile upstream-fixed
bash tools/video/build_ygopro_client.sh build/after/src/core /tmp/ygopro-after "$GAME_ASSETS"
python3 tools/video/record_replay.py --client /tmp/ygopro-after --script-dir build/after/script --db build/after/db --out /tmp/after.mp4 issues/7965/qa7965_after.yrp
```

修前需换用 `upstream-original`。脚本会在虚拟屏幕打开真正的游戏客户端，检测录像结束或客户端报错，再输出 MP4。引擎脚本错误本身属于某些修前局面的观察结果。
