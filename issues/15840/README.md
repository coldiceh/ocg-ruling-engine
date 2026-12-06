# Q&A 15840

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 轮盘蜘蛛(36708764)、禁忌的圣枪(27243130) |
| 官方页面 | [Q&A 15840](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=15840&request_locale=ja) |
| 改动的文件 | c36708764.lua |

## 官方裁定

在轮盘蜘蛛（对方怪兽攻击宣言时发动，掷1次骰子，适用出现数目的效果）的发动上，连锁发动禁忌的圣枪，以攻击怪兽为对象（攻击力-800，不受其他魔法·陷阱卡的效果影响）。官方：轮盘蜘蛛处理时，攻击怪兽不受魔法卡的效果影响，也照常掷骰，能处理的就处理；只有出目1（自己基本分变成一半）照常处理，出其他数目都不适用。本次要修的是出目2：这次攻击不能变成对自己的直接攻击，原来的攻击照常进行（出目1、5、6 修前就和官方一致）。

## 现状（修前）

修前（sim-latest，场景 official-die-2，seed 14）：P1 精灵剑士宣言攻击 P0 基因狼人，P0 发动轮盘蜘蛛，P1 连锁圣枪指定精灵剑士（攻击力1400→600，不受魔法效果影响）。轮盘蜘蛛掷出2，引擎仍把这次攻击改成对 P0 的直接攻击（掷骰后多出一个对象为空的 attack 事件），P0 受 600 战斗伤害（8000→7400），基因狼人没有参与战斗。修后（单补丁、整合版相同）：掷出2 什么都不做，精灵剑士继续攻击基因狼人（600 对 2000），P1 受 1400 战斗伤害（8000→6600），精灵剑士被战斗破坏；不连锁圣枪的正对照（15840/control-die-2）三版都照常改成直接攻击，P0 受 1400。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa15840_before.yrp](qa15840_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c36708764.lua 第28–30行（出目2 分支）：直接调用 Duel.ChangeAttackTarget(nil)，不检查攻击怪兽是否受这张卡的效果影响。内核 Duel.ChangeAttackTarget（src/core/libduel.cpp 第1666–1710行，判断在第1679行）只看攻击怪兽在不在、能不能攻击（is_capable_attack）、攻击是否已中止（STATUS_ATTACK_CANCELED）以及'不能直接攻击'，不看免疫，所以圣枪适用中的攻击怪兽照样被改成直接攻击。其他分支修前已有免疫判断或由内核挡住：出目3、4 第38、50行有 not at:IsImmuneToEffect(e)；出目5 的 Duel.NegateAttack 在 src/core/processor.cpp 第517行检查 is_affect_by_effect；出目6 的 Duel.Destroy 不破坏不受该效果影响的卡。修法（与 15838 是同一处修改）：新增 c36708764.atkcheck(at,e) = at and at:IsAttackable() and not at:IsStatus(STATUS_ATTACK_CANCELED) and not at:IsImmuneToEffect(e)（'这次攻击还在进行、攻击怪兽受本效果影响'），出目2 先过这个检查再改直接攻击；出目3、4、5 也改用它，出目6 去掉 IsControler(1-tp)（这几处的作用见 records/15838.json）。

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

- 录像：[qa15840_after.yrp](qa15840_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
