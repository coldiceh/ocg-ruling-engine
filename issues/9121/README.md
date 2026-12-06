# Q&A 9121

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 清透恶龙(97811903)、邪神 神之化身(21208154) |
| 官方页面 | [Q&A 9121](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=9121&request_locale=ja) |
| 改动的文件 | card.cpp、card.h、field.h |

## 官方裁定

清透恶龙攻击对方场上的邪神 神之化身时：伤害计算时，清透恶龙的攻击力先变成对方怪兽（化身）攻击力的2倍；之后化身的攻击力再变成清透恶龙攻击力+100。化身的攻击力变了以后，清透恶龙的攻击力不会再跟着变。代入本场景（对方另有1500攻的魔物狩人，清透恶龙平时攻击力0，化身起始1600）：伤害计算时清透恶龙=1600×2=3200，化身=3200+100=3300，清透恶龙维持3200。

## 现状（修前）

修前引擎在伤害计算时（月镜盾必发排序窗口）读到清透恶龙3200（对），化身攻击力却停在1600（守备力又是3300，攻守不一致）。不放月镜盾让战斗打完：按3200对1600结算，化身被战斗破坏、对方受1600伤害；按官方数值应是清透恶龙被战斗破坏、自己受100伤害。

在上游 Fluorohydride/ygopro-core 最新版（5b97f8c，2026-11-26）上重跑，这处还是和官方不一致（2026-11-26 查）。

- 录像：[qa9121_battle_before.yrp](qa9121_battle_before.yrp)、[qa9121_before.yrp](qa9121_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

内核 src/core/card.cpp 的 card::get_atk_def()：第746–750行，一张卡的攻守正在计算时又被查询，一律返回算到一半的 temp 值；第917–929行最后套用 EFFECT_FLAG2_WICKED 效果（化身②，script/c21208154.lua 第24、30行 e4/e5，值函数 adval 第59–67行用 GetMaxGroup(Card.GetAttack) 取其他怪兽攻击力）。从化身算起时：adval 去算清透恶龙，清透恶龙①的 atkval（script/c97811903.lua 第34–35行 Duel.GetAttackTarget():GetAttack()*2）回头查化身，拿到的是化身套用邪神效果之前的半成品值0（原本攻击力“?”），不是化身此前的数值1600，于是清透恶龙被当成0、化身=1500+100=1600；接着算守备力时 temp.attack 已改成1600，清透恶龙变成3200、守备力=3300，所以攻守还不一致。单独查清透恶龙时化身是从头算的（1600），所以清透恶龙=3200是对的。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/src/core/card.cpp
+++ b/src/core/card.cpp
@@ -744,10 +744,36 @@
 	if (current.location != LOCATION_MZONE || get_status(STATUS_SUMMONING | STATUS_SPSUMMON_STEP))
 		return ret;
 	if (temp.attack != -1) {
+		// Referred to again while this card's ATK/DEF is being calculated (prevent recursion).
+		// While its EFFECT_FLAG2_WICKED effects (applied after all other effects) are being evaluated,
+		// another monster whose ATK/DEF refers to this card sees this card's value before they are applied again:
+		// the value calculated with the monsters in between at their partially calculated values,
+		// not the partial value before the Wicked effects. A direct self-reference still gets the partial value.
+		if (atkdef_wicked && !atkdef_recalc && pduel->game_field->core.atkdef_calc_card != this) {
+			const int32_t sv_atk = temp.attack, sv_def = temp.defense;
+			const uint8_t sv_wicked = atkdef_wicked;
+			temp.attack = -1;
+			temp.defense = -1;
+			atkdef_wicked = 0;
+			atkdef_recalc = 1;
+			ret = calc_atk_def();
+			atkdef_recalc = 0;
+			atkdef_wicked = sv_wicked;
+			temp.attack = sv_atk;
+			temp.defense = sv_def;
+			return ret;
+		}
 		ret.first = temp.attack;
 		ret.second = temp.defense;
 		return ret;
 	}
+	return calc_atk_def();
+}
+std::pair<int32_t, int32_t> card::calc_atk_def() {
+	std::pair<int32_t, int32_t> ret;
+	card*& calc_card = pduel->game_field->core.atkdef_calc_card;
+	card* const sv_calc_card = calc_card;
+	calc_card = this;
 	int32_t atk = -1, def = -1;
 	int32_t up_atk = 0, upc_atk = 0;
 	int32_t up_def = 0, upc_def = 0;
@@ -915,6 +941,8 @@
 	if (swap_final)
 		std::swap(temp.attack, temp.defense);
 	// The Wicked
+	const uint8_t sv_wicked = atkdef_wicked;
+	atkdef_wicked = 1;
 	for (effect_set::size_type i = 0; i < effects_atk_wicked.size(); ++i) {
 		atk = effects_atk_wicked[i]->get_value(this);
 		if (atk < 0)
@@ -927,6 +955,7 @@
 			def = 0;
 		temp.defense = def;
 	}
+	atkdef_wicked = sv_wicked;
 	// Gradius' Option
 	for (effect_set::size_type i = 0; i < effects_atk_option.size(); ++i) {
 		atk = effects_atk_option[i]->get_value(this);
@@ -944,6 +973,7 @@
 	ret.second = temp.defense;
 	temp.attack = -1;
 	temp.defense = -1;
+	calc_card = sv_calc_card;
 	return ret;
 }
 int32_t card::get_base_attack() {
--- a/src/core/card.h
+++ b/src/core/card.h
@@ -189,6 +189,8 @@
 	uint16_t spsummon_counter[2]{};
 	uint8_t assume_type{};
 	uint32_t assume_value{};
+	uint8_t atkdef_wicked{};	// nonzero while this card's EFFECT_FLAG2_WICKED ATK/DEF effects are being evaluated
+	uint8_t atkdef_recalc{};	// nonzero while this card's ATK/DEF is recalculated for another monster referring to it
 	card* equiping_target{};
 	card* pre_equip_target{};
 	card* overlay_target{};
@@ -249,6 +251,7 @@
 	uint32_t get_link_type();
 	std::pair<int32_t, int32_t> get_base_atk_def();
 	std::pair<int32_t, int32_t> get_atk_def();
+	std::pair<int32_t, int32_t> calc_atk_def();
 	int32_t get_base_attack();
 	int32_t get_attack();
 	int32_t get_base_defense();
--- a/src/core/field.h
+++ b/src/core/field.h
@@ -278,6 +278,7 @@
 	effect* reason_effect{ nullptr };
 	uint8_t reason_player{ PLAYER_NONE };
 	card* summoning_card{ nullptr };
+	card* atkdef_calc_card{ nullptr };	// innermost card whose ATK/DEF is being calculated (card::calc_atk_def)
 	uint8_t summon_depth{ 0 };
 	uint8_t summon_cancelable{ FALSE };
 	card* attacker{ nullptr };
```

## 修后

- 录像：[qa9121_after.yrp](qa9121_after.yrp)、[qa9121_battle_after.yrp](qa9121_battle_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
