# Q&A 21883

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | No.27 重型战舰-准无畏舰(8387138)、月读命(34853266) |
| 官方页面 | [Q&A 21883](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21883&request_locale=ja) |
| 改动的文件 | c8387138.lua |

## 官方裁定

官方：重型战舰战斗破坏月读命、被月读命变成里侧守备后，即使战斗阶段结束时被停战协定翻回表侧，也不能发动升阶效果。

## 现状（修前）

修前：停战协定连锁结束后，原版仍询问是否发动战舰的升阶效果，接受后会特殊召唤十阶机械族。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa21883_before.yrp](qa21883_before.yrp)（配套的局面脚本是同名 .lua）
- [视频](before.mp4) · [动图](before.gif)



## 原因

战舰的战斗破坏登记在月读命进墓地时才触发，这时战舰已经是里侧，原脚本照样登记了升阶条件。补丁在登记时要求战舰表侧。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c8387138.lua
+++ b/c8387138.lua
@@ -32,6 +32,7 @@
 end
 aux.xyz_number[8387138]=27
 function c8387138.regop(e,tp,eg,ep,ev,re,r,rp)
+	if not e:GetHandler():IsFaceup() then return end
 	e:GetHandler():RegisterFlagEffect(8387138,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_BATTLE,0,1)
 end
 function c8387138.spcon(e,tp,eg,ep,ev,re,r,rp)
```

## 修后

- 录像：[qa21883_after.yrp](qa21883_after.yrp)
- [视频](after.mp4) · [动图](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。

## 客户端录屏

看战斗阶段结束后的怪兽。修前场上换成阶级 10 的超量怪兽，修后仍是阶级 4 的重型战舰。这段可以讲升阶的结果。完整视频可分别看修前 11–14 秒和修后 10–13 秒。

| [修前视频](before.mp4) | [修后视频](after.mp4) |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)
