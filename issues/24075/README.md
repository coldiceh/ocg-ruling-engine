# Q&A 24075

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 法典之守护者 艾华斯(35877582)、蔷薇刻印(45247637)、漫画之手(33453260)、荷鲁斯之黑炎龙 LV4(75830094) |
| 官方页面 | [Q&A 24075](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=24075&request_locale=ja) |
| 改动的文件 | c35877582.lua、c45247637.lua、c33453260.lua、c35877582.lua、c45247637.lua、c33453260.lua |

## 官方裁定

官方 24075 的主问：对方场上适用着『●10以上：这个控制权不能变更』的「武装龙·雷电 LV10」，不能以它为对象发动「心变」。官方接着给了两份名单：一份是有『控制权不能变更』效果的怪兽（宿心的青眼龙、元素女武神、元素魔术师、元素战士、荷鲁斯之黑炎龙 LV4、奇袭的又佐、植物狮子、盲信的哥布林，以及以魔龙星-饕餮为素材同调召唤的同调怪兽、以抒情歌鸲-绿柱石金丝雀为素材超量召唤的风属性怪兽）；另一份是“以适用着控制权不能变更效果的怪兽为对象，下面这些效果也不能发动”，其中有「法典之守护者 艾华斯」的①、「蔷薇刻印」、「漫画之手」（同一份名单里还有强夺、堕落、精神操作等）。所以：对方表侧表示的荷鲁斯之黑炎龙 LV4（只要在自己场上表侧表示存在，控制权不会被变更）不能被这三张卡选为对象；对方场上可选的只有它时，这三张卡都不能发动。

原文关键句：「発動できません。」

## 现状（修前）

修前（原版 sim-latest；整合版 sim-fixed-v2 里这三个脚本和原版逐字相同，表现一样）：对方场上有锁定中的荷鲁斯之黑炎龙 LV4 时，三张卡选对象的提示里照样列出荷鲁斯（场景 s35877582_active 第1步、s45247637_active 第3步、s33453260_active 第2步）；对方场上只有荷鲁斯时，自己空闲菜单里三张卡的发动选项照样出现（24075-only-aiwass / -rose / -comic 第0步）。真的选了荷鲁斯：发动成立，处理时装备到荷鲁斯身上，但控制权不转移（内核在处理时拒绝改变它的控制权）。修前录像里依次以荷鲁斯为对象发动漫画之手、蔷薇刻印（除外墓地的植物狮子作代价）、艾华斯①，三张卡都装备在对方的荷鲁斯上，荷鲁斯变成 2600/2000，仍在对方场上。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa24075_before.yrp](qa24075_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

三张卡脚本的对象过滤只查表侧表示，没查这只怪兽能不能改变控制权：script/c35877582.lua（艾华斯）第 36、38、40 行用 chkc:IsFaceup() / Card.IsFaceup 选“这张卡以外的场上表侧怪兽”；script/c45247637.lua（蔷薇刻印）第 46–48 行 c45247637.filter 只有 c:IsFaceup()（第 50、51、53 行用它）；script/c33453260.lua（漫画之手）第 54–56 行 c33453260.filter 只有 c:IsFaceup()（第 58、59、61 行用它）。同一份官方名单里的强夺 script/c45986603.lua 第 38–40 行、堕落 script/c32919136.lua 第 46–47 行，对象过滤都带 c:IsControlerCanBeChanged()，所以它们修前就对。名单上的锁定在脚本里都是 EFFECT_CANNOT_CHANGE_CONTROL（荷鲁斯 LV4 是 c75830094.lua 第 15 行；名单其余 10 张也逐一查过）；内核只在处理时挡（src/core/operations.cpp 第 889 行 get_control、src/core/processor.cpp 第 4930 行），所以修前是“能发动、能装备、拿不到控制权”。修法：蔷薇刻印、漫画之手的 filter 加 c:IsAbleToChangeControler()（src/core/libcard.cpp 第 2921 行，只看 card.cpp 第 4013 行有没有 EFFECT_CANNOT_CHANGE_CONTROL）；艾华斯新增 eqfilter(c,tp)：c:IsFaceup() and (c:IsControler(tp) or c:IsAbleToChangeControler())，chkc、IsExistingTarget、SelectTarget 三处都改用它。艾华斯也能装备给自己的怪兽（不涉及控制权），所以自己的怪兽不受这条限制，写法和脚本库里同样“装备自己或对方怪兽”的 c22091647、c37542782、c3897065 一致。没照搬强夺的 IsControlerCanBeChanged()：它还要求自己主要怪兽区有空格（card.cpp 第 4018–4031 行），那是另一条规则，24075 没讲，本地官方库也没有这三张卡“怪兽区满了能不能发动”的问答；而且艾华斯处理时自己会离开怪兽区、空出一格，套用这个检查会把本来合法的发动挡掉。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c35877582.lua
+++ b/script/c35877582.lua
@@ -31,13 +31,16 @@
 	local ph=Duel.GetCurrentPhase()
 	return ph==PHASE_MAIN1 or ph==PHASE_MAIN2
 end
+function c35877582.eqfilter(c,tp)
+	return c:IsFaceup() and (c:IsControler(tp) or c:IsAbleToChangeControler())
+end
 function c35877582.eqtg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 	local c=e:GetHandler()
-	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsFaceup() and chkc~=c end
+	if chkc then return chkc:IsLocation(LOCATION_MZONE) and c35877582.eqfilter(chkc,tp) and chkc~=c end
 	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_SZONE)>0
-		and Duel.IsExistingTarget(Card.IsFaceup,tp,LOCATION_MZONE,LOCATION_MZONE,1,c) end
+		and Duel.IsExistingTarget(c35877582.eqfilter,tp,LOCATION_MZONE,LOCATION_MZONE,1,c,tp) end
 	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_EQUIP)
-	local g=Duel.SelectTarget(tp,Card.IsFaceup,tp,LOCATION_MZONE,LOCATION_MZONE,1,1,c)
+	local g=Duel.SelectTarget(tp,c35877582.eqfilter,tp,LOCATION_MZONE,LOCATION_MZONE,1,1,c,tp)
 	Duel.SetOperationInfo(0,CATEGORY_EQUIP,c,1,0,0)
 	Duel.SetOperationInfo(0,CATEGORY_CONTROL,g,0,0,0)
 end
--- a/script/c45247637.lua
+++ b/script/c45247637.lua
@@ -44,7 +44,7 @@
 	Duel.Remove(g,POS_FACEUP,REASON_COST)
 end
 function c45247637.filter(c)
-	return c:IsFaceup()
+	return c:IsFaceup() and c:IsAbleToChangeControler()
 end
 function c45247637.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and c45247637.filter(chkc) end
--- a/script/c33453260.lua
+++ b/script/c33453260.lua
@@ -52,7 +52,7 @@
 	return Duel.IsExistingMatchingCard(c33453260.cfilter,tp,LOCATION_ONFIELD,0,1,nil)
 end
 function c33453260.filter(c)
-	return c:IsFaceup()
+	return c:IsFaceup() and c:IsAbleToChangeControler()
 end
 function c33453260.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and c33453260.filter(chkc) end
--- a/script/c35877582.lua
+++ b/script/c35877582.lua
@@ -31,13 +31,16 @@
 	local ph=Duel.GetCurrentPhase()
 	return ph==PHASE_MAIN1 or ph==PHASE_MAIN2
 end
+function c35877582.eqfilter(c,tp)
+	return c:IsFaceup() and (c:IsControler(tp) or c:IsAbleToChangeControler())
+end
 function c35877582.eqtg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 	local c=e:GetHandler()
-	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsFaceup() and chkc~=c end
+	if chkc then return chkc:IsLocation(LOCATION_MZONE) and c35877582.eqfilter(chkc,tp) and chkc~=c end
 	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_SZONE)>0
-		and Duel.IsExistingTarget(Card.IsFaceup,tp,LOCATION_MZONE,LOCATION_MZONE,1,c) end
+		and Duel.IsExistingTarget(c35877582.eqfilter,tp,LOCATION_MZONE,LOCATION_MZONE,1,c,tp) end
 	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_EQUIP)
-	local g=Duel.SelectTarget(tp,Card.IsFaceup,tp,LOCATION_MZONE,LOCATION_MZONE,1,1,c)
+	local g=Duel.SelectTarget(tp,c35877582.eqfilter,tp,LOCATION_MZONE,LOCATION_MZONE,1,1,c,tp)
 	Duel.SetOperationInfo(0,CATEGORY_EQUIP,c,1,0,0)
 	Duel.SetOperationInfo(0,CATEGORY_CONTROL,g,0,0,0)
 end
--- a/script/c45247637.lua
+++ b/script/c45247637.lua
@@ -44,7 +44,7 @@
 	Duel.Remove(g,POS_FACEUP,REASON_COST)
 end
 function c45247637.filter(c)
-	return c:IsFaceup()
+	return c:IsFaceup() and c:IsAbleToChangeControler()
 end
 function c45247637.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and c45247637.filter(chkc) end
--- a/script/c33453260.lua
+++ b/script/c33453260.lua
@@ -52,7 +52,7 @@
 	return Duel.IsExistingMatchingCard(c33453260.cfilter,tp,LOCATION_ONFIELD,0,1,nil)
 end
 function c33453260.filter(c)
-	return c:IsFaceup()
+	return c:IsFaceup() and c:IsAbleToChangeControler()
 end
 function c33453260.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(1-tp) and c33453260.filter(chkc) end
```

## 修后

- 录像：[qa24075_after.yrp](qa24075_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
