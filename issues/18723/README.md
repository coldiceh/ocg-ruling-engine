# Q&A 18723

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 真龙皇 阿耆尼马兹德·消灭(96746083)、我身作盾(69279219)、破坏干扰(98956134)、星尘龙(44508094)、纠罪巧-嗜蝎 Archaη.TAIL(81237046)、真龙凰 玛丽亚姆内(94160895)、真龙皇 巴哈斯督·统领(82321037)、真龙皇 利托斯阿齐姆·灾祸(30539496)、究极传导恐兽(18940556)、异界流星衔尾龙(5852388)、炎王的孤岛(57554544)、莫忘骨头派对(80722024)、白银之城的拉比林斯(2347656) |
| 官方页面 | [Q&A 18723](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=18723&request_locale=ja) |
| 改动的文件 | c96746083.lua、c94160895.lua、c82321037.lua、c30539496.lua、c18940556.lua、c5852388.lua、c57554544.lua、c80722024.lua、c2347656.lua、c69279219.lua、c98956134.lua、c44508094.lua、c81237046.lua、field.h、libduel.cpp |

## 官方裁定

官方 18723：「真龙皇 阿耆尼马兹德·消灭」①要在处理时才从手卡或场上选出要破坏的怪兽，所以基本上不能对它的发动连锁「我身作盾」。处理时必然破坏场上怪兽时可以连锁。官答举的例子是对方手卡只剩发动①的阿耆尼马兹德，其余候选都在场上。连锁「破坏干扰」、「星尘龙」①、「纠罪巧-嗜蝎 Archaη.TAIL」的怪兽效果（官方写"1的怪兽效果"，引擎卡文里是怪兽效果②）也一样。官方最后列出同属"处理时从手卡·场上选要破坏的卡"的12个效果：白银之城的拉比林斯③、真龙凰 玛丽亚姆内①、真龙凰骑 玛丽亚姆内·悖论①、真龙皇 巴哈斯督·统领①、真龙皇 利托斯阿齐姆·灾祸①、装弹枪管暴动龙②、究极传导恐兽①、异界流星衔尾龙②、珠玉兽-运算主龙、炎王的孤岛①、龙神阵·略图③、莫忘骨头派对①。手卡只剩阿耆尼马兹德，或五个主要怪兽区都被占用、必须破坏场上怪兽以腾出位置时，这四张卡的相应效果可以连锁。有空位且可以只破坏手卡中的两只怪兽时，不能连锁。

## 现状（修前）

修前（原版 sim-latest；整合版的底子 sim-fixed-v2 也一样）：场景 response_<卡号>_field 里，P0 手卡只有阿耆尼马兹德V，场上是灰流丽、炎王兽 大鹏不死鸟（两只炎属性）。①发动后 P1 连锁1的窗口只有禁忌的圣杯，没有我身作盾、破坏干扰、星尘龙、Archaη.TAIL；放弃后①处理时只能破坏场上那两只，阿耆尼马兹德特殊召唤。按真实回合搭的 18723-real（第2回合 P1 从手卡盖放我身作盾、破坏干扰、圣杯，第3回合 P0 发动①）也一样只给圣杯。同一局面换成黑洞（必然破坏场上）时这4张都能连锁，说明不是局面问题。基本那一支（手卡另有两只炎属性）原版也不给，结果是对的，但原因是对阿耆尼马兹德①一律不给，不是按"能不能只破坏手卡"来区分。官方名单里另外8个效果（玛丽亚姆内①、巴哈斯督①、利托斯阿齐姆①、究极传导恐兽①、异界流星衔尾龙②、炎王的孤岛①、莫忘骨头派对①、拉比林斯③）也一样：手卡（拉比林斯是对方手卡）没有候选、处理时一定破坏场上的卡时，星尘龙仍不被提供（例如究极传导恐兽只有场上候选时，我身作盾、星尘龙也都不给）。修前录像：第3回合阿耆尼马兹德①发动，P1 盖着的我身作盾没有发动的机会，①照常破坏场上两只并特殊召唤。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa18723_before.yrp](qa18723_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

阿耆尼马兹德的脚本 script/c96746083.lua 第47行（①的 sptg）是 `Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,2,tp,LOCATION_MZONE)`：登记"要破坏的卡"时，卡片组传的是 nil。内核 src/core/libduel.cpp 第3585–3605行 duel_get_operation_info 在没有卡片组时返回 nil。4张应对卡的发动条件都是 `ex and tg~=nil and tc+tg:FilterCount(在场上…)-tg:GetCount()>0`（我身作盾 c69279219.lua 第22行、破坏干扰 c98956134.lua 第17行、星尘龙 c44508094.lua 第36行、Archaη.TAIL c81237046.lua 第164行）。后半句的意思是"要破坏的张数 > 候选里不在场上的张数"，也就是一定会破坏场上的卡，正好对应官方的区分；但 tg 是 nil 时前半句就不成立，所以对阿耆尼马兹德①一律不能发动，和对方手卡里有什么无关。脚本库的现有写法（官方名单里的珠玉兽-运算主龙 c98022050.lua 第29行、龙神阵·略图 c13035077.lua 第55行、玛丽亚姆内·悖论 c58205203.lua 第48行、装弹枪管暴动龙 c7987191.lua 第69行）是把处理时的候选卡登记进去；场景证实运算主龙在只有场上候选时能被连锁、手卡也有候选时不能。修法：sptg 第36–43行已经算好了候选组 g（自己的手卡和场上表侧怪兽；格子不够、ft<0 时只有场上；有真龙皇 法·王·兽时还含对方场上表侧怪兽），第47行改为直接登记它：`Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,2,0,0)`。这样应对卡的判断就变成"手卡里的候选不到2只 → 一定破坏场上 → 可以连锁"；自己有可用的主要怪兽区，并且可以只破坏手卡中的两只怪兽（含炎属性）时，不能连锁。四只真龙皇、真龙凰在需要腾出主要怪兽区时还会登记至少要破坏一只场上怪兽。官方名单里另外8个脚本是同一个原因（登记 nil）：c94160895.lua 第49行、c82321037.lua 第41行、c30539496.lua 第43行（真龙同一模板，破坏2只）；c18940556.lua 第77行、c5852388.lua 第53行、c57554544.lua 第53行、c80722024.lua 第38行（从自己手卡·场上破坏1只）；c2347656.lua 第83行（破坏对方手卡·场上1张）。都按同样办法改成登记各自处理时的候选组，过滤条件和各自 operation 里选卡用的完全相同。一共只改这9个单卡脚本，没有改内核和通用函数。

## 怎么修

[候选卡的补丁](fix.diff)登记可以被破坏的卡。[场上怪兽数量的补丁](current.diff)使应对卡也能识别因怪兽区已满而必然发生的破坏。

```diff
--- a/script/c96746083.lua
+++ b/script/c96746083.lua
@@ -44,7 +44,7 @@
 	if chk==0 then return ft>-2 and c:IsCanBeSpecialSummoned(e,0,tp,false,false)
 		and g:GetCount()>=2 and g:IsExists(Card.IsAttribute,1,nil,ATTRIBUTE_FIRE)
 		and (ft~=0 or g:IsExists(c96746083.mzfilter,1,nil,tp)) end
-	Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,2,tp,LOCATION_MZONE)
+	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,2,0,0)
 	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,c,1,0,0)
 end
 function c96746083.rmfilter(c)
--- a/script/c94160895.lua
+++ b/script/c94160895.lua
@@ -46,7 +46,7 @@
 	if chk==0 then return ft>-2 and c:IsCanBeSpecialSummoned(e,0,tp,false,false)
 		and g:GetCount()>=2 and g:IsExists(Card.IsAttribute,1,nil,ATTRIBUTE_WIND)
 		and (ft~=0 or g:IsExists(c94160895.mzfilter,1,nil,tp)) end
-	Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,2,tp,LOCATION_MZONE)
+	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,2,0,0)
 	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,c,1,0,0)
 end
 function c94160895.spop(e,tp,eg,ep,ev,re,r,rp)
--- a/script/c82321037.lua
+++ b/script/c82321037.lua
@@ -38,7 +38,7 @@
 	if chk==0 then return c:IsCanBeSpecialSummoned(e,0,tp,false,false)
 		and g:GetCount()>=2 and g:IsExists(Card.IsAttribute,1,nil,ATTRIBUTE_WATER)
 		and (ft>0 or g:IsExists(c82321037.locfilter,-ft+1,nil,tp)) end
-	Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,2,tp,loc)
+	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,2,0,0)
 	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,c,1,0,0)
 end
 function c82321037.rmfilter(c)
--- a/script/c30539496.lua
+++ b/script/c30539496.lua
@@ -40,7 +40,7 @@
 	if chk==0 then return c:IsCanBeSpecialSummoned(e,0,tp,false,false)
 		and g:GetCount()>=2 and g:IsExists(Card.IsAttribute,1,nil,ATTRIBUTE_EARTH)
 		and (ft>0 or g:IsExists(c30539496.locfilter,-ft+1,nil,tp)) end
-	Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,2,tp,loc)
+	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,2,0,0)
 	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,c,1,0,0)
 end
 function c30539496.spop(e,tp,eg,ep,ev,re,r,rp)
--- a/script/c18940556.lua
+++ b/script/c18940556.lua
@@ -74,7 +74,8 @@
 	if chk==0 then return Duel.IsExistingMatchingCard(Card.IsType,tp,LOCATION_HAND+LOCATION_MZONE,0,1,nil,TYPE_MONSTER)
 		and Duel.IsExistingMatchingCard(c18940556.posfilter,tp,0,LOCATION_MZONE,1,nil) end
 	local g=Duel.GetMatchingGroup(c18940556.posfilter,tp,0,LOCATION_MZONE,nil)
-	Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,tp,LOCATION_HAND+LOCATION_MZONE)
+	local dg=Duel.GetMatchingGroup(Card.IsType,tp,LOCATION_HAND+LOCATION_MZONE,0,nil,TYPE_MONSTER)
+	Duel.SetOperationInfo(0,CATEGORY_DESTROY,dg,1,0,0)
 	Duel.SetOperationInfo(0,CATEGORY_POSITION,g,g:GetCount(),0,0)
 end
 function c18940556.desop(e,tp,eg,ep,ev,re,r,rp)
--- a/script/c5852388.lua
+++ b/script/c5852388.lua
@@ -50,7 +50,8 @@
 end
 function c5852388.dsptg(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return Duel.IsExistingMatchingCard(c5852388.desfilter,tp,LOCATION_HAND+LOCATION_MZONE,0,1,nil,e,tp) end
-	Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,tp,LOCATION_HAND+LOCATION_MZONE)
+	local g=Duel.GetMatchingGroup(c5852388.desfilter,tp,LOCATION_HAND+LOCATION_MZONE,0,nil,e,tp)
+	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,0,0)
 	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,nil,1,tp,LOCATION_HAND+LOCATION_DECK)
 end
 function c5852388.dspop(e,tp,eg,ep,ev,re,r,rp)
--- a/script/c57554544.lua
+++ b/script/c57554544.lua
@@ -50,7 +50,8 @@
 	if chk==0 then return Duel.IsExistingMatchingCard(c57554544.filter1,tp,LOCATION_HAND+LOCATION_MZONE,0,1,nil)
 		and Duel.IsExistingMatchingCard(c57554544.filter2,tp,LOCATION_DECK,0,1,nil) end
 	Duel.Hint(HINT_OPSELECTED,1-tp,e:GetDescription())
-	Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,tp,LOCATION_HAND+LOCATION_MZONE)
+	local g=Duel.GetMatchingGroup(c57554544.filter1,tp,LOCATION_HAND+LOCATION_MZONE,0,nil)
+	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,0,0)
 	Duel.SetOperationInfo(0,CATEGORY_TOHAND,nil,1,tp,LOCATION_DECK)
 end
 function c57554544.operation(e,tp,eg,ep,ev,re,r,rp)
--- a/script/c80722024.lua
+++ b/script/c80722024.lua
@@ -35,7 +35,8 @@
 end
 function s.target(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return Duel.IsExistingMatchingCard(s.dfilter,tp,LOCATION_HAND+LOCATION_MZONE,0,1,nil,e,tp) end
-	Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,tp,LOCATION_HAND+LOCATION_MZONE)
+	local g=Duel.GetMatchingGroup(s.dfilter,tp,LOCATION_HAND+LOCATION_MZONE,0,nil,e,tp)
+	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,0,0)
 end
 function s.activate(e,tp,eg,ep,ev,re,r,rp)
 	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
--- a/script/c2347656.lua
+++ b/script/c2347656.lua
@@ -80,7 +80,8 @@
 end
 function c2347656.destg(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return Duel.GetFieldGroupCount(tp,0,LOCATION_ONFIELD+LOCATION_HAND)>0 end
-	Duel.SetOperationInfo(0,CATEGORY_DESTROY,nil,1,1-tp,LOCATION_ONFIELD+LOCATION_HAND)
+	local g=Duel.GetFieldGroup(tp,0,LOCATION_ONFIELD+LOCATION_HAND)
+	Duel.SetOperationInfo(0,CATEGORY_DESTROY,g,1,0,0)
 end
 function c2347656.desop(e,tp,eg,ep,ev,re,r,rp)
 	local hg=Duel.GetFieldGroup(tp,0,LOCATION_HAND)
```

## 修后

这段录像演示发动方手中只剩真龙皇时，对方如何用「我身作盾」连锁。发动方另有两只炎属性手卡、但五个主要怪兽区已满的情况，见下方[满场和留有空位的对照](#自己复现)。

- 录像：[qa18723_after.yrp](qa18723_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

五个主要怪兽区都被占用时，即使手里另有两只炎属性怪兽，处理「真龙皇 阿耆尼马兹德·消灭」①也必须破坏自己怪兽区的至少一只怪兽以腾出位置。「我身作盾」「破坏干扰」「星尘龙」和「纠罪巧－嗜蝎」的相应效果可以连锁。[官方问答 18723](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?fid=18723&ope=5&request_locale=ja) · [满场时的官方问答 18805](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?fid=18805&ope=5&request_locale=ja)

- [查看我身作盾和破坏干扰的连锁窗口](scenario/full-field-my-body-real.json)，或[支付 1500 基本分发动我身作盾，无效真龙皇的发动并破坏它](scenario/full-field-my-body-resolution.json)。
- [满场时星尘龙可以连锁](scenario/full-2-in-hand.json)，[留有空位且可以只破坏两只手卡时，星尘龙没有连锁选项](scenario/open-2-in-hand.json)。[纠罪巧的满场局面](scenario/full-field-81237046.json)。

[当前引擎登记必然破坏场上怪兽的补丁](current.diff)

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
