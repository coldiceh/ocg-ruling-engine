# Q&A 16354

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 传说的渔人三世(44968687) |
| 官方页面 | [Q&A 16354](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=16354&request_locale=ja) |
| 改动的文件 | c44968687.lua |

## 官方裁定

官方：即使两只「传说的渔人三世」都发动了③，『这个回合，对方受到的战斗·效果伤害只有1次变成2倍』也只让伤害翻倍1次，翻倍后的伤害不会再翻倍（不会变成4倍），处理和只适用1只时完全一样。（同卡官方 QA 16351：翻倍的是那个回合对方最先受到的那一次战斗伤害或效果伤害。）所以 16354-c 的局面里，先受到的火球效果伤害 500 变成 1000 就用掉了这“1次”，之后渔人三世直接攻击的 2500 战斗伤害不再翻倍，对方 LP 20000→16500。

## 现状（修前）

修前引擎：两只渔人三世的③都结算后，火球 500→1000，接着渔人三世直接攻击的战斗伤害 2500 仍变成 5000（对方 LP 20000→14000），一共翻倍了 2 次。只发动 1 只的③（16354-c_control）结果相同（1000、5000）；顺序反过来（先直接攻击、主要阶段2再发动火球）也翻倍 2 次（5000、1000）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa16354c_before.yrp](qa16354c_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

c44968687.lua 的③（damop）把“只有1次变成2倍”拆成了互不相干的两份：效果伤害靠 e1（第105行 EFFECT_CHANGE_DAMAGE）加标记 44968687（第111行），damval（第122–127行）第124行遇到非效果伤害直接原样返回、也不消耗标记；战斗伤害靠 e2（第112–119行 EFFECT_CHANGE_BATTLE_DAMAGE，值 DOUBLE_DAMAGE），没有条件、不看标记，第118行只在第一次伤害计算结束（或结束阶段）时重置。结果效果伤害用掉标记后战斗伤害照样翻倍；战斗伤害翻倍后标记还在，之后的效果伤害也照样翻倍；而且第一次伤害计算即使对方没受到伤害，也会把战斗伤害的翻倍白白重置掉。修法：e2 加条件 bdcon（标记还在才翻倍），重置改成只在结束阶段；damval 在战斗伤害真正造成时（r 含 REASON_BATTLE）消耗标记、数值不再改（已由 e2 翻倍）。这样“1次”由同一个标记管，对方最先实际受到的战斗或效果伤害把它用掉，两只的③共用这个标记，也不会翻倍两次。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c44968687.lua
+++ b/script/c44968687.lua
@@ -114,14 +114,24 @@
 		e2:SetCode(EFFECT_CHANGE_BATTLE_DAMAGE)
 		e2:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
 		e2:SetTargetRange(0,1)
+		e2:SetCondition(c44968687.bdcon)
 		e2:SetValue(DOUBLE_DAMAGE)
-		e2:SetReset(RESET_PHASE+PHASE_DAMAGE_CAL+PHASE_END)
+		e2:SetReset(RESET_PHASE+PHASE_END)
 		Duel.RegisterEffect(e2,tp)
 	end
 end
+function c44968687.bdcon(e)
+	return Duel.GetFlagEffect(e:GetHandlerPlayer(),44968687)>0
+end
 function c44968687.damval(e,re,val,r,rp,rc)
 	local tp=e:GetHandlerPlayer()
-	if Duel.GetFlagEffect(tp,44968687)==0 or bit.band(r,REASON_EFFECT)==0 then return val end
+	if Duel.GetFlagEffect(tp,44968687)==0 then return val end
+	if bit.band(r,REASON_BATTLE)~=0 then
+		--battle damage was already doubled by EFFECT_CHANGE_BATTLE_DAMAGE, only use up the "once"
+		Duel.ResetFlagEffect(tp,44968687)
+		return val
+	end
+	if bit.band(r,REASON_EFFECT)==0 then return val end
 	Duel.ResetFlagEffect(tp,44968687)
 	return val*2
 end
```

## 修后

- 录像：[qa16354c_after.yrp](qa16354c_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
