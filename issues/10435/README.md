# Q&A 10435

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 极战机王 战神机人(54702678)、阿匹卜之化神(28649820) |
| 官方页面 | [Q&A 10435](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=10435&request_locale=ja) |
| 改动的文件 | c54702678.lua |

## 官方裁定

战神机人攻击宣言后，战斗破坏衍生物，或当作怪兽特殊召唤的阿匹卜之化神这类陷阱怪兽时，“给与对方1000分伤害”的效果照样发动（官方原话：破坏特殊召唤的阿匹卜之化神等或衍生物的场合，1000伤害效果也发动）。

## 现状（修前）

修前引擎：战神机人攻击守备表示的阿匹卜之化神（陷阱怪兽，守1800）并战斗破坏后，只在伤害计算后连锁了“攻击的效果怪兽效果无效”（desc 875242848）；阿匹卜之化神进墓地后，1000伤害效果（desc 875242849）没有发动，对方基本分仍为8000。同一路线下破坏衍生物的子场景 10435 能正常伤害。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa10435_before.yrp](qa10435_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c54702678.lua 第56–59行的伤害效果条件 damcon：`return c:IsRelateToBattle() and c:GetBattleTarget():IsType(TYPE_MONSTER)`（第27行 e3:SetCondition 引用）。内核 src/core/processor.cpp 伤害步骤中，case 33（第3171行）先用 add_process(PROCESSOR_DESTROY, …, REASON_BATTLE)（第3180行）把被战斗破坏的卡送去墓地，case 34（第3185行起）才发出 EVENT_BATTLE_DESTROYING（第3202行），诱发条件在这时才检查。陷阱怪兽进墓地后，“当作怪兽”的效果已经重置，它只是一张永续陷阱卡，IsType(TYPE_MONSTER) 为假，所以条件不成立，效果不发动。衍生物这时仍是怪兽类型，所以衍生物的场景正常。卡文只要求“战斗破坏对方怪兽”，通用函数 aux.bdocon（script/utility.lua 第772–775行：IsRelateToBattle() 且 IsStatus(STATUS_OPPO_BATTLE)）正好对应；STATUS_OPPO_BATTLE 在伤害计算时双方控制者不同就设置（processor.cpp 第2953–2955行），到伤害步骤结束才清掉（第3242–3244行），不受被破坏的卡离场后类型变化的影响。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c54702678.lua
+++ b/script/c54702678.lua
@@ -24,7 +24,7 @@
 	e3:SetCode(EVENT_BATTLE_DESTROYING)
 	e3:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_F)
 	e3:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
-	e3:SetCondition(c54702678.damcon)
+	e3:SetCondition(aux.bdocon)
 	e3:SetTarget(c54702678.damtg)
 	e3:SetOperation(c54702678.damop)
 	c:RegisterEffect(e3)
@@ -53,10 +53,6 @@
 	e2:SetReset(RESET_EVENT+0x57a0000)
 	bc:RegisterEffect(e2)
 end
-function c54702678.damcon(e,tp,eg,ep,ev,re,r,rp)
-	local c=e:GetHandler()
-	return c:IsRelateToBattle() and c:GetBattleTarget():IsType(TYPE_MONSTER)
-end
 function c54702678.damtg(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return true end
 	Duel.SetTargetPlayer(1-tp)
```

## 修后

- 录像：[qa10435_after.yrp](qa10435_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
