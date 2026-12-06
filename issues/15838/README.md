# Q&A 15838

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 轮盘蜘蛛(36708764)、二重魔术臂束缚(72621670) |
| 官方页面 | [Q&A 15838](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=15838&request_locale=ja) |
| 改动的文件 | c36708764.lua |

## 官方裁定

在轮盘蜘蛛（对方怪兽攻击宣言时发动，掷1次骰子，适用出现数目的效果）的发动上，自己连锁发动二重魔术臂束缚，把对方的攻击怪兽的控制权拿到自己这边。官方：轮盘蜘蛛处理时，攻击怪兽已经由自己控制，也照常掷骰，能处理的就处理：出目1（自己基本分变成一半）和出目6（破坏那只对方怪兽，也就是这只已被自己夺来的原攻击怪兽）照常处理；出其他数目都不适用——出目2 不把攻击改成直接攻击，出目3、4 不转移攻击对象、不进行伤害计算，出目5 不无效攻击、不给与伤害。

## 现状（修前）

修前（sim-latest）：P1 精灵剑士（1400）宣言攻击 P0 基因狼人，P0 发动轮盘蜘蛛，再连锁二重魔术臂束缚（解放自己 2 只怪兽），把精灵剑士和青眼白龙夺到 P0 场上。轮盘蜘蛛处理：出目1 照常减半、出目2 没改成直接攻击（这两项本来一致）；出目5 仍'无效攻击'并给 P1 1400 效果伤害（8000→6600）；出目6 没有破坏精灵剑士，它留在 P0 场上；出目3 仍要求 P0 选自己场上 1 只怪兽，选同样被夺来的青眼白龙后真的进行了精灵剑士对青眼白龙的伤害计算（两只都由 P0 控制），P0 受 1600 战斗伤害（8000→6400），精灵剑士被战斗破坏；出目4 在对方还留着魔物狩人时，强制 P0 选魔物狩人并进行精灵剑士（P0 控制）对魔物狩人的伤害计算，P0 受 100（8000→7900），精灵剑士被战斗破坏。修后（单补丁、整合版相同）：出目5 什么都不做、双方 8000；出目6 精灵剑士被效果破坏送去 P1 墓地；出目3、4 选完怪兽后不进行伤害计算，双方 8000、没有怪兽被破坏；出目1、2 不变。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa15838-die3_before.yrp](qa15838-die3_before.yrp)、[qa15838-die4_before.yrp](qa15838-die4_before.yrp)、[qa15838-die6_before.yrp](qa15838-die6_before.yrp)、[qa15838_before.yrp](qa15838_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c36708764.lua（activate，第22–67行）。二重魔术臂束缚处理完后，内核 adjust 发现攻击怪兽现在的控制者和攻击宣言时不同（src/core/processor.cpp 第5110行），给它设上 STATUS_ATTACK_CANCELED（第5112行），正常战斗流程就此中止；但脚本出目3、4、5、6 都没看这个状态：(1) 第38行、第50行（出目3、4）在让玩家选完怪兽之后（第36、48行）只查 at:IsAttackable() 和免疫——IsAttackable 就是 card::is_capable_attack（src/core/card.cpp 第3958行），只看表示形式、不能攻击、攻击被无效、跳过战斗阶段，不管控制权变更；而 Duel.CalculateDamage（src/core/libduel.cpp 第1712行）不检查攻击是否已中止，直接开伤害步骤，于是夺来的攻击怪兽和所选怪兽真的进行了伤害计算。(2) 第57行（出目5）只查 IsRelateToEffect，Duel.NegateAttack（libduel.cpp 第2491行 → processor.cpp 第509行 PROCESSOR_ATTACK_DISABLE）也不查 STATUS_ATTACK_CANCELED，于是对已中止的攻击再'无效'一次并给 1400 伤害。(3) 第63行（出目6）多写了 at:IsControler(1-tp)，控制权到 P0 后就不破坏，与官方'出目6照常处理'相反。出目2 本来一致，是因为 Duel.ChangeAttackTarget 自己会拒绝已中止的攻击（libduel.cpp 第1679行）。修法：新增 c36708764.atkcheck(at,e) = at and at:IsAttackable() and not at:IsStatus(STATUS_ATTACK_CANCELED) and not at:IsImmuneToEffect(e)，即 ygopro-scripts 里判断'这次攻击还在进行'的通用写法（如 c26533075、c56120475 的 IsAttackable() and not IsStatus(STATUS_ATTACK_CANCELED)）再加'攻击怪兽受本效果影响'；出目2、3、4、5 都先过这个检查（3、4 仍在选怪兽之后检查），出目6 去掉 IsControler(1-tp)，只要那只怪兽还和效果有关系就破坏。同一处修改也修好 15840 的出目2（攻击怪兽不受魔法效果影响）。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c36708764.lua
+++ b/script/c36708764.lua
@@ -26,7 +26,9 @@
 		Duel.SetLP(tp,math.ceil(lp/2))
 		return
 	elseif dc==2 then
-		Duel.ChangeAttackTarget(nil)
+		if c36708764.atkcheck(Duel.GetAttacker(),e) then
+			Duel.ChangeAttackTarget(nil)
+		end
 		return
 	elseif dc==3 then
 		local bc=Duel.GetAttackTarget()
@@ -35,7 +37,7 @@
 			Duel.Hint(HINT_SELECTMSG,tp,aux.Stringid(36708764,0))
 			local tc=g:Select(tp,1,1,nil):GetFirst()
 			local at=Duel.GetAttacker()
-			if at:IsAttackable() and not at:IsImmuneToEffect(e) and not tc:IsImmuneToEffect(e) then
+			if c36708764.atkcheck(at,e) and not tc:IsImmuneToEffect(e) then
 				Duel.CalculateDamage(at,tc)
 			end
 		end
@@ -47,21 +49,25 @@
 			Duel.Hint(HINT_SELECTMSG,tp,aux.Stringid(36708764,0))
 			local tc=g:Select(tp,1,1,nil):GetFirst()
 			local at=Duel.GetAttacker()
-			if at:IsAttackable() and not at:IsImmuneToEffect(e) and not tc:IsImmuneToEffect(e) then
+			if c36708764.atkcheck(at,e) and not tc:IsImmuneToEffect(e) then
 				Duel.CalculateDamage(at,tc)
 			end
 		end
 		return
 	elseif dc==5 then
 		local at=Duel.GetFirstTarget()
-		if at:IsRelateToEffect(e) and Duel.NegateAttack() and at:GetAttack()>0 then
+		if at:IsRelateToEffect(e) and c36708764.atkcheck(at,e) and Duel.NegateAttack() and at:GetAttack()>0 then
 			Duel.Damage(1-tp,at:GetAttack(),REASON_EFFECT)
 		end
 		return
 	elseif dc==6 then
 		local at=Duel.GetFirstTarget()
-		if at:IsRelateToEffect(e) and at:IsControler(1-tp) and at:IsType(TYPE_MONSTER) then
+		if at:IsRelateToEffect(e) and at:IsType(TYPE_MONSTER) then
 			Duel.Destroy(at,REASON_EFFECT)
 		end
 	end
 end
+--2~5 apply to "that attack": not applied once the attack has stopped (e.g. the attacker's control switched) or the attacker is unaffected
+function c36708764.atkcheck(at,e)
+	return at and at:IsAttackable() and not at:IsStatus(STATUS_ATTACK_CANCELED) and not at:IsImmuneToEffect(e)
+end
```

## 修后

- 录像：[qa15838-die3_after.yrp](qa15838-die3_after.yrp)、[qa15838-die4_after.yrp](qa15838-die4_after.yrp)、[qa15838-die6_after.yrp](qa15838-die6_after.yrp)、[qa15838_after.yrp](qa15838_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
