# Q&A 11267

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 适用范围 | 超量召唤时素材的叠放顺序 |
| 官方页面 | [Q&A 11267](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=11267&request_locale=ja) |
| 改动的文件 | card.h、field.h、card.cpp、playerop.cpp、operations.cpp、libduel.cpp、processor.cpp |

## 官方裁定

超量召唤时，作为超量素材的怪兽按什么顺序叠放，由进行这次超量召唤的玩家任意决定；但超量召唤时一旦叠好，之后就不能再调换这些超量素材的顺序。

## 现状（修前）

修前引擎（sim-latest）里，P0 用 1 号格的魔物狩人和 3 号格的荒野盗龙超量召唤宝石骑士·珍珠：素材在一次 select_card（最少2最多2）里选，回应里先点荒野盗龙、后点魔物狩人，可实际叠放结果仍是 [魔物狩人, 荒野盗龙]（事件流水里也是魔物狩人先移入超量素材）；按 1 号、3 号的顺序点结果完全一样。叠放顺序永远按怪兽区格子序号排，玩家怎么选都定不了顺序。

在上游 Fluorohydride/ygopro-core 最新版（5b97f8c，2026-11-26）上重跑，这处还是和官方不一致（2026-11-26 查）。

- 录像：[qa11267_before.yrp](qa11267_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

内核。src/core/card.cpp 第1576–1577行，card::xyz_overlay 把素材拷进 cv 后一律 std::sort(cv, card::card_operation_sort)（第72行起：按控制者→区域→格子序号排序，怪兽区是序号从小到大），再按这个顺序逐张 xyz_add（第1665行起，push_back，下标0在最底下）。玩家的点选顺序在这之前就丢了：select_xyz_material（src/core/operations.cpp 第5695行起，第5733行等处）把选中的卡放进 core.operated_set，这是按 cardid 排序的 card_set（card.cpp 第18–19行）；Lua 的 Group 也是按 cardid 排序的集合，素材组经 procedure.lua 第627行 Duel.SelectXyzMaterial → 第670行 Duel.Overlay(c,mg) 一路传下去。整个内核既不记录选择顺序，也没有让玩家给素材排序的提示，所以玩家无法决定叠放顺序。

## 怎么修

通常超量召唤会按点选顺序叠放素材。[通常超量召唤手续的补丁](fix.diff)记录这部分改动。效果已选定一组素材时，由进行超量召唤的玩家再指定它们的上下顺序。[效果选材后的排序补丁](current.diff)

```diff
--- a/src/core/card.h
+++ b/src/core/card.h
@@ -164,6 +164,7 @@
 	sendto_param_t sendto_param;
 	uint32_t release_param{};
 	uint32_t sum_param{};
+	uint32_t select_stamp{};	//order in which a player picked this card (see field::stamp_selected_card)
 	uint32_t position_param{};
 	uint32_t spsummon_param{};
 	uint32_t to_field_param{};
--- a/src/core/field.h
+++ b/src/core/field.h
@@ -297,6 +297,9 @@
 	card* limit_link_card{ nullptr };
 	int32_t limit_link_minc{ 0 };
 	int32_t limit_link_maxc{ 0 };
+	uint32_t select_stamp{ 0 };
+	card* xyz_proc_target{ nullptr };
+	uint32_t xyz_proc_stamp_base{ 0 };
 	uint8_t not_material{ FALSE };
 	uint8_t attack_cancelable{ FALSE };
 	uint8_t attack_rollback{ FALSE };
@@ -629,6 +632,7 @@
 	int32_t rock_paper_scissors(uint16_t step, uint8_t repeat);
 
 	bool check_response(size_t vector_size, int32_t min_len, int32_t max_len) const;
+	void stamp_selected_card(card* pcard);
 	int32_t select_battle_command(uint16_t step, uint8_t playerid);
 	int32_t select_idle_command(uint16_t step, uint8_t playerid);
 	int32_t select_effect_yes_no(uint16_t step, uint8_t playerid, uint32_t description, card* pcard);
--- a/src/core/card.cpp
+++ b/src/core/card.cpp
@@ -1611,6 +1611,17 @@
 			}
 		}
 	}
+	// During an Xyz Summon procedure the summoning player decides the stacking order:
+	// materials picked in that procedure are attached in the order they were picked,
+	// after any card that was not picked there (those keep the usual order).
+	if(pduel->game_field->core.xyz_proc_target == this) {
+		const uint32_t base = pduel->game_field->core.xyz_proc_stamp_base;
+		std::stable_sort(cv.begin(), cv.end(), [base](card* c1, card* c2) {
+			const uint32_t k1 = (c1->select_stamp > base) ? c1->select_stamp : 0;
+			const uint32_t k2 = (c2->select_stamp > base) ? c2->select_stamp : 0;
+			return k1 < k2;
+		});
+	}
 	for(auto& pcard : cv) {
 		if(pcard->overlay_target == this)
 			continue;
--- a/src/core/playerop.cpp
+++ b/src/core/playerop.cpp
@@ -28,6 +28,13 @@
 	}
 	return true;
 }
+// Remember the order in which the player picks cards. A card keeps the stamp of its first pick
+// since the current Xyz Summon procedure began (core.xyz_proc_stamp_base), so a later prompt that
+// lists an already chosen material again does not move it; see card::xyz_overlay.
+void field::stamp_selected_card(card* pcard) {
+	if(pcard->select_stamp <= core.xyz_proc_stamp_base)
+		pcard->select_stamp = ++core.select_stamp;
+}
 int32_t field::select_battle_command(uint16_t step, uint8_t playerid) {
 	if(step == 0) {
 		pduel->write_buffer8(MSG_SELECT_BATTLECMD);
@@ -278,6 +285,8 @@
 			pduel->write_buffer8(MSG_RETRY);
 			return FALSE;
 		}
+		for(int32_t i = 0; i < returns.bvalue[0]; ++i)
+			stamp_selected_card(core.select_cards[returns.bvalue[i + 1]]);
 		return TRUE;
 	}
 }
@@ -327,6 +336,11 @@
 			pduel->write_buffer8(MSG_RETRY);
 			return FALSE;
 		}
+		const uint8_t index = returns.bvalue[1];
+		if(index < core.select_cards.size())
+			stamp_selected_card(core.select_cards[index]);
+		else
+			core.unselect_cards[index - core.select_cards.size()]->select_stamp = 0;
 		return TRUE;
 	}
 }
--- a/src/core/operations.cpp
+++ b/src/core/operations.cpp
@@ -2733,6 +2733,10 @@
 			core.units.begin()->step = 19;
 			return FALSE;
 		}
+		// The player performing an Xyz Summon decides the order in which its materials are stacked:
+		// cards picked from here on are attached in the order they were picked (card::xyz_overlay).
+		core.xyz_proc_target = (peffect->value == SUMMON_TYPE_XYZ) ? target : nullptr;
+		core.xyz_proc_stamp_base = core.select_stamp;
 		returns.ivalue[0] = TRUE;
 		if(peffect->target) {
 			pduel->lua->add_param(target, PARAM_TYPE_CARD);
@@ -2764,6 +2768,7 @@
 	}
 	case 2: {
 		if(!returns.ivalue[0]) {
+			core.xyz_proc_target = nullptr;
 			core.units.begin()->step = 17;
 			return FALSE;
 		}
@@ -2825,6 +2830,7 @@
 		return FALSE;
 	}
 	case 4: {
+		core.xyz_proc_target = nullptr;
 		if(core.limit_syn) {
 			pduel->delete_group(core.limit_syn);
 			core.limit_syn = 0;
```

## 修后

这段录像用「魔物狩人」和「荒野盗龙」通常超量召唤「宝石骑士·珍珠」。通过「古遗物的解放」召唤时如何排列素材，可在下方两个[效果召唤场景](#自己复现)中分别操作。

- 录像：[qa11267_after.yrp](qa11267_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

通常超量召唤时，先点的素材叠在下面。用「古遗物的解放」召唤「古遗物－恒常剑」时，两只素材已经在发动时选定，召唤时再排列顺序。下面两个场景的发动对象和选择对象的顺序都相同，只改变最后的排序。

| 召唤方式 | 圣枪在下 | 死镰在下 |
|---|---|---|
| 通常超量召唤 | [先选圣枪](scenario/ordinary-AB.json) | [先选死镰](scenario/ordinary-BA.json) |
| 古遗物的解放 | [先叠圣枪](scenario/artifact-AB.json) | [先叠死镰](scenario/artifact-BA.json) |

[当前引擎对已选定素材的排序补丁](current.diff)

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
