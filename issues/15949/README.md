# Q&A 15949

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 虚无空间(5851097)、赫谟之爪(46232525) |
| 官方页面 | [Q&A 15949](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=15949&request_locale=ja) |
| 改动的文件 | c46232525.lua |

## 官方裁定

官方：虚无空间适用中不能发动赫谟之爪。如果赫谟之爪发动时对方连锁发动虚无空间，赫谟之爪处理时只进行“把赫谟之爪专用融合怪兽卡上记载的种族的1只怪兽从自己手卡·场上送去墓地（场上盖放的要翻开确认）”这一步，选中的卡照常送去墓地；“之后把那只融合怪兽从额外卡组特殊召唤”不适用。

## 现状（修前）

修前引擎（sim-latest）：P0 从手卡发动赫谟之爪，P1 连锁发动虚无空间。连锁处理时虚无空间先变成表侧适用，接着赫谟之爪处理时根本不出现选卡提示，手卡的战士族魔物狩人没有被送去墓地，火箭赫谟炮也没特殊召唤，效果什么都没做（只有赫谟之爪自己进墓地）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa15949_before.yrp](qa15949_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c46232525.lua 第33行：activate 处理时用 tgfilter（第20-22行）筛选要送去墓地的怪兽，tgfilter 要求额外卡组有满足 spfilter（第23-26行）的融合怪兽，而 spfilter 里有 c:IsCanBeSpecialSummoned(e,0,tp,true,false)（第24行）和 Duel.GetLocationCountFromEx(tp,tp,mc,c)>0（第25行）两项“能否特殊召唤”的检查。虚无空间（script/c5851097.lua 第12-15行，EFFECT_CANNOT_SPECIAL_SUMMON，SetTargetRange(1,1)）在连锁里先处理、表侧适用后，IsCanBeSpecialSummoned 返回 false，处理时没有任何可选的卡，SelectMatchingCard 返回空组（第33-35行 tc 为 nil），送墓和之后的特殊召唤都不进行。发动检查（第28行 target chk==0）用同一个过滤器是对的（官方：虚无空间适用中不能发动），错在处理时把“之后的特殊召唤能否进行”当成了“送墓”这一步的前提。修法：新增 matfilter/exfilter，处理时只要求额外卡组有记载同种族（material_race）的赫谟之爪专用融合怪兽，不再检查能否特殊召唤和格子；发动检查和送墓后选融合怪兽（第41行仍用 spfilter）不变，所以虚无空间下送墓照做，特殊召唤因选不到融合怪兽而不进行。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c46232525.lua
+++ b/script/c46232525.lua
@@ -24,13 +24,19 @@
 	return c:IsType(TYPE_FUSION) and c.material_race and c:IsCanBeSpecialSummoned(e,0,tp,true,false) and race==c.material_race
 		and Duel.GetLocationCountFromEx(tp,tp,mc,c)>0
 end
+function c46232525.matfilter(c,tp)
+	return c:IsType(TYPE_MONSTER) and Duel.IsExistingMatchingCard(c46232525.exfilter,tp,LOCATION_EXTRA,0,1,nil,c:GetRace())
+end
+function c46232525.exfilter(c,race)
+	return c:IsType(TYPE_FUSION) and c.material_race and race==c.material_race
+end
 function c46232525.target(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return Duel.IsExistingMatchingCard(c46232525.tgfilter,tp,LOCATION_HAND+LOCATION_MZONE,0,1,nil,e,tp) end
 	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_EXTRA)
 end
 function c46232525.activate(e,tp,eg,ep,ev,re,r,rp)
 	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_FMATERIAL)
-	local g=Duel.SelectMatchingCard(tp,c46232525.tgfilter,tp,LOCATION_HAND+LOCATION_MZONE,0,1,1,nil,e,tp)
+	local g=Duel.SelectMatchingCard(tp,c46232525.matfilter,tp,LOCATION_HAND+LOCATION_MZONE,0,1,1,nil,tp)
 	local tc=g:GetFirst()
 	if tc and not tc:IsImmuneToEffect(e) then
 		if tc:IsOnField() and tc:IsFacedown() then Duel.ConfirmCards(1-tp,tc) end
```

## 修后

- 录像：[qa15949_after.yrp](qa15949_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
