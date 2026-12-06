# Q&A 15899

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 传说的骑士 赫谟(84565800)、No.8 纹章王 基因组继承者(47387961)、新空间侠·黑暗豹(43237273)、独眼学艺者(75620895)、元素英雄 神·新宇侠(31111109)、混沌No.69 纹章死神 沌徽(11522979) |
| 官方页面 | [Q&A 15899](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=15899&request_locale=ja) |
| 改动的文件 | c84565800.lua、c47387961.lua、c43237273.lua、c75620895.lua、c31111109.lua、c11522979.lua、c84565800.lua、c47387961.lua、c43237273.lua、c75620895.lua、c31111109.lua、c11522979.lua |

## 官方裁定

官方：赫谟②（1回合1次，被选为攻击对象时以自己墓地1只效果怪兽为对象，直到下次自己回合的结束阶段当作那只怪兽的同名卡、得到相同效果）可以选墓地的同名「传说的骑士 赫谟」作对象；这样处理后，它被视为已经得到赫谟的卡名和效果，所以那个回合不能再发动②。官方列为同样处理的有混沌幻影、凶饿毒融合龙、霸王眷龙 凶饿毒、霸王紫龙 异色眼猛毒龙、混沌No.69 纹章死神 沌徽、No.69 纹章神 盾徽、No.8 纹章王 基因组继承者、元素英雄 神·新宇侠、新空间侠·黑暗豹、独眼学艺者、拟似空间：用自己的复制效果复制（或除外）同名卡可以，但之后同一回合不能再发动这个复制效果（独眼学艺者的限制本来就是'在场上表侧表示存在期间只能用1次'）。

## 现状（修前）

原版（sim-latest）：赫谟第1次以墓地同名赫谟为对象处理完后，同一回合第2次被选为攻击对象时仍询问是否发动②，答'是'还能以墓地赫谟为对象再处理一次。No.8、黑暗豹、独眼学艺者、神·新宇侠同样：复制对方同名卡（或除外墓地同名卡）后，同一回合空闲菜单里仍有这个效果，能第2次、第3次发动。沌徽：原场景第1次的代价取除的是No.69，之后'有No.69作素材'不成立，没有选项是因为条件没了，测不到这条裁定；改为取除别的素材、保留No.69 后，原版同样能再发动（攻击力4000→8000→12000）。名单里另外6张（混沌幻影、凶饿毒融合龙、霸王眷龙 凶饿毒、霸王紫龙 异色眼猛毒龙、No.69 盾徽、拟似空间）原版本来就对。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa15899_before.yrp](qa15899_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

CopyEffect（内核 src/core/card.cpp:2010 copy_effect，2023 行对复制者调用被复制卡的 initial_effect）每次都新建效果对象；SetCountLimit(1)（libeffect.cpp:167–182，count_code=0）的'1回合1次'计数记在效果对象自己身上（effect.cpp:163 check_count_limit、670 dec_count），所以复制到同名卡时新来的那个效果是另一个对象，次数单独计、还是满的。名单里一致的几张在脚本里另有共用限制：混沌幻影 c30312361.lua:23、凶饿毒融合龙 c41209827.lua:68、霸王眷龙 凶饿毒 c43387895.lua:33、异色眼猛毒龙 c45014450.lua:74、拟似空间 c77584012.lua:22 在代价里检查并登记以自身卡号为编号的标记（标记挂在发动的那张卡上；复制来的同名效果用同一个函数、同一个编号，所以也被挡住）；No.69 c2407234.lua:19 用 SetCountLimit(1,2407234) 按卡名计次。不一致的6张只有 SetCountLimit(1)：c84565800.lua:26（②，没有代价函数）、c47387961.lua:11、c43237273.lua:9、c75620895.lua:11–12（另带 NO_TURN_RESET；代价 19–22 行只取除素材）、c31111109.lua:12（代价 40–48 行只除外）、c11522979.lua:23（代价 46–49 行只取除素材）。判断该改卡片脚本、不改内核或通用函数：'复制来的效果是新效果、单独计次'对复制别的卡是对的（官方 7031：黑暗豹用过自身效果后仍能发动复制来的混沌幻影效果），只有复制到自己同名卡时才要共用次数，而内核没有'这是同一个效果'的概念；上游对这条裁定的现成做法就是逐卡加自身标记。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c84565800.lua
+++ b/script/c84565800.lua
@@ -24,6 +24,7 @@
 	e3:SetCode(EVENT_BE_BATTLE_TARGET)
 	e3:SetProperty(EFFECT_FLAG_CARD_TARGET)
 	e3:SetCountLimit(1)
+	e3:SetCost(c84565800.cpcost)
 	e3:SetTarget(c84565800.cptg)
 	e3:SetOperation(c84565800.cpop)
 	c:RegisterEffect(e3)
@@ -44,6 +45,10 @@
 		Duel.Remove(tc,POS_FACEUP,REASON_EFFECT)
 	end
 end
+function c84565800.cpcost(e,tp,eg,ep,ev,re,r,rp,chk)
+	if chk==0 then return e:GetHandler():GetFlagEffect(84565800)==0 end
+	e:GetHandler():RegisterFlagEffect(84565800,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
+end
 function c84565800.cpfilter(c)
 	return c:IsType(TYPE_EFFECT)
 end
--- a/script/c47387961.lua
+++ b/script/c47387961.lua
@@ -11,11 +11,16 @@
 	e1:SetCountLimit(1)
 	e1:SetProperty(EFFECT_FLAG_CARD_TARGET)
 	e1:SetRange(LOCATION_MZONE)
+	e1:SetCost(c47387961.cost)
 	e1:SetTarget(c47387961.target)
 	e1:SetOperation(c47387961.operation)
 	c:RegisterEffect(e1)
 end
 aux.xyz_number[47387961]=8
+function c47387961.cost(e,tp,eg,ep,ev,re,r,rp,chk)
+	if chk==0 then return e:GetHandler():GetFlagEffect(47387961)==0 end
+	e:GetHandler():RegisterFlagEffect(47387961,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
+end
 function c47387961.filter(c)
 	return c:IsFaceup() and c:IsType(TYPE_XYZ)
 end
--- a/script/c43237273.lua
+++ b/script/c43237273.lua
@@ -7,10 +7,15 @@
 	e1:SetType(EFFECT_TYPE_IGNITION)
 	e1:SetRange(LOCATION_MZONE)
 	e1:SetCountLimit(1)
+	e1:SetCost(c43237273.cost)
 	e1:SetTarget(c43237273.target)
 	e1:SetOperation(c43237273.operation)
 	c:RegisterEffect(e1)
 end
+function c43237273.cost(e,tp,eg,ep,ev,re,r,rp,chk)
+	if chk==0 then return e:GetHandler():GetFlagEffect(43237273)==0 end
+	e:GetHandler():RegisterFlagEffect(43237273,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
+end
 function c43237273.filter(c)
 	return c:IsFaceup() and not c:IsType(TYPE_TOKEN)
 end
--- a/script/c75620895.lua
+++ b/script/c75620895.lua
@@ -17,8 +17,10 @@
 	c:RegisterEffect(e1)
 end
 function c75620895.cost(e,tp,eg,ep,ev,re,r,rp,chk)
-	if chk==0 then return e:GetHandler():CheckRemoveOverlayCard(tp,1,REASON_COST) end
-	e:GetHandler():RemoveOverlayCard(tp,1,1,REASON_COST)
+	local c=e:GetHandler()
+	if chk==0 then return c:GetFlagEffect(75620895)==0 and c:CheckRemoveOverlayCard(tp,1,REASON_COST) end
+	c:RemoveOverlayCard(tp,1,1,REASON_COST)
+	c:RegisterFlagEffect(75620895,RESET_EVENT+RESETS_STANDARD,0,1)
 end
 function c75620895.filter(c)
 	return c:IsFaceup() and c:IsType(TYPE_XYZ)
--- a/script/c31111109.lua
+++ b/script/c31111109.lua
@@ -38,7 +38,9 @@
 	return c:IsSetCard(0x9,0x1f,0x8) and c:IsType(TYPE_MONSTER) and c:IsAbleToRemoveAsCost()
 end
 function c31111109.copycost(e,tp,eg,ep,ev,re,r,rp,chk)
-	if chk==0 then return Duel.IsExistingMatchingCard(c31111109.filter,tp,LOCATION_GRAVE,0,1,nil) end
+	if chk==0 then return e:GetHandler():GetFlagEffect(31111109)==0
+		and Duel.IsExistingMatchingCard(c31111109.filter,tp,LOCATION_GRAVE,0,1,nil) end
+	e:GetHandler():RegisterFlagEffect(31111109,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
 	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_REMOVE)
 	local g=Duel.SelectMatchingCard(tp,c31111109.filter,tp,LOCATION_GRAVE,0,1,1,nil)
 	local tc=g:GetFirst()
--- a/script/c11522979.lua
+++ b/script/c11522979.lua
@@ -44,8 +44,10 @@
 	return e:GetHandler():GetOverlayGroup():IsExists(Card.IsCode,1,nil,2407234)
 end
 function c11522979.cost(e,tp,eg,ep,ev,re,r,rp,chk)
-	if chk==0 then return e:GetHandler():CheckRemoveOverlayCard(tp,1,REASON_COST) end
-	e:GetHandler():RemoveOverlayCard(tp,1,1,REASON_COST)
+	local c=e:GetHandler()
+	if chk==0 then return c:GetFlagEffect(11522979)==0 and c:CheckRemoveOverlayCard(tp,1,REASON_COST) end
+	c:RemoveOverlayCard(tp,1,1,REASON_COST)
+	c:RegisterFlagEffect(11522979,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
 end
 function c11522979.filter(c)
 	return c:IsFaceup() and c:IsType(TYPE_XYZ)
```

## 修后

- 录像：[qa15899_after.yrp](qa15899_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
