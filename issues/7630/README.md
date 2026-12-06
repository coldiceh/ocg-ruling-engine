# Q&A 7630

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 星态龙(41517789)、鬼计之馆(99795159) |
| 官方页面 | [Q&A 7630](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=7630&request_locale=ja) |
| 改动的文件 | c41517789.lua |

## 官方裁定

鬼计之馆适用中，星态龙最初选择攻击对象时不能选里侧守备表示怪兽：对方场上有表侧怪兽就只能选表侧怪兽；只有里侧守备怪兽时就以玩家为攻击对象（直接攻击）。星态龙宣言攻击后，因自身③变成『直到伤害步骤结束时不受其他卡的效果影响』，鬼计之馆给的直接攻击不再成立，于是发生战斗卷回；卷回重选攻击对象时它已不受鬼计之馆影响，可以选里侧守备怪兽。另外星态龙给与的战斗伤害不减半。

## 现状（修前）

原引擎在选星态龙攻击的那一刻它就已经免疫，鬼计之馆的两条攻击限制都不适用：7630（对方只有里侧守备的兵主部）最初选攻击对象直接列出兵主部，没有直接攻击，也不发生卷回，可以直接攻击并战斗破坏里侧的兵主部；7630-b（表侧的魔物狩人+里侧的兵主部）最初选攻击对象两只都能选。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa7630_before.yrp](qa7630_before.yrp)、[qa7630b_before.yrp](qa7630b_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c41517789.lua 第38-40行 immcon 只判断 Duel.GetAttacker()==e:GetHandler()。内核在 process_battle_command 第1步选出攻击怪兽时就设置了攻击者（src/core/processor.cpp:2533 core.attacker = core.attackable_cards[sel]），早于第4步选攻击对象（processor.cpp:2589 get_attack_target）和第8步攻击宣言（processor.cpp:2715 发出 EVENT_ATTACK_ANNOUNCE）。所以选攻击对象时星态龙已经不受鬼计之馆影响，get_attack_target 里对鬼计之馆 EFFECT_CANNOT_SELECT_BATTLE_TARGET（src/core/field.cpp:2488）和 EFFECT_DIRECT_ATTACK（field.cpp:2495）的检查都被免疫跳过；宣言前后状态没有变化，卷回检查（field.cpp:2502 confirm_attack_target、processor.cpp:5123）也就不会触发。官方『这张卡攻击的场合』的免疫要从攻击宣言时开始。修法：攻击宣言时（EVENT_ATTACK_ANNOUNCE）给自身登记标记，重置条件 RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_DAMAGE（内核在伤害步骤结束 processor.cpp:3250 和不进伤害步骤就结束攻击 processor.cpp:2805 都会 reset_phase(PHASE_DAMAGE)），免疫条件改为『是攻击者且有该标记』。之后的直接攻击失效→卷回→重选由内核现有机制完成。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c41517789.lua
+++ b/script/c41517789.lua
@@ -30,13 +30,24 @@
 	e4:SetCondition(c41517789.immcon)
 	e4:SetValue(c41517789.efilter)
 	c:RegisterEffect(e4)
+	--the immunity starts at the attack declaration, not while the attack target is being chosen
+	local e5=Effect.CreateEffect(c)
+	e5:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
+	e5:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
+	e5:SetCode(EVENT_ATTACK_ANNOUNCE)
+	e5:SetOperation(c41517789.regop)
+	c:RegisterEffect(e5)
 end
 function c41517789.sumsuc(e,tp,eg,ep,ev,re,r,rp)
 	if not e:GetHandler():IsSummonType(SUMMON_TYPE_SYNCHRO) then return end
 	Duel.SetChainLimitTillChainEnd(aux.FALSE)
 end
+function c41517789.regop(e,tp,eg,ep,ev,re,r,rp)
+	e:GetHandler():RegisterFlagEffect(41517789,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_DAMAGE,0,1)
+end
 function c41517789.immcon(e)
-	return Duel.GetAttacker()==e:GetHandler()
+	local c=e:GetHandler()
+	return Duel.GetAttacker()==c and c:GetFlagEffect(41517789)>0
 end
 function c41517789.efilter(e,te)
 	return te:GetOwner()~=e:GetOwner()
```

## 修后

- 录像：[qa7630_after.yrp](qa7630_after.yrp)、[qa7630b_after.yrp](qa7630b_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
