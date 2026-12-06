# Q&A 13567

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 圣剑 加拉廷(14745409)、旗鼓堂堂(25067275) |
| 官方页面 | [Q&A 13567](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=13567&request_locale=ja) |
| 改动的文件 | c25067275.lua |

## 官方裁定

圣剑 加拉廷带有『在自己场上只能有1张表侧表示存在』的限制。自己场上已经有表侧表示的加拉廷时，旗鼓堂堂不能把墓地的加拉廷选为对象，也就是不能以墓地的加拉廷为对象发动旗鼓堂堂。连锁加拉廷这张卡的发动来发动旗鼓堂堂时也一样：不能以墓地的加拉廷为对象发动。

## 现状（修前）

修前引擎在两个子场景里都允许：旗鼓堂堂选『自己墓地的装备魔法』那一步，候选里墓地的加拉廷和恶魔之斧都有。修前录像里实际选了墓地的加拉廷：①场上已装备加拉廷时，旗鼓堂堂以墓地加拉廷和魔物狩人为对象发动并结算，墓地加拉廷被装备到魔物狩人上（场上出现两张表侧加拉廷），随后被规则破坏送回墓地；②连锁加拉廷的发动时，连锁2的旗鼓堂堂先把墓地加拉廷装备上去，它马上被规则破坏回墓地，然后连锁1的加拉廷照常装备。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa13567-b_before.yrp](qa13567-b_before.yrp)、[qa13567_before.yrp](qa13567_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

旗鼓堂堂脚本 script/c25067275.lua 第28–30行的 ecfilter（筛选『墓地的装备魔法』）只查 IsType(TYPE_EQUIP) 和场上有它的正确装备对象，没查这张装备魔法能不能在自己场上表侧存在（Card.CheckUniqueOnField）。第34行的发动检查（IsExistingTarget）和第40行的选对象（SelectTarget）都用这个过滤，所以已有表侧加拉廷（或加拉廷正在发动、在魔陷区表侧）时，墓地加拉廷仍是合法对象。内核的 Duel.SelectTarget 只按脚本给的过滤出候选；内核自己的唯一性检查只管这张卡本身的发动（src/core/effect.cpp 第253行）和事后重复时的规则破坏（src/core/operations.cpp 第1164行 field::self_destroy），不管别的卡选它当对象，所以要在脚本里查。同类卡圣骑士王 阿托利斯(21223277) 第32行的过滤就带 CheckUniqueOnField(tp)（同类官方题 13602 引擎一致）。修法：ecfilter 加参数 tp 并查 c:CheckUniqueOnField(tp,LOCATION_SZONE)（装备魔法会放进 tp 的魔陷区；检查范围与内核发动检查 effect.cpp 第253行一致），第34、40行把 tp 传进去。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c25067275.lua
+++ b/script/c25067275.lua
@@ -25,19 +25,20 @@
 function c25067275.tcfilter(tc,ec)
 	return tc:IsFaceup() and ec:CheckEquipTarget(tc)
 end
-function c25067275.ecfilter(c)
-	return c:IsType(TYPE_EQUIP) and Duel.IsExistingTarget(c25067275.tcfilter,0,LOCATION_MZONE,LOCATION_MZONE,1,nil,c)
+function c25067275.ecfilter(c,tp)
+	return c:IsType(TYPE_EQUIP) and c:CheckUniqueOnField(tp,LOCATION_SZONE)
+		and Duel.IsExistingTarget(c25067275.tcfilter,0,LOCATION_MZONE,LOCATION_MZONE,1,nil,c)
 end
 function c25067275.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 	if chkc then return false end
 	if chk==0 then
-		if not Duel.IsExistingTarget(c25067275.ecfilter,tp,LOCATION_GRAVE,0,1,nil) then return false end
+		if not Duel.IsExistingTarget(c25067275.ecfilter,tp,LOCATION_GRAVE,0,1,nil,tp) then return false end
 		if e:GetHandler():IsLocation(LOCATION_HAND) then
 			return Duel.GetLocationCount(tp,LOCATION_SZONE)>1
 		else return Duel.GetLocationCount(tp,LOCATION_SZONE)>0 end
 	end
 	Duel.Hint(HINT_SELECTMSG,tp,aux.Stringid(25067275,0))
-	local g=Duel.SelectTarget(tp,c25067275.ecfilter,tp,LOCATION_GRAVE,0,1,1,nil)
+	local g=Duel.SelectTarget(tp,c25067275.ecfilter,tp,LOCATION_GRAVE,0,1,1,nil,tp)
 	local ec=g:GetFirst()
 	e:SetLabelObject(ec)
 	Duel.Hint(HINT_SELECTMSG,tp,aux.Stringid(25067275,1))
```

## 修后

- 录像：[qa13567-b_after.yrp](qa13567-b_after.yrp)、[qa13567_after.yrp](qa13567_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
