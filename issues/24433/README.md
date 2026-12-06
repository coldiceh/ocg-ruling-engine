# Q&A 24433

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 篮板球(983995)、鹰身女郎-魅惑之舞-(17101624) |
| 官方页面 | [Q&A 24433](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=24433&request_locale=ja) |
| 改动的文件 | c101307008.lua |

## 官方裁定

官方对(C)的回答：对方以融合·同调·超量·连接怪兽为对象发动「鹰身女郎-魅惑之舞-」②（那只怪兽回到手卡·额外卡组，这张卡特殊召唤）时，不能连锁发动「篮板球」；以这以外的卡为对象发动时，可以连锁发动。对照同一题的(B)：「亚马逊救出剧」的文本只写“作为对象的怪兽回到手卡”，官方说不论以哪张卡为对象都能连锁（包括缩退回路适用中、以离场时会被除外或回卡组的怪兽为对象）。由此看，区别在于效果文本本身：魅惑之舞写的是“回到手卡·额外卡组”，以额外卡组怪兽为对象时就是“回到额外卡组”，不算“让场上的卡回到手卡的效果”（这条理由是对比(B)(C)两条回答得出的理解，官方没有明说）。

## 现状（修前）

修前（sim-pre 原引擎）：对方（P1）以自己场上表侧攻击表示的风属性融合怪兽「龙骑士 盖亚」（24433-h），或额外怪兽区域的地属性连接怪兽「连接蜘蛛」（24433-i）为对象发动魅惑之舞②，自己（P0）的连锁窗口里照样提供盖放的篮板球。修前录像里实际连锁发动了篮板球：魅惑之舞的效果被无效，篮板球的处理把作为对象的融合/连接怪兽送去墓地，魅惑之舞留在手卡、没有特殊召唤。不连锁的话，对象回到额外卡组、魅惑之舞特殊召唤。

这是 MyCard 先行卡（ygopro-super-pre 29.34）里的脚本，要改 MyCard 那边。

- 录像：[qa24433-h_before.yrp](qa24433-h_before.yrp)、[qa24433-i_before.yrp](qa24433-i_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

先行卡脚本 script/c101307008.lua 第 48 行（s.sptg）不论对象是什么，一律 Duel.SetOperationInfo(0,CATEGORY_TOHAND,g,1,0,0)。篮板球 script/c983995.lua 第 28–29 行的发动条件只看连锁中的效果有没有登记 CATEGORY_TOHAND 的操作信息、且其中有场上的卡，所以以额外卡组怪兽为对象时（内核 src/core/field.cpp 第 122/257 行会把“回到手卡”的额外卡组怪兽改送额外卡组）也被当成“让场上的卡回到手卡的效果”。修法：对象是额外卡组怪兽（Card:IsExtraDeckMonster()，和内核决定去向用的 is_extra_deck_monster 是同一个判断）时登记 CATEGORY_TOEXTRA，否则仍登记 CATEGORY_TOHAND。写法和同一脚本库里“回到手卡·额外卡组”的 c81196066（月光舞香姬）、c71645463（龙骑兵团-持枪神）一致，但没照搬它们的 IsAbleToExtra()：src/core/card.cpp 第 3846 行让非额外卡组的灵摆怪兽也算 IsAbleToExtra，会把实际回到手卡的灵摆怪兽错登记成回额外卡组。不改篮板球：同题(B)要求以融合怪兽为对象的「亚马逊救出剧」照样能被连锁（24433-f），在篮板球那边排除额外卡组怪兽会把它改错。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c101307008.lua
+++ b/script/c101307008.lua
@@ -45,7 +45,11 @@
 		and Duel.IsExistingTarget(s.spfilter,tp,LOCATION_MZONE,0,1,nil,tp) end
 	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_RTOHAND)
 	local g=Duel.SelectTarget(tp,s.spfilter,tp,LOCATION_MZONE,0,1,1,nil,tp)
-	Duel.SetOperationInfo(0,CATEGORY_TOHAND,g,1,0,0)
+	if g:GetFirst():IsExtraDeckMonster() then
+		Duel.SetOperationInfo(0,CATEGORY_TOEXTRA,g,1,0,0)
+	else
+		Duel.SetOperationInfo(0,CATEGORY_TOHAND,g,1,0,0)
+	end
 	Duel.SetOperationInfo(0,CATEGORY_SPECIAL_SUMMON,c,1,0,0)
 end
 function s.spop(e,tp,eg,ep,ev,re,r,rp)
```

## 修后

- 录像：[qa24433-h_after.yrp](qa24433-h_after.yrp)、[qa24433-i_after.yrp](qa24433-i_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

默认正式服引擎可使用[正式卡号的局面](formal-cases/)。以[融合怪兽](formal-cases/24433-h.json)或[连接怪兽](formal-cases/24433-i.json)为对象时不能连锁「篮板球」，换成[通常怪兽「鹰身女郎」](formal-cases/normal-target.json)时可以连锁。原录像和 [scenario/](scenario/) 使用当时的先行卡号。

游戏录像的打开方法见[播放说明](../../docs/录像怎么看.md)。
