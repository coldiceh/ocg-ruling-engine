# Q&A 8390

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 魔之卡组破坏病毒(35027493)、剑之指挥(12197543) |
| 官方页面 | [Q&A 8390](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=8390&request_locale=ja) |
| 改动的文件 | c12197543.lua |

## 官方裁定

自己发动的魔之卡组破坏病毒的效果（确认对方用对方回合计算3回合内抽到的卡，破坏其中攻击力1500以下的怪兽）正在适用时，对方在抽卡阶段通常抽卡，会立刻进行病毒的效果处理、确认抽到的卡：抽到攻击力1500以下的怪兽时，它马上被病毒破坏，所以自己不能发动剑之指挥；抽到攻击力高于1500的怪兽或魔法·陷阱卡时不被破坏，可以发动剑之指挥。

## 现状（修前）

病毒适用中，对方第2回合抽卡阶段通常抽到第13人的埋葬者（攻1200），病毒的持续效果立刻确认并把它破坏送墓；之后自己的连锁窗口里引擎仍列出剑之指挥。修前录像里实际发动了剑之指挥并结算：抽到的卡已不在手卡，结算只洗切对方手卡，什么也没发生，剑之指挥送墓。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa8390_before.yrp](qa8390_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c12197543.lua 第12–14行 condition 只判断 ep~=tp and r==REASON_RULE（对方的规则抽卡），没检查抽到的卡还在不在手卡。核心时序是对的：operations.cpp 第435–438行抽卡后发 EVENT_DRAW 并 process_instant_event；processor.cpp 第1947–1955行先让病毒的持续效果（c35027493.lua 第60行 desop）结算、再把事件存进 instant_event；之后的连锁窗口（processor.cpp 第1656–1663行）才拿这个事件对剑之指挥调 is_activateable→condition，这时抽到的卡已经在墓地，但 condition 不看位置，于是照样可以发动。修法：condition 加 eg:GetFirst():IsLocation(LOCATION_HAND)，和 activate（第19–20行）处理时看的是同一张卡、同一个判断。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c12197543.lua
+++ b/script/c12197543.lua
@@ -10,7 +10,7 @@
 	c:RegisterEffect(e1)
 end
 function c12197543.condition(e,tp,eg,ep,ev,re,r,rp)
-	return ep~=tp and r==REASON_RULE
+	return ep~=tp and r==REASON_RULE and eg:GetFirst():IsLocation(LOCATION_HAND)
 end
 function c12197543.dfilter(c)
 	return c:IsType(TYPE_SPELL+TYPE_TRAP)
```

## 修后

- 录像：[qa8390_after.yrp](qa8390_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

想重现病毒适用后「剑之指挥」的发动窗口，可以分别抽到[攻击力 1200 的怪兽](formal-cases/low-atk-draw.json)、[攻击力 3000 的怪兽](formal-cases/high-atk-draw.json)或[魔法卡](formal-cases/spell-draw.json)。三个局面使用相同的发动顺序。

原录像使用的[场景文件](scenario/)也保留在本页。游戏录像的打开方法见[播放说明](../../docs/录像怎么看.md)。
