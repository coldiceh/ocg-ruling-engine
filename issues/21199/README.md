# Q&A 21199

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 心眼之祭殿(92481084)、青眼白龙(89631139)、伤害瘦身(95448692) |
| 官方页面 | [Q&A 21199](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21199&request_locale=ja) |
| 改动的文件 | field.h、processor.cpp、operations.cpp |

## 官方裁定

对方场地区有表侧的「心眼之祭殿」，『自己或对方受到战斗伤害的场合，那个数值变成1000』正在适用。对方用「青眼白龙」直接攻击宣言时，自己发动「伤害瘦身」（这个回合自己受到的全部伤害变成一半）。官方：伤害瘦身的效果也适用，但心眼之祭殿『战斗伤害的数值变成1000』的效果同样适用，所以结果上自己受到的战斗伤害是1000（LP 8000→7000），不是减半后的500。

## 现状（修前）

修前引擎（sim-latest）：伤害瘦身在攻击宣言时正常发动、结算并送去墓地，随后伤害计算时心眼之祭殿先把3000定成1000，但真正扣血时伤害瘦身又把这1000减半，自己只受到500伤害（LP 8000→7500）。用正常操作重做（第1回合盖放伤害瘦身、第2回合对方从手卡发动祭殿再直接攻击）结果相同，也是7500。

在上游 Fluorohydride/ygopro-core 最新版（5b97f8c，2026-11-26）上重跑，这处还是和官方不一致（2026-11-26 查）。

- 录像：[qa21199_before.yrp](qa21199_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

内核的处理顺序问题。心眼之祭殿用 EFFECT_CHANGE_BATTLE_DAMAGE 值1000（script/c92481084.lua 第11、15行），这个定值在 src/core/processor.cpp 的 field::calculate_battle_damage（第3367行起）里生效：第3661–3662行（贯通分支是第3535–3536行）在翻倍/减半之后把 core.battle_damage[p] 改成定值，内核本来的设计就是同类效果里定值压过翻倍/减半。可伤害瘦身登记的是 EFFECT_CHANGE_DAMAGE（script/c95448692.lua 第25行，第48行 math.floor(dam/2)），它不在这一步处理，而是在伤害步骤第27步（processor.cpp 第3046/3048行 damage(0, REASON_BATTLE, …)）调用的 src/core/operations.cpp field::damage 里、第488–499行的 EFFECT_CHANGE_DAMAGE 循环中才执行，晚于定值，于是把已定为1000的战斗伤害又改成500。field::damage 不知道这笔战斗伤害已经被定值过。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/src/core/field.h
+++ b/src/core/field.h
@@ -302,6 +302,7 @@
 	uint8_t attack_rollback{ FALSE };
 	uint8_t effect_damage_step{ 0 };
 	int32_t battle_damage[2]{};
+	uint8_t battle_damage_fixed[2]{};
 	int32_t summon_count[2]{};
 	uint8_t extra_summon[2]{};
 	int32_t spe_effect[2]{};
--- a/src/core/processor.cpp
+++ b/src/core/processor.cpp
@@ -3374,6 +3374,7 @@
 	uint8_t bd[2] = {FALSE, FALSE};
 	bool pierce = false;
 	core.battle_damage[0] = core.battle_damage[1] = 0;
+	core.battle_damage_fixed[0] = core.battle_damage_fixed[1] = FALSE;
 	if(core.attacker->is_position(POS_FACEUP_DEFENSE)) {
 		effect* defattack = core.attacker->is_affected_by_effect(EFFECT_DEFENSE_ATTACK);
 		if(defattack && defattack->get_value(core.attacker))
@@ -3532,8 +3533,11 @@
 							core.battle_damage[p] *= 2;
 						if(half_dam)
 							core.battle_damage[p] /= 2;
-						if(dam_value >= 0 && core.battle_damage[p] > 0)
+						if(dam_value >= 0 && core.battle_damage[p] > 0) {
 							core.battle_damage[p] = dam_value;
+							if(dam_value > 0)
+								core.battle_damage_fixed[p] = TRUE;
+						}
 					}
 					if(core.attacker->is_affected_by_effect(EFFECT_NO_BATTLE_DAMAGE)
 						|| core.attack_target->is_affected_by_effect(EFFECT_AVOID_BATTLE_DAMAGE, core.attacker)
@@ -3658,8 +3662,11 @@
 				core.battle_damage[p] *= 2;
 			if(half_dam)
 				core.battle_damage[p] /= 2;
-			if(dam_value >= 0 && core.battle_damage[p] > 0)
+			if(dam_value >= 0 && core.battle_damage[p] > 0) {
 				core.battle_damage[p] = dam_value;
+				if(dam_value > 0)
+					core.battle_damage_fixed[p] = TRUE;
+			}
 		}
 		if(reason_card->is_affected_by_effect(EFFECT_NO_BATTLE_DAMAGE)
 			|| dam_card && dam_card->is_affected_by_effect(EFFECT_AVOID_BATTLE_DAMAGE, reason_card)
--- a/src/core/operations.cpp
+++ b/src/core/operations.cpp
@@ -457,6 +457,9 @@
 		returns.ivalue[0] = amount;
 		if(amount <= 0)
 			return TRUE;
+		// battle damage whose value was fixed by EFFECT_CHANGE_BATTLE_DAMAGE ("the battle damage becomes N"):
+		// EFFECT_CHANGE_DAMAGE can still reduce it to 0, but cannot change it to another value
+		const bool fixed_battle_damage = (reason == REASON_BATTLE) && !reason_effect && core.battle_damage_fixed[playerid];
 		if(!(reason & REASON_RDAMAGE)) {
 			filter_player_effect(playerid, EFFECT_REVERSE_DAMAGE, &eset);
 			for(effect_set::size_type i = 0; i < eset.size(); ++i) {
@@ -498,6 +501,10 @@
 			returns.ivalue[0] = val;
 			if(val == 0)
 				return TRUE;
+			if(fixed_battle_damage) {
+				val = amount;
+				returns.ivalue[0] = val;
+			}
 		}
 		eset.clear();
 		filter_player_effect(playerid, EFFECT_REPLACE_DAMAGE, &eset);
```

## 修后

- 录像：[qa21199_after.yrp](qa21199_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
