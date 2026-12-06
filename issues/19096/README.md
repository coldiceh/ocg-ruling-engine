# Q&A 19096

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 变形黏土要塞(43959432)、天下人 紫炎(41589166) |
| 官方页面 | [Q&A 19096](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=19096&request_locale=ja) |
| 改动的文件 | c43959432.lua |

## 官方裁定

以『不受陷阱卡效果影响』的天下人 紫炎为对象发动变形黏土要塞：要塞仍作为怪兽卡特殊召唤，但『那之后，作为对象的表侧表示怪兽当作装备卡使用给这张卡装备。这张卡也当作陷阱卡使用』这部分处理不适用，紫炎留在怪兽区域（这种情况也不算在特殊召唤那一步就处理完毕）。也就是说，特召出来的要塞只是怪兽卡，不当作陷阱卡。

## 现状（修前）

修前：要塞特召后 type=0x20125（怪兽+效果+陷阱怪兽+陷阱+永续），带陷阱位 0x4，照样当作陷阱卡；装备因紫炎不受陷阱效果影响而失败、紫炎留在怪兽区，这部分和官方一致。修前录像里要塞处理完后发动旋风（以场上1张魔法·陷阱卡为对象），旋风把怪兽区的要塞当作陷阱卡选为对象并破坏了它；修后要塞 type=0x21，旋风没有合法对象，根本不能发动。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa19096-b_before.yrp](qa19096-b_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

卡片脚本 script/c43959432.lua 的 activate（原文件第 49 行）在特召前无条件执行 c:AddMonsterAttribute(TYPE_EFFECT+TYPE_TRAP)。内核 src/core/operations.cpp 第 4790-4801 行按 EFFECT_PRE_MONSTER 的值有没有 TYPE_TRAP 决定特召后的类型：有就加上 TYPE_TRAPMONSTER 和卡片原本的陷阱类型（也当作陷阱卡的陷阱怪兽），没有就只是 TYPE_MONSTER|值。脚本不管后面『那之后装备』适不适用都给了 TYPE_TRAP，所以装备不适用时要塞仍当作陷阱卡。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c43959432.lua
+++ b/script/c43959432.lua
@@ -46,9 +46,14 @@
 function c43959432.activate(e,tp,eg,ep,ev,re,r,rp)
 	local c=e:GetHandler()
 	if not Duel.IsPlayerCanSpecialSummonMonster(tp,43959432,0,TYPES_EFFECT_TRAP_MONSTER,1000,1000,4,RACE_ROCK,ATTRIBUTE_EARTH) then return end
-	c:AddMonsterAttribute(TYPE_EFFECT+TYPE_TRAP)
-	if Duel.SpecialSummon(c,SUMMON_VALUE_SELF,tp,tp,true,false,POS_FACEUP)==0 then return end
 	local tc=Duel.GetFirstTarget()
+	--"then equip ... This card is also still a Trap" is not applied if the target cannot be equipped (e.g. it is unaffected)
+	if tc:IsRelateToEffect(e) and tc:IsFaceup() and not tc:IsImmuneToEffect(e) then
+		c:AddMonsterAttribute(TYPE_EFFECT+TYPE_TRAP)
+	else
+		c:AddMonsterAttribute(TYPE_EFFECT)
+	end
+	if Duel.SpecialSummon(c,SUMMON_VALUE_SELF,tp,tp,true,false,POS_FACEUP)==0 then return end
 	if tc:IsRelateToEffect(e) and tc:IsFaceup() then
 		Duel.BreakEffect()
 		if not Duel.Equip(tp,tc,c,false) then return end
```

## 修后

- 录像：[qa19096-b_after.yrp](qa19096-b_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
