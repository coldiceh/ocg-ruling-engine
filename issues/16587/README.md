# Q&A 16587

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 猪突猛进(48422921)、救援兔(85138716)、百兽王 贝希摩斯(22996376) |
| 官方页面 | [Q&A 16587](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=16587&request_locale=ja) |
| 改动的文件 | c48422921.lua |

## 官方裁定

伤害步骤开始时先适用回合玩家的猪突猛进、破坏贝希摩斯，这时对方的猪突猛进已不满足“那只怪兽和持有宣言属性的对方怪兽进行战斗”的条件而不适用，救援兔不被破坏，不进行伤害计算，伤害步骤结束。

## 现状（修前）

修前引擎在伤害步骤开始时先破坏贝希摩斯，接着仍执行挂在已离场的贝希摩斯身上的对方猪突猛进，把救援兔也破坏，两只都进了墓地。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa16587_before.yrp](qa16587_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c48422921.lua 第51-54行 desop：处理时不复查条件，直接 Duel.Destroy(e:GetHandler():GetBattleTarget())（第52-53行）。核心按 ygopro 的通行设计，只在收集伤害步骤开始（EVENT_BATTLE_START，src/core/processor.cpp 第2838-2843行）的永续型效果时检查一次条件（process_single_event，第1958行起，第2003行 is_activateable），按回合玩家、非回合玩家的顺序排队后，solve_continuous（第4312行起，第4345行执行 operation）不再复查；同类脚本（妖仙兽 阎魔巳裂 c39853199 第51-56行、西之七音服·比蒂娅 c54387923 第121-127行）都在 operation 里自己查 IsRelateToBattle。所以回合玩家的效果破坏贝希摩斯后，对方的效果照样执行；而 Card.GetBattleTarget（src/core/libcard.cpp 第3309-3320行）只看 attacker/attack_target 指针，离场的贝希摩斯仍返回救援兔，于是救援兔被破坏。修法：desop 处理时复查“自己这只怪兽和战斗对象都还在这次战斗中（IsRelateToBattle），且仍满足 descon（控制者、宣言属性）”，不满足就不破坏。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c48422921.lua
+++ b/script/c48422921.lua
@@ -49,6 +49,9 @@
 	return tp==e:GetOwnerPlayer() and tc and tc:IsControler(1-tp) and tc:IsAttribute(e:GetLabel())
 end
 function c48422921.desop(e,tp,eg,ep,ev,re,r,rp)
-	local tc=e:GetHandler():GetBattleTarget()
-	Duel.Destroy(tc,REASON_EFFECT)
+	local c=e:GetHandler()
+	local tc=c:GetBattleTarget()
+	if c:IsRelateToBattle() and tc and tc:IsRelateToBattle() and c48422921.descon(e,tp,eg,ep,ev,re,r,rp) then
+		Duel.Destroy(tc,REASON_EFFECT)
+	end
 end
```

## 修后

- 录像：[qa16587_after.yrp](qa16587_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
