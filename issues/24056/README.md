# Q&A 24056

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 超融合(48130397)、皇帝斗技场(35059553)、共命之翼 迦楼罗(11765832)、蛇眼梣树灵(9674034)、蛇眼橡树灵(45663742) |
| 官方页面 | [Q&A 24056](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=24056&request_locale=ja) |
| 改动的文件 | c48130397.lua |

## 官方裁定

官方 24056：对方的「皇帝斗技场」在场时，用「超融合」融合后自己场上的怪兽会比对方多的话，不能发动。例如对方一只「蛇眼梣树灵」、自己一只「蛇眼橡树灵」，或者对方一梣一橡、自己没有怪兽时，都不能发动超融合。

## 现状（修前）

修前：这两种情况下超融合都能发动。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa24056_before.yrp](qa24056_before.yrp)（配套的局面脚本是同名 .lua）
- [视频](before.mp4)



## 原因

超融合脚本 c48130397.lua 发动时的检查没有考虑皇帝斗技场的限制。修法和上游未合并的 PR #2555 相同：对方有怪兽时，要求融合后自己场上的怪兽数比对方少，才能选这组素材。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c48130397.lua
+++ b/c48130397.lua
@@ -28,12 +28,23 @@
 	if chk==0 then return Duel.IsExistingMatchingCard(Card.IsDiscardable,tp,LOCATION_HAND,0,1,e:GetHandler()) end
 	Duel.DiscardHand(tp,Card.IsDiscardable,1,1,REASON_COST+REASON_DISCARD)
 end
+function c48130397.fcheck(tp,sg,fc)
+	if Duel.IsPlayerAffectedByEffect(tp,EFFECT_KAISER_COLOSSEUM) then
+		local self_field_monsters=Duel.GetFieldGroup(tp,LOCATION_MZONE,0)
+		local opp_field_monsters=Duel.GetFieldGroup(tp,0,LOCATION_MZONE)
+		if #opp_field_monsters>0 then
+			return #(self_field_monsters-sg) < #(opp_field_monsters-sg)
+		end
+	end
+	return true
+end
 function c48130397.target(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then
 		local chkf=tp
 		local mg1=Duel.GetFusionMaterial(tp):Filter(Card.IsOnField,nil)
 		local mg2=Duel.GetMatchingGroup(c48130397.filter0,tp,0,LOCATION_MZONE,nil)
 		mg1:Merge(mg2)
+		aux.FCheckAdditional=c48130397.fcheck
 		local res=Duel.IsExistingMatchingCard(c48130397.filter2,tp,LOCATION_EXTRA,0,1,nil,e,tp,mg1,nil,chkf)
 		if not res then
 			local ce=Duel.GetChainMaterial(tp)
@@ -44,6 +55,7 @@
 				res=Duel.IsExistingMatchingCard(c48130397.filter2,tp,LOCATION_EXTRA,0,1,nil,e,tp,mg3,mf,chkf)
 			end
 		end
+		aux.FCheckAdditional=nil
 		return res
 	end
 	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_EXTRA)
```

## 修后

- 录像：[qa24056_after.yrp](qa24056_after.yrp)
- [视频](after.mp4)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。

## 客户端录屏

对方有「皇帝斗技场」和「蛇眼梣树灵」，自己有「蛇眼橡树灵」。修前点手卡的「超融合」可以选「发动」或「盖放」，修后只剩「盖放」。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修前 Lua](qa24056_before.lua) · [修后实操 YRP](interactive-after.yrp) · [修后 Lua](qa24056_after.lua)

这组实操的修前版本为 `upstream-original`，修后版本为 `upstream-replay-20261205`。

[录像文件信息](video.json)
