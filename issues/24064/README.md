# Q&A 24064

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 石版神殿(63017368)、黑蔷薇龙(73580471)、次元吸引者(91800273) |
| 官方页面 | [Q&A 24064](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=24064&request_locale=ja) |
| 改动的文件 | field.h、field.cpp、operations.cpp |

## 官方裁定

问石版神殿②（自己场上表侧表示的「千年」怪兽被战斗·效果破坏时，可以不送墓、当永续魔法放到自己魔陷区）在各情况下能否适用。官方：(A) 黑蔷薇龙①把自己场地区的石版神殿和怪兽区的「千年」怪兽同时破坏：不能适用。(B) 魔陷区5格全满，「千年」怪兽和自己魔陷区的卡同时被效果破坏：只要魔陷区的卡被破坏后空出了自己能用的魔陷格子，就能适用；石版神殿也同时被破坏则不能适用。(C) 「千年」怪兽装备着装备魔法、魔陷区连这张装备卡共5张，该怪兽被战斗或效果破坏：能适用。(D) 魔陷区4张、2只以上「千年」怪兽同时被效果破坏：能适用，从中选1只放置。(E) 次元吸引者等「送墓改为除外」适用中被破坏：能适用。本次要修的是 A、B、C（C 分效果、战斗两个子场景）；D、E 修前就一致。

## 现状（修前）

修前（sim-latest）：(A) 黑蔷薇龙破坏全场时仍询问是否适用石版神殿②，回答是后千年蝎当永续魔法放进魔陷区0号格，石版神殿进墓地；(B) 魔陷区5张强欲之壶全满，神鸟攻击同时破坏千年蝎和其中1张壶：不询问，千年蝎直接送墓；(C) 千年蝎装备黑项链、魔陷区连黑项链共5张，被地割破坏：不询问，千年蝎送墓，黑项链随后因失去对象送墓；(C-战斗) 同样局面被青眼白龙战斗破坏：同样不询问。

在上游 Fluorohydride/ygopro-core 最新版（5b97f8c，2026-11-26）上重跑，这处还是和官方不一致（2026-11-26 查）。

- 录像：[qa24064-b_before.yrp](qa24064-b_before.yrp)、[qa24064-c_before.yrp](qa24064-c_before.yrp)、[qa24064-d_before.yrp](qa24064-d_before.yrp)、[qa24064_before.yrp](qa24064_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

内核 src/core/operations.cpp 的 field::send_to（第3923行起）处理「宝玉兽式」放置（EFFECT_TO_GRAVE_REDIRECT_CB）有三处问题。① 第4030行（step 3）和第4093行（step 5）用 pcard->is_affected_by_effect(EFFECT_TO_GRAVE_REDIRECT_CB) 判断；石版神殿②是用 EFFECT_TYPE_GRANT 赋予怪兽的（script/c63017368.lua 的 e4 赋予 e3），赋予出来的效果副本挂在怪兽身上，要到 PROCESSOR_ADJUST 第8步（processor.cpp 第4987行调用 field.cpp 第2137行 adjust_grant_effect）才撤掉；同一次移动里石版神殿虽已在第4023行被 enable_field_effect(false) 关掉场上效果，怪兽身上的副本仍算有效 → (A) 仍询问。② 第4073行（step 4）按 card::card_operation_sort（card.cpp 第72行，怪兽区排在魔陷区前面）排序后逐张移动，第4123行（step 5）处理到该怪兽时当场数 get_useable_count(SZONE)；同时被破坏的魔陷区卡排在后面、还占着格子 → (B) 数到0，不询问。③ 装备卡要到 step 10（第4320行 unequip、第4392行 destroy(equipings, REASON_RULE+REASON_LOST_TARGET)）才因失去对象送墓，比 step 5 的判断晚 → (C) 格子仍满，不询问。修法（只改内核，不按卡号特判）：field.cpp 新增 get_tograve_redirect_cb，找这类效果时若是 GRANT 赋予的副本，要求赋予它的效果此刻仍有效（来源卡同时离场时 is_available 为假），step 3/5 改用它；step 4 排序后用 stable_partition 把可能改放魔陷区的卡放到本次移动最后处理，让同时离场的卡先腾出格子；新增 get_lost_target_equips（控制者魔陷区里、装备对象在本次移动中离场的装备卡），step 5 暂时没有空格但有这种装备卡时也询问，玩家选择适用且仍无空格时，step 6 先按原 step 10 的同样方式（unequip + destroy，REASON_RULE+REASON_LOST_TARGET）把它们送墓再选格子，step 7 若最终仍无空格就按原目的地处理。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/src/core/field.h
+++ b/src/core/field.h
@@ -448,6 +448,8 @@
 	void adjust_self_destroy_set();
 	void erase_grant_effect(effect* peffect);
 	int32_t adjust_grant_effect();
+	effect* get_tograve_redirect_cb(card* pcard);
+	void get_lost_target_equips(card* pcard, const card_set& moving, card_set* equips);
 	void add_unique_card(card* pcard);
 	void remove_unique_card(card* pcard);
 	effect* check_unique_onfield(card* pcard, uint8_t controler, uint8_t location, card* icard = nullptr);
--- a/src/core/field.cpp
+++ b/src/core/field.cpp
@@ -2175,6 +2175,35 @@
 	}
 	return adjusted;
 }
+// the EFFECT_TO_GRAVE_REDIRECT_CB applying to pcard; one given by EFFECT_TYPE_GRANT stops applying together with
+// the granting effect (e.g. the granting card leaves the field in the same move as pcard)
+effect* field::get_tograve_redirect_cb(card* pcard) {
+	effect_set eset;
+	pcard->filter_effect(EFFECT_TO_GRAVE_REDIRECT_CB, &eset, FALSE);
+	for(auto& peffect : eset) {
+		bool applies = true;
+		for(auto& eit : effects.grant_effect) {
+			auto git = eit.second.find(pcard);
+			if(git != eit.second.end() && git->second == peffect) {
+				applies = eit.first->is_available();
+				break;
+			}
+		}
+		if(applies)
+			return peffect;
+	}
+	return nullptr;
+}
+// Equip Cards in the Spell & Trap Zone of pcard's controller whose equip target leaves the field in this move:
+// the rule sends them to the GY, so their zones become available to pcard
+void field::get_lost_target_equips(card* pcard, const card_set& moving, card_set* equips) {
+	uint8_t p = pcard->current.controler;
+	for(int32_t i = 0; i < 5; ++i) {
+		card* equipc = player[p].list_szone[i];
+		if(equipc && equipc->equiping_target && moving.count(equipc->equiping_target) && !moving.count(equipc))
+			equips->insert(equipc);
+	}
+}
 void field::add_unique_card(card* pcard) {
 	uint8_t con = pcard->current.controler;
 	if(pcard->unique_pos[0])
--- a/src/core/operations.cpp
+++ b/src/core/operations.cpp
@@ -4027,7 +4027,7 @@
 			redirect = 0;
 			redirect_seq = 0;
 			check_cb = 0;
-			if((dest & LOCATION_GRAVE) && pcard->is_affected_by_effect(EFFECT_TO_GRAVE_REDIRECT_CB))
+			if((dest & LOCATION_GRAVE) && get_tograve_redirect_cb(pcard))
 				check_cb = 1;
 			if((pcard->current.location & LOCATION_ONFIELD) && !pcard->is_status(STATUS_SUMMON_DISABLED) && !pcard->is_status(STATUS_ACTIVATE_DISABLED)) {
 				redirect = pcard->leave_field_redirect(pcard->current.reason);
@@ -4071,6 +4071,9 @@
 		param->cv.assign(targets->container.begin(), targets->container.end());
 		if(param->cv.size() > 1)
 			std::sort(param->cv.begin(), param->cv.end(), card::card_operation_sort);
+		// cards that may be placed in the Spell & Trap Zone instead of the GY go after the rest of this move,
+		// so the zones freed by the cards leaving together with them can be used
+		std::stable_partition(param->cv.begin(), param->cv.end(), [](card* pcard) { return !((pcard->sendto_param.playerid >> 4) & 0x1); });
 		if(core.global_flag & GLOBALFLAG_DECK_REVERSE_CHECK) {
 			for(auto& pcard : param->cv) {
 				if(pcard->current.location == LOCATION_DECK)
@@ -4090,7 +4093,7 @@
 		param->predirect = 0;
 		uint32_t check_cb = pcard->sendto_param.playerid >> 4;
 		if(check_cb)
-			param->predirect = pcard->is_affected_by_effect(EFFECT_TO_GRAVE_REDIRECT_CB);
+			param->predirect = get_tograve_redirect_cb(pcard);
 		pcard->enable_field_effect(false);
 		if(pcard->data.type & TYPE_TOKEN) {
 			pduel->write_buffer8(MSG_MOVE);
@@ -4120,16 +4123,37 @@
 			core.units.begin()->step = 4;
 			return FALSE;
 		}
-		if(param->predirect && get_useable_count(pcard, pcard->current.controler, LOCATION_SZONE, pcard->current.controler, LOCATION_REASON_TOFIELD) > 0)
+		bool cb_zone = false;
+		if(param->predirect) {
+			if(get_useable_count(pcard, pcard->current.controler, LOCATION_SZONE, pcard->current.controler, LOCATION_REASON_TOFIELD) > 0)
+				cb_zone = true;
+			else {
+				card_set equips;
+				get_lost_target_equips(pcard, param->targets->container, &equips);
+				cb_zone = !equips.empty();
+			}
+		}
+		if(cb_zone)
 			add_process(PROCESSOR_SELECT_EFFECTYN, 0, 0, (group*)pcard, pcard->current.controler, 97);
 		else
 			returns.ivalue[0] = 0;
 		return FALSE;
 	}
 	case 6: {
-		if(returns.ivalue[0])
-			return FALSE;
 		exargs* param = (exargs*)targets;
+		if(returns.ivalue[0]) {
+			// no zone is free yet: the Equip Cards losing their equip target in this move go to the GY first
+			card* pcard = *param->cvit;
+			if(get_useable_count(pcard, pcard->current.controler, LOCATION_SZONE, pcard->current.controler, LOCATION_REASON_TOFIELD) <= 0) {
+				card_set equips;
+				get_lost_target_equips(pcard, param->targets->container, &equips);
+				for(auto& equipc : equips)
+					equipc->unequip();
+				if(!equips.empty())
+					destroy(equips, 0, REASON_RULE + REASON_LOST_TARGET, PLAYER_NONE);
+			}
+			return FALSE;
+		}
 		card* pcard = *param->cvit;
 		uint8_t oloc = pcard->current.location;
 		uint8_t playerid = pcard->sendto_param.playerid & 0x7;
@@ -4189,7 +4213,12 @@
 		exargs* param = (exargs*)targets;
 		card* pcard = *param->cvit;
 		uint32_t flag;
-		get_useable_count(pcard, pcard->current.controler, LOCATION_SZONE, pcard->current.controler, LOCATION_REASON_TOFIELD, 0xff, &flag);
+		if(get_useable_count(pcard, pcard->current.controler, LOCATION_SZONE, pcard->current.controler, LOCATION_REASON_TOFIELD, 0xff, &flag) <= 0) {
+			// no zone could be freed after all: the card goes to its destination as usual
+			returns.ivalue[0] = 0;
+			core.units.begin()->step = 5;
+			return FALSE;
+		}
 		flag = ((flag << 8) & 0xff00) | 0xffffe0ff;
 		pduel->write_buffer8(MSG_HINT);
 		pduel->write_buffer8(HINT_SELECTMSG);
```

## 修后

- 录像：[qa24064-b_after.yrp](qa24064-b_after.yrp)、[qa24064-c_after.yrp](qa24064-c_after.yrp)、[qa24064-d_after.yrp](qa24064-d_after.yrp)、[qa24064_after.yrp](qa24064_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
