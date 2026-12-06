# Q&A 21650

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 动作魔法-最大U形转弯(99004583) |
| 官方页面 | [Q&A 21650](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21650&request_locale=ja) |
| 改动的文件 | c99004583.lua |

## 官方裁定

在「动作魔法-最大U形转弯」①效果（这个回合，怪兽之间的战斗发生的双方的战斗伤害变成2倍）正在适用的回合，不只是自己，对方也不能发动「动作魔法-最大U形转弯」。另外，对方可以连锁自己的「动作魔法-最大U形转弯」的发动来发动「动作魔法-最大U形转弯」，但战斗伤害只会变成2倍（和只有1张的效果适用时一样）。

## 现状（修前）

修前引擎（sim-latest）：P0 在主要阶段1从手卡发动第1张最大U形转弯并处理完以后，①子场景 21650：P0 回到空闲时点，选项里仍有“从手卡发动第2张”（probe=present）；照这个选项真的发动、选格子、处理完，墓地里变成2张。②子场景 21650-b：P0 宣言进入战斗阶段时，P1 在主要阶段结束前和战斗阶段开始时的连锁窗口里都可以发动自己盖放的最大U形转弯（probe=present）；照着真的发动后能正常处理、送去墓地。只有双方各有一张处理过之后才会被挡住。官方回答的后半部分（对方连锁发动、伤害只2倍，子场景 21650-c）修前修后都一致。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa21650-b_before.yrp](qa21650-b_before.yrp)、[qa21650_before.yrp](qa21650_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c99004583.lua 第24行：发动的 target（第8行 e1:SetTarget 引用）在 chk==0 时写成 `Duel.GetFlagEffect(tp,99004583)==0 or Duel.GetFlagEffect(1-tp,99004583)==0`，而效果处理时第36行 `Duel.RegisterFlagEffect(tp,99004583,RESET_PHASE+PHASE_END,0,1)` 只给发动的玩家 tp 登记标记。所以一方的最大U形转弯适用以后，另一方的标记还是0，`or` 为真，双方都还能再发动（不论是同一玩家的第2张还是对方的那张）；只有双方各适用过一张、两边都有标记时才会挡住。应改成 `and`：双方都没有“本回合已适用”的标记才能发动。连锁不受影响：标记在效果处理时才登记，连锁发动时双方都还没有标记，照样能连锁；两个 DOUBLE_DAMAGE 的 EFFECT_CHANGE_BATTLE_DAMAGE 在内核 src/core/processor.cpp 第3507–3533行被合并成一个 double_dam 布尔值，只翻倍一次，与官方“只变成2倍”一致，内核不用改。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c99004583.lua
+++ b/script/c99004583.lua
@@ -21,7 +21,7 @@
 	c:RegisterEffect(e2)
 end
 function c99004583.target(e,tp,eg,ep,ev,re,r,rp,chk)
-	if chk==0 then return Duel.GetFlagEffect(tp,99004583)==0 or Duel.GetFlagEffect(1-tp,99004583)==0 end
+	if chk==0 then return Duel.GetFlagEffect(tp,99004583)==0 and Duel.GetFlagEffect(1-tp,99004583)==0 end
 end
 function c99004583.activate(e,tp,eg,ep,ev,re,r,rp)
 	local e1=Effect.CreateEffect(e:GetHandler())
```

## 修后

- 录像：[qa21650-b_after.yrp](qa21650-b_after.yrp)、[qa21650_after.yrp](qa21650_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
