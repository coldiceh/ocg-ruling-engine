# Q&A 23595

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 闪光No.39 希望皇 霍普·电光皇(56832966)、疾行机人 三目骰子(27660735)、神圣防护罩 -反射镜力-(44095762) |
| 官方页面 | [Q&A 23595](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=23595&request_locale=ja) |
| 改动的文件 | c56832966.lua |

## 官方裁定

对方「疾行机人 三目骰子」的『这个回合，对方怪兽的攻击只有1次无效』正在适用的回合，自己用「闪光No.39 希望皇 霍普·电光皇」（①：这张卡进行战斗的场合，对方直到伤害步骤结束时卡的效果不能发动）直接攻击宣言，这次攻击被三目骰子的效果立刻无效。官方：在这次攻击宣言时，对方可以发动「神圣防护罩 -反射镜力-」。理由（官方原文括号里的说明）：攻击立刻被无效，就不再是『这张卡进行战斗的场合』，①的限制不再适用；而且即使攻击被无效，攻击宣言本身也已经进行过了，所以“攻击宣言时”才能发动的反射镜力时点也满足。

## 现状（修前）

修前：电光皇攻击宣言后，三目骰子登记的“攻击宣言时”永续处理立刻把攻击无效（有 attack_disabled 事件），引擎随后照常给对方开攻击宣言时的连锁窗口，但窗口里不列出神圣防护罩（probe 结果 absent），对方只能放弃；电光皇留在场上，反射镜力仍盖着。对照：攻击者换成通常怪兽、同样被三目骰子无效时，窗口里会给反射镜力（23595_control.json，PASS）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa23595_before.yrp](qa23595_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c56832966.lua 第39–41行 actcon（①那个 EFFECT_CANNOT_ACTIVATE 的条件）只写了 Duel.GetAttacker()==e:GetHandler() or Duel.GetAttackTarget()==e:GetHandler()。三目骰子在 EVENT_ATTACK_ANNOUNCE（内核 src/core/processor.cpp 第2716行）时调用 Duel.NegateAttack，内核 PROCESSOR_ATTACK_DISABLE（processor.cpp 第509–534行）只给攻击怪兽加 EFFECT_ATTACK_DISABLED 和 STATUS_ATTACK_CANCELED，不清空 core.attacker（要到 processor.cpp 第2414行下一轮战斗指令开始、或第3283行战斗阶段结束才清空）。所以攻击被无效之后打开的攻击宣言窗口里 GetAttacker() 仍是电光皇，条件仍成立，对方被禁止发动。内核保留攻击者本身没错（官方也说攻击宣言已经进行了，攻击宣言时的效果要能发动），错在脚本没把“攻击已被无效”排除在“进行战斗”之外。修法：不在伤害步骤时，攻击怪兽带 STATUS_ATTACK_CANCELED（攻击已被无效或中止）就不再算这张卡进行战斗；伤害步骤（PHASE_DAMAGE / PHASE_DAMAGE_CAL）里保持原样，因为内核 adjust_step 的“attack cancel”（processor.cpp 第5124–5131行）在伤害步骤里战斗对象离场（例如被战斗破坏送去墓地）时也会给攻击怪兽设 STATUS_ATTACK_CANCELED，只看这个状态会让伤害步骤结束时对方的效果解禁，改变官方没问到的行为（实测：去掉阶段判断时，被电光皇战斗破坏的「杀人番茄」在伤害步骤结束时会被给出发动机会，原引擎不给）。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c56832966.lua
+++ b/script/c56832966.lua
@@ -37,7 +37,12 @@
 	return c:IsFaceup() and c:IsSetCard(0x107f) and c:IsType(TYPE_XYZ) and c:IsRank(4)
 end
 function c56832966.actcon(e)
-	return Duel.GetAttacker()==e:GetHandler() or Duel.GetAttackTarget()==e:GetHandler()
+	local c=e:GetHandler()
+	local a=Duel.GetAttacker()
+	if not a or (a~=c and Duel.GetAttackTarget()~=c) then return false end
+	--an attack negated before the damage step (e.g. at the attack declaration) means this card no longer battles
+	local ph=Duel.GetCurrentPhase()
+	return ph==PHASE_DAMAGE or ph==PHASE_DAMAGE_CAL or not a:IsStatus(STATUS_ATTACK_CANCELED)
 end
 function c56832966.atkcon(e,tp,eg,ep,ev,re,r,rp)
 	return e:GetHandler():GetBattleTarget()~=nil and e:GetHandler():GetOverlayGroup():IsExists(Card.IsSetCard,1,nil,0x107f)
```

## 修后

- 录像：[qa23595_after.yrp](qa23595_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
