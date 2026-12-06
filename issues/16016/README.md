# Q&A 16016

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 冥骸合龙-莫忘冥地王灵(23288411)、流星之弓-烨焰(95638658)、斗龙门(9567495)、阿修罗(2134346)、究极传导恐兽(18940556)、龙仪巧-天龙流星DRA(69815951)、文具电子人008(24573625)、月光舞猫姬(51777272)、月光舞豹姬(97165977)、古代的机械混沌巨人(51788412)、青眼双爆裂龙(2129638)、暴君爆风龙(58293343)、青眼暴君龙(11443677)、嵌合超载龙(64599569)、元素英雄 荒野锯齿侠(10526791)、超重型炮塔列车 破天巨爱(26096328)、混沌No.62 超银河眼光子龙皇(48348921)、混沌No.107 超银河眼时空龙(68396121)、前托枪管龙(98630720)、讴歌死亡的魔瞳(81756619)、娱乐伙伴 万花筒蝎(78835747)、结合与乖离之无垢大艺术(99753860)、纯爱妖精快乐回忆(82105704)、纯爱妖精(25550531) |
| 官方页面 | [Q&A 16016](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=16016&request_locale=ja) |
| 改动的文件 | processor.cpp |

## 官方裁定

官方 16016 问冥骸合龙-莫忘冥地王灵①（自己场上没有其他怪兽时，可以向对方怪兽全部各作1次攻击）的四种情况。(A) 对方只有1只怪兽，第1次攻击宣言时它被别的效果移出场、发生战斗回卷：可以改为直接攻击；但这回合如果已经攻击别的怪兽并进行过战斗，就不能直接攻击，攻击结束。(B) 已直接攻击并进行了伤害计算的回合，之后对方特召的怪兽不能再被它攻击。(C) 第1次攻击已和对方怪兽战斗的回合，第2次攻击不能直接攻击。(D) 对方有2只怪兽，装备流星之弓-烨焰（装备怪兽可以直接攻击）的冥骸合龙宣言直接攻击，攻击宣言时烨焰被别的效果破坏→战斗回卷→改为攻击第1只怪兽并战斗：之后不能用①再攻击第2只。理由是它已经宣言过直接攻击，即使回卷后把对象改成怪兽，也不能再用『向对方怪兽全部各作1次攻击』攻击别的怪兽。官方还说「可以向怪兽多次攻击」的其他怪兽同样处理，列了斗龙门、阿修罗、究极传导恐兽、龙仪巧-天龙流星DRA、文具电子人008、月光舞猫姬、月光舞豹姬、古代的机械混沌巨人、青眼双爆裂龙、暴君爆风龙、青眼暴君龙、嵌合超载龙、元素英雄 荒野锯齿侠、超重型炮塔列车 破天巨爱、混沌No.62 超银河眼光子龙皇、混沌No.107 超银河眼时空龙、前托枪管龙，以及受讴歌死亡的魔瞳、娱乐伙伴 万花筒蝎（怪兽效果）、结合与乖离之无垢大艺术①适用的怪兽和持有纯爱妖精快乐回忆作素材的「纯爱妖精」超量怪兽。本次修的是 (D)（含名单里的同类怪兽）；(A)(B)(C) 修前就一致，修后保持。

原文关键句：「(A)直接攻撃できます。」

## 现状（修前）

修前（sim-latest）：(D) 局面里冥骸合龙宣言直接攻击（询问「是否直接攻击？」答是，攻击对象为空），对方连锁旋风破坏流星之弓，引擎询问「战斗回卷，是否继续攻击？」，答是后改攻魔物狩人并战斗破坏；回到战斗命令时，引擎仍给出冥骸合龙的攻击选项（D_official.json 第11步的战斗命令里有 attack 23288411，探测结果 present），对象只剩荒野盗龙，攻击并战斗——官方不允许的这次攻击照样能做（修前录像 qa16016_before 实际做了这次攻击）。名单里其余怪兽也一样：用『向对方怪兽全部各作N次攻击』（EFFECT_ATTACK_ALL）的和用『向怪兽最多攻击N次』（EFFECT_EXTRA_ATTACK_MONSTER）的，回卷后都还能攻击第2只（22 只名单卡的探测场景原版全部不一致）。

在上游 Fluorohydride/ygopro-core 最新版（5b97f8c，2026-11-26）上重跑，这处还是和官方不一致（2026-11-26 查）。

- 录像：[qa16016_before.yrp](qa16016_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

内核 src/core/processor.cpp 的战斗步骤（field::process_battle_command）。一次攻击结束时，引擎会把这次的攻击对象记进攻击怪兽的 announced_cards（直接攻击记为 0），并调用 attack_all_target_check()：第11步进入伤害步骤时（第2764–2768行）、第13步没进伤害步骤就结束时（第2796–2801行）。field.cpp 的 get_attack_target 靠这两样判断多次攻击效果还能不能用：第2450–2451行，announce_count 超过普通攻击次数后，EFFECT_EXTRA_ATTACK_MONSTER 只有在 announced_cards.findcard(0) 为 0（没宣言过直接攻击）时才继续给怪兽作对象；第2453行，EFFECT_ATTACK_ALL 要求 attack_all_target 为真，而 attack_all_target_check()（第2509–2513行）在攻击对象为空（直接攻击）时把它置假。但宣言直接攻击后发生战斗回卷、玩家选「继续攻击」时，第12步（第2787–2795行）只把 arg1 置为“已回卷”就跳回第4步重新选对象：原来那次直接攻击宣言既没记进 announced_cards，也没调用 attack_all_target_check()；之后第11步只记下新对象（怪兽）。所以这次攻击结束后 findcard(0) 仍是 0、attack_all_target 仍为真，两种多次攻击效果都照常把第2只怪兽给成攻击对象。修法：第12步回答「继续攻击」时，如果被回卷的那次宣言是直接攻击（core.attack_target 为空），像第11、13步一样记下它（announced_cards.addcard(nullptr)、attack_all_target_check()）。announce_count 不加：回卷后的攻击仍是同一次攻击，次数照旧在第11/13步加1；重新选对象时 announce_count 还没加，所以回卷后的这次攻击本身照常可以选任何对象（正对照2）。宣言对象是怪兽的回卷（(A)、QA 17896）不经过这段，行为不变。没有按卡号特判。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/src/core/processor.cpp
+++ b/src/core/processor.cpp
@@ -2787,6 +2787,13 @@
 	case 12: {
 		// answer of "replay or not"
 		if(returns.ivalue[0]) {
+			// a direct attack was declared: it stays declared after the replay changes the target, so the
+			// effects that allow attacking monsters several times / all monsters no longer apply this turn,
+			// as after a direct attack that is not replayed (record it like steps 11 and 13 do)
+			if(!core.attack_target) {
+				core.attacker->announced_cards.addcard(core.attack_target);
+				attack_all_target_check();
+			}
 			core.units.begin()->arg1 = TRUE;
 			core.units.begin()->arg3 = FALSE;
 			core.units.begin()->step = 3;
```

## 修后

- 录像：[qa16016_after.yrp](qa16016_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
