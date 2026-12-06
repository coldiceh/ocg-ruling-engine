# Q&A 16828

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 真红莲之茧(2542230)、活死人的呼声(97077563) |
| 官方页面 | [Q&A 16828](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=16828&request_locale=ja) |
| 改动的文件 | processor.cpp |

## 官方裁定

装备了真红莲之茧的龙族同调怪兽攻击对方怪兽时，②（直到那次伤害步骤结束时，对方场上全部表侧表示怪兽的效果无效）开始适用。如果对方在战斗步骤发动活死人的呼声，造成战斗卷回，攻击方选择不再攻击（取消攻击），②就不再适用，对方场上的怪兽恢复成效果没有被无效的状态。代入本场景：东方龙（装备真红莲之茧）攻击栗子球，对方发动活死人的呼声特殊召唤三眼怪，卷回后选择不攻击，这时栗子球和三眼怪都应该是效果没被无效。

## 现状（修前）

修前引擎：卷回后回答“不继续攻击”，回到战斗步骤让自己选战斗指令时，对方的栗子球和三眼怪仍是效果无效状态（卷回提示出现时两只被无效是对的，取消攻击后没有解除）。这个残留要等下一次局面调整才消失：对照里取消攻击后直接进主要阶段2，两只就恢复了。普通战斗打完也有同样的残留：攻击守备3000的迷宫壁，伤害步骤结束、回到选战斗指令时，没参与战斗的栗子球仍被无效。

在上游 Fluorohydride/ygopro-core 最新版（5b97f8c，2026-11-26）上重跑，这处还是和官方不一致（2026-11-26 查）。

- 录像：[qa16828_before.yrp](qa16828_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)

差别（对方怪兽效果无效的标记）在视频结尾才出现，会被“录像结束”的对话框半透明挡住，放大能看清。

## 原因

内核 src/core/processor.cpp 的 field::process_battle_command。真红莲之茧①处理时登记②（script/c2542230.lua 第86–93行 e2：EFFECT_DISABLE，影响对方怪兽区，条件 discon）；discon（第103–106行）是 Duel.GetAttacker()==装备怪兽 or Duel.GetAttackTarget()==装备怪兽，读的是内核的 core.attacker / core.attack_target。卷回时内核在第2780行问“是否继续攻击”（desc 30），回答否走 case 13（第2796–2808行）：第2805行 reset_phase(PHASE_DAMAGE) 后，第2806行 adjust_all() 排进一次局面调整（adjust_step case 2，第4882–4896行重新计算无效状态）。这次调整运行时 core.attacker / core.attack_target 还指着东方龙和栗子球，discon 仍为真，两只继续被无效。这两个指针要到之后的 case 0（第2414–2415行）才清零，而 case 0 清零后直接出“选择战斗指令”（PROCESSOR_SELECT_BATTLECMD），中间不再调整，所以无效状态一直留到下一次调整。伤害步骤结束的 case 39（第3238–3255行，第3251行 adjust_all）是同一个问题。脚本层修不了：回答“不继续攻击”这条路不设任何状态、不发事件，脚本分不出攻击已经取消。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/src/core/processor.cpp
+++ b/src/core/processor.cpp
@@ -2803,6 +2803,11 @@
 		core.chain_attack = FALSE;
 		core.units.begin()->step = -1;
 		reset_phase(PHASE_DAMAGE);
+		// the attack ended without a damage step (cancelled / negated / no replay):
+		// clear it before this adjust, so effects that apply only while a monster is attacking
+		// (conditions on Duel.GetAttacker / GetAttackTarget) stop applying now, not one adjust later
+		core.attacker = 0;
+		core.attack_target = 0;
 		adjust_all();
 		return FALSE;
 	}
@@ -3248,6 +3253,11 @@
 		infos.phase = PHASE_BATTLE_STEP;
 		pduel->write_buffer8(MSG_DAMAGE_STEP_END);
 		reset_phase(PHASE_DAMAGE);
+		if(!core.effect_damage_step) {
+			// the attack is over: clear it before this adjust (see case 13)
+			core.attacker = 0;
+			core.attack_target = 0;
+		}
 		adjust_all();
 		if(core.effect_damage_step)
 			return TRUE;
```

## 修后

- 录像：[qa16828_after.yrp](qa16828_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
