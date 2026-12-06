# Q&A 23955

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 员工餐的食谱(40551410)、新式魔厨衍生物(40551411) |
| 官方页面 | [Q&A 23955](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=23955&request_locale=ja) |
| 改动的文件 | c40551410.lua |

## 官方裁定

「员工餐的食谱」①效果处理时，作为对象的怪兽已经不在怪兽区以表侧表示存在的场合，仍然进行把「新式魔厨衍生物」特殊召唤的处理；但因为对象怪兽不以表侧表示存在于怪兽区、无法参照它的等级，『这衍生物的等级变成和作为对象的怪兽相同』的处理不进行，衍生物保持1星。

## 现状（修前）

子场景 23955-b：自己场上有仪式召唤的「混沌战士」(8星)，发动「员工餐的食谱」①以它为对象，对方连锁「月之书」把它变成里侧守备。结算时衍生物照常特召，但引擎仍读取了里侧「混沌战士」的等级，把衍生物等级变成8星（官方应为1星）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa23955-b_before.yrp](qa23955-b_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c40551410.lua 第50行 s.tkop 只判断 tc:IsRelateToEffect(e) 就读取 tc:GetLevel() 给衍生物改等级，没有检查对象是否表侧表示。内核里怪兽被改成里侧不会解除它与效果的关联：src/core/card.cpp 第2106–2108行只在离场类重置（RESET_TODECK/TOHAND/TOGRAVE/REMOVE/TEMP_REMOVE/OVERLAY/MSCHANGE）时 clear_relate_effect()，改变表示形式（src/core/operations.cpp 第4981行 reset(RESET_TURN_SET, RESET_EVENT)）不清除，所以里侧对象的 IsRelateToEffect 仍为真。ygopro 的惯例是由脚本自己加 IsFaceup()（脚本库里 "tc:IsRelateToEffect(e) and tc:IsFaceup() then" 有628处），本卡漏了。修法：第50行改为 if tc:IsRelateToEffect(e) and tc:IsFaceup() then。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c40551410.lua
+++ b/script/c40551410.lua
@@ -47,7 +47,7 @@
 	local token=Duel.CreateToken(tp,40551411)
 	if Duel.SpecialSummonStep(token,0,tp,tp,false,false,POS_FACEUP) then
 		local tc=Duel.GetFirstTarget()
-		if tc:IsRelateToEffect(e) then
+		if tc:IsRelateToEffect(e) and tc:IsFaceup() then
 			local lv=tc:GetLevel()
 			local e1=Effect.CreateEffect(e:GetHandler())
 			e1:SetType(EFFECT_TYPE_SINGLE)
```

## 修后

- 录像：[qa23955-b_after.yrp](qa23955-b_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
