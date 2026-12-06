# Q&A 24426

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 太阳神的守护者-神·史莱姆(79654215)、月之书(14087893)、禁忌的圣杯(25789292)、斩番(88346805)、苦纹样的土像(23626223)、影帽子(24440742)、碑像天使-亚兹卢恩死月弓碑(44822037)、和平之像(14554127) |
| 官方页面 | [Q&A 24426](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=24426&request_locale=ja) |
| 改动的文件 | operations.cpp |

## 官方裁定

特殊召唤的神·史莱姆发动●（从卡组检索「太阳神」卡）效果，连锁2发动月之书、连锁3发动禁忌的圣杯（都以它为对象）。逆序处理：圣杯先让它的怪兽效果无效，然后月之书让它变里侧、也就是盖放回魔陷区。官方：已经发动的●效果被无效（不检索）。斩番②、苦纹样的土像③、影帽子第1个●、碑像天使-亚兹卢恩死月弓碑②、和平之像●同样处理。（对照：Q&A 12314 普通怪兽被圣杯无效后被月之书变成怪兽区里侧，效果不被无效；被除外或回手则被无效。Q&A 23626：无效状态下离开怪兽区，效果不适用。陷阱怪兽被盖回魔陷区属于离开怪兽区那一类。）

原文关键句：「無効化されます。」

## 现状（修前）

修前引擎（sim-pre）：圣杯处理时确实给连锁1登记了“连锁无效”，但月之书把陷阱怪兽变里侧、送回魔陷区的同时把这条记录清掉了，连锁1照常处理、没有 chain_disabled：神·史莱姆从卡组检索了不死的太阳神（先行卡101307051）；影帽子把对方杀人番茄的效果无效了；和平之像付800基本分后把墓地的活死人的呼声当通常怪兽特殊召唤了。

在上游 Fluorohydride/ygopro-core 最新版（5b97f8c，2026-11-26）上重跑，这处还是和官方不一致（2026-11-26 查）。

- 录像：[qa24426-b_before.yrp](qa24426-b_before.yrp)、[qa24426-c_before.yrp](qa24426-c_before.yrp)、[qa24426_before.yrp](qa24426_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

内核问题。禁忌的圣杯 c25789292.lua:26（影帽子 c24440742.lua:67 等共 225 个脚本）用 Duel.NegateRelatedChain(tc,RESET_TURN_SET)，内核 src/core/libduel.cpp:1817-1838（duel_negate_related_chain）给这张卡挂一个 EFFECT_DISABLE_CHAIN，重置条件是 RESET_CHAIN|RESET_EVENT|RESET_TURN_SET（第1834行）：意思是怪兽在怪兽区变里侧以后，这个无效就不再适用（Q&A 12314 普通怪兽的情况）；离开场地时不重置，所以除外、回手后仍被无效。src/core/operations.cpp 的 change_position（第4847行起）在表侧变里侧时，不管是不是陷阱怪兽，一律先执行 pcard->reset(RESET_TURN_SET, RESET_EVENT)（第4981行），之后才对陷阱怪兽 move_to_field 回魔陷区（第5002行）。陷阱怪兽变里侧其实是离开怪兽区、在魔陷区盖放，按官方应该像“无效状态下离开怪兽区”一样保持无效，可是 RESET_TURN_SET 先把 EFFECT_DISABLE_CHAIN 删掉了（EFFECT_DISABLE 也被一起重置），solve_chain（processor.cpp:4452）里的 is_chain_disabled（field.cpp:3475-3492）就找不到它，连锁1于是照常处理。修法：change_position 里卡是陷阱怪兽时，在这次重置之前把它身上 EFFECT_DISABLE_CHAIN 的 RESET_TURN_SET 去掉，让连锁无效保留到连锁结束（RESET_CHAIN 照旧会清）。按效果代码处理，没有卡号特判；普通怪兽变里侧的行为不变。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/src/core/operations.cpp
+++ b/src/core/operations.cpp
@@ -4972,8 +4972,15 @@
 			}
 			bool trapmonster = false;
 			if((opos & POS_FACEUP) && (npos & POS_FACEDOWN)) {
-				if(pcard->get_type() & TYPE_TRAPMONSTER)
+				if(pcard->get_type() & TYPE_TRAPMONSTER) {
 					trapmonster = true;
+					// a Trap Monster changed to face-down is set in the Spell & Trap Zone, i.e. it leaves the Monster Zone
+					// instead of staying there face-down: an effect it activated that is already negated stays negated,
+					// as when a negated monster leaves the field, so RESET_TURN_SET does not end the chain negation
+					auto rg = pcard->single_effect.equal_range(EFFECT_DISABLE_CHAIN);
+					for(; rg.first != rg.second; ++rg.first)
+						rg.first->second->reset_flag &= ~RESET_TURN_SET;
+				}
 				if(pcard->status & (STATUS_SUMMON_DISABLED | STATUS_ACTIVATE_DISABLED))
 					pcard->set_status(STATUS_SUMMON_DISABLED | STATUS_ACTIVATE_DISABLED, FALSE);
 				pcard->set_status(STATUS_FLIP_SUMMONING, FALSE);
```

## 修后

- 录像：[qa24426-b_after.yrp](qa24426-b_after.yrp)、[qa24426-c_after.yrp](qa24426-c_after.yrp)、[qa24426_after.yrp](qa24426_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

使用默认的萌卡正式服卡池时，请打开[正式卡号的修后场景](scenario/24426-formal.json)。连锁 1 的检索被无效。「不死的太阳神」留在卡组。[正式卡号的修前场景](scenario/24426-formal-before.json)可在对应原版重现错误的检索。

原录像和[先行卡号场景](scenario/24426.json)配套使用，两张卡的先行卡号分别为 `101307073`、`101307051`。正式卡号分别为 `79654215`、`58406693`。[全部局面](scenario/) · [录像播放说明](../../docs/录像怎么看.md)
