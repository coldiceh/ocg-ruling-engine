# Q&A 22705

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 速射扳机(67526112)、护木枪管龙(68987122)、麻醉弹丸龙(53266486) |
| 官方页面 | [Q&A 22705](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22705&request_locale=ja) |
| 改动的文件 | c67526112.lua |

## 官方裁定

自己场上只有「护木枪管龙」和「麻醉弹丸龙」。「护木枪管龙」不会被效果破坏，因此凑不齐一组可以被「速射扳机」破坏的融合素材，不能发动「速射扳机」。

## 现状（修前）

修前：这时速射扳机能发动。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa22705_before.yrp](qa22705_before.yrp)（配套的局面脚本是同名 .lua）
- [视频](before.mp4)



## 原因

速射扳机脚本 c67526112.lua 发动时检查素材只看『在场上』，没检查能不能被这张卡破坏。修法和上游未合并的 PR #1960 相同：发动检查里加上『可以被破坏』。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c67526112.lua
+++ b/c67526112.lua
@@ -11,25 +11,28 @@
 	e1:SetOperation(c67526112.activate)
 	c:RegisterEffect(e1)
 end
-function c67526112.filter1(c,e)
-	return c:IsOnField() and not c:IsImmuneToEffect(e) and c:IsDestructable(e)
+function c67526112.matfilter1(c,e)
+	return c:IsOnField() and c:IsDestructable(e)
 end
-function c67526112.filter2(c,e,tp,m,f,chkf)
+function c67526112.matfilter2(c,e)
+	return c:IsOnField() and c:IsDestructable(e) and not c:IsImmuneToEffect(e)
+end
+function c67526112.fusfilter(c,e,tp,m,f,chkf)
 	return c:IsType(TYPE_FUSION) and (not f or f(c))
 		and c:IsCanBeSpecialSummoned(e,SUMMON_TYPE_FUSION,tp,false,false) and c:CheckFusionMaterial(m,nil,chkf)
 end
 function c67526112.target(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then
 		local chkf=tp
-		local mg1=Duel.GetFusionMaterial(tp):Filter(Card.IsOnField,nil)
-		local res=Duel.IsExistingMatchingCard(c67526112.filter2,tp,LOCATION_EXTRA,0,1,nil,e,tp,mg1,nil,chkf)
+		local mg1=Duel.GetFusionMaterial(tp):Filter(c67526112.matfilter1,nil,e)
+		local res=Duel.IsExistingMatchingCard(c67526112.fusfilter,tp,LOCATION_EXTRA,0,1,nil,e,tp,mg1,nil,chkf)
 		if not res then
 			local ce=Duel.GetChainMaterial(tp)
 			if ce~=nil then
 				local fgroup=ce:GetTarget()
 				local mg2=fgroup(ce,e,tp)
 				local mf=ce:GetValue()
-				res=Duel.IsExistingMatchingCard(c67526112.filter2,tp,LOCATION_EXTRA,0,1,nil,e,tp,mg2,mf,chkf)
+				res=Duel.IsExistingMatchingCard(c67526112.fusfilter,tp,LOCATION_EXTRA,0,1,nil,e,tp,mg2,mf,chkf)
 			end
 		end
 		return res
@@ -40,8 +43,8 @@
 function c67526112.activate(e,tp,eg,ep,ev,re,r,rp)
 	local c=e:GetHandler()
 	local chkf=tp
-	local mg1=Duel.GetFusionMaterial(tp):Filter(c67526112.filter1,nil,e)
-	local sg1=Duel.GetMatchingGroup(c67526112.filter2,tp,LOCATION_EXTRA,0,nil,e,tp,mg1,nil,chkf)
+	local mg1=Duel.GetFusionMaterial(tp):Filter(c67526112.matfilter2,nil,e)
+	local sg1=Duel.GetMatchingGroup(c67526112.fusfilter,tp,LOCATION_EXTRA,0,nil,e,tp,mg1,nil,chkf)
 	local mg2=nil
 	local sg2=nil
 	local ce=Duel.GetChainMaterial(tp)
@@ -49,7 +52,7 @@
 		local fgroup=ce:GetTarget()
 		mg2=fgroup(ce,e,tp)
 		local mf=ce:GetValue()
-		sg2=Duel.GetMatchingGroup(c67526112.filter2,tp,LOCATION_EXTRA,0,nil,e,tp,mg2,mf,chkf)
+		sg2=Duel.GetMatchingGroup(c67526112.fusfilter,tp,LOCATION_EXTRA,0,nil,e,tp,mg2,mf,chkf)
 	end
 	if sg1:GetCount()>0 or (sg2~=nil and sg2:GetCount()>0) then
 		local sg=sg1:Clone()
```

## 修后

- 录像：[qa22705_after.yrp](qa22705_after.yrp)
- [视频](after.mp4)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。

## 客户端录屏

自己场上是「麻醉弹丸龙」和「护木枪管龙」。修前点手卡的「速射扳机」可以选「发动」或「盖放」，修后只剩「盖放」。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修前 Lua](qa22705_before.lua) · [修后实操 YRP](interactive-after.yrp) · [修后 Lua](qa22705_after.lua)

这组实操的修前版本为 `upstream-original`，修后版本为 `upstream-replay-20261205`。

[录像文件信息](video.json)
