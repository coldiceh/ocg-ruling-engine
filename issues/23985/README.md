# Q&A 23985

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 事务回滚(6351147)、武器呼唤(38960450)、沙尘之大风暴(23924608)、巨星坠(43986064)、颉颃胜负(15693423)、红化血染之黄金国永生药(20612097) |
| 官方页面 | [Q&A 23985](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=23985&request_locale=ja) |
| 改动的文件 | c23924608.lua、c43986064.lua |

## 官方裁定

官方总原则：事务回滚①（是卡的发动）可以无视原通常陷阱写的『1回合1次/1回合1张』和代价，但除此以外的“卡的发动的条件”“效果的发动的条件”都必须满足才能以它为对象；②（不进行卡的发动）同样无视『1回合1次/1张』和代价，另外『这张卡发动的回合，……』这类卡的发动的条件也可以无视，只有效果的发动的条件必须满足。处理时原卡的效果处理部分原则上都适用；但『这张卡发动的回合』这类以进行过卡的发动为条件的处理，①适用、②不适用。本次修的两问：(B) 沙尘之大风暴的『这张卡发动的回合，自己不能进行战斗阶段』是它卡的发动的条件，作为①的对象时必须满足——进行过战斗阶段的回合不能以沙尘为对象，以沙尘为对象的回合也不能进行战斗阶段；作为②的对象时可以无视。(C) 巨星坠的『不能对应这张卡的发动让不持有等级的怪兽的效果发动』既不是卡的发动的条件，也不是效果处理，所以①②都不考虑：双方都可以连锁事务回滚的卡的发动或效果的发动，发动不持有等级的怪兽的效果。

## 现状（修前）

23985-b：P0 回合进入战斗阶段后回到主要阶段2，发动事务回滚①选对象时，对方墓地的沙尘之大风暴和对照的强欲之瓶都被列为可选；修前录像里真的选了沙尘并结算（LP 8000→4000，对方盖着的折断的竹光被破坏）。另外对照1：主要阶段1用①复制沙尘结算后，修前仍然可以进入战斗阶段（官方说不能）。23985-c：事务回滚①以对方墓地的巨星坠为对象、复制的效果以对方的入魔死神 塔那托斯（超量，没有等级）为对象时，巨星坠的连锁限制也加上了，P1 根本没有连锁窗口，塔那托斯的效果不能连锁发动，结算后塔那托斯攻击力变0。②复制时（23985-c2）没有这个限制。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa23985-b_before.yrp](qa23985-b_before.yrp)、[qa23985-c_before.yrp](qa23985-c_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

两处都是单卡脚本没有区分“这张卡自己发动”和“被别的卡的发动复制（代价被无视）”：沙尘把①应当继承的卡的发动条件写在了复制时会被跳过的 cost 里；巨星坠把①②都不该继承的连锁限制只用“是不是卡的发动”来判断。(1) script/c23924608.lua（沙尘之大风暴）第15–24行：『这张卡发动的回合不能进行战斗阶段』的检查（第16行 Duel.GetActivityCount(tp,ACTIVITY_BATTLE_PHASE)==0）和誓约效果 EFFECT_CANNOT_BP（第17–23行）只写在 cost 里。事务回滚 script/c6351147.lua 第36–37行 s.filter 用 c:CheckActivateEffect(false,true,false)、第51行用 CheckActivateEffect(false,true,true)，第2个布尔参数 neglect_cost=true；内核 src/core/effect.cpp 第416–435行 is_activate_ready 在 neglect_cost 时根本不调用 cost，并把复制方效果的 cost_checked 置 FALSE（第434、451行）。无视代价本身是对的（官方：代价可以无视），但沙尘把“卡的发动的条件”也写在 cost 里，于是①复制时这个条件和誓约限制一起丢了：打过战斗阶段也能选沙尘，选了以后照样能进战斗阶段。(2) script/c43986064.lua（巨星坠）第22–24行：target 里 `if e:IsHasType(EFFECT_TYPE_ACTIVATE) then Duel.SetChainLimit(c43986064.chainlm) end`。复制时 target 是用复制方的效果调用的（c6351147.lua 第56行 tg(e,tp,ceg,cep,cev,cre,cr,crp,1)），①的 e1 是 EFFECT_TYPE_ACTIVATE（c6351147.lua 第6行），所以连锁限制照样加上；②的 e2 是 QUICK_O（第16行），所以没加，这就是 c2 一致而 c 不一致的原因。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c23924608.lua
+++ b/script/c23924608.lua
@@ -14,6 +14,9 @@
 end
 function c23924608.cost(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return Duel.GetActivityCount(tp,ACTIVITY_BATTLE_PHASE)==0 end
+	c23924608.bplimit(e,tp)
+end
+function c23924608.bplimit(e,tp)
 	local e1=Effect.CreateEffect(e:GetHandler())
 	e1:SetType(EFFECT_TYPE_FIELD)
 	e1:SetCode(EFFECT_CANNOT_BP)
@@ -24,7 +27,11 @@
 end
 function c23924608.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 	if chkc then return chkc:IsOnField() and chkc:IsType(TYPE_SPELL+TYPE_TRAP) and chkc~=e:GetHandler() end
-	if chk==0 then return Duel.IsExistingTarget(Card.IsType,tp,LOCATION_ONFIELD,LOCATION_ONFIELD,1,e:GetHandler(),TYPE_SPELL+TYPE_TRAP) end
+	--copied by a card activation (cost neglected): the activation-turn restriction still applies
+	local copied=e:IsHasType(EFFECT_TYPE_ACTIVATE) and not e:IsCostChecked()
+	if chk==0 then return (not copied or Duel.GetActivityCount(tp,ACTIVITY_BATTLE_PHASE)==0)
+		and Duel.IsExistingTarget(Card.IsType,tp,LOCATION_ONFIELD,LOCATION_ONFIELD,1,e:GetHandler(),TYPE_SPELL+TYPE_TRAP) end
+	if copied then c23924608.bplimit(e,tp) end
 	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
 	local g=Duel.SelectTarget(tp,Card.IsType,tp,LOCATION_ONFIELD,LOCATION_ONFIELD,1,2,e:GetHandler(),TYPE_SPELL+TYPE_TRAP)
 	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,g:GetCount(),0,0)
--- a/script/c43986064.lua
+++ b/script/c43986064.lua
@@ -19,7 +19,7 @@
 	if chk==0 then return Duel.IsExistingTarget(c43986064.filter,tp,LOCATION_MZONE,LOCATION_MZONE,1,nil) end
 	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FACEUP)
 	Duel.SelectTarget(tp,c43986064.filter,tp,LOCATION_MZONE,LOCATION_MZONE,1,1,nil)
-	if e:IsHasType(EFFECT_TYPE_ACTIVATE) then
+	if e:IsCostChecked() and e:IsHasType(EFFECT_TYPE_ACTIVATE) then
 		Duel.SetChainLimit(c43986064.chainlm)
 	end
 end
```

## 修后

- 录像：[qa23985-b_after.yrp](qa23985-b_after.yrp)、[qa23985-c_after.yrp](qa23985-c_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
