# Q&A 17430

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 雾动机龙·霸王龙(63251695) |
| 官方页面 | [Q&A 17430](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=17430&request_locale=ja) |
| 改动的文件 | c63251695.lua |

## 官方裁定

官方：霸王龙怪兽效果①选“选对方的手卡·场上1张卡回到持有者卡组（从手卡选的场合是随机选）。那之后，这张卡的攻击力上升100”时，可以选对方怪兽区域的融合·同调·超量·连接怪兽；这种场合那只怪兽不是回主卡组，而是回到额外卡组；即使回的是额外卡组，“那之后，这张卡的攻击力上升100”的处理也照样适用。

## 现状（修前）

修前引擎：霸王龙（攻2400）攻击对方攻击表示的猫妖精并战斗破坏，伤害步骤结束时发动①，解放自己场上的雾动机龙·腕龙（腕龙作为灵摆怪兽表侧进额外卡组），选第2个效果（回卡组）。对方没有手卡，直接从场上选：候选里有融合体、大地之骑士 盖亚骑士、宝石骑士·珍珠、LAN喙嘴龙四只额外怪兽（可以选，和官方一致）；选中融合体（子场景17430）/宝石骑士·珍珠（17430-b，2个素材进墓地）/LAN喙嘴龙（17430-c，额外怪兽区域）后，它真的回到对方额外卡组（和官方一致），但霸王龙攻击力停在2400，没有上升100（官方应为2500）。对照：同一局面改送回对方场上的主卡组怪兽水之舞女，攻击力正常变成2500。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa17430-b_before.yrp](qa17430-b_before.yrp)、[qa17430-c_before.yrp](qa17430-c_before.yrp)、[qa17430_before.yrp](qa17430_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c63251695.lua 第105行（effop 第2个效果的分支）：第104行 Duel.SendtoDeck 之后，用 `sg:GetFirst():IsLocation(LOCATION_DECK)` 判断“确实回到了卡组”才执行 BreakEffect 和攻击力+100。融合·同调·超量·连接怪兽回卡组时，内核按规则把它放进额外卡组（LOCATION_EXTRA），这个判断就是假，于是加攻整段被跳过。内核和通用函数没问题（SendtoDeck 把额外怪兽正确送回额外卡组、候选范围也正确）。修法：判断改成 IsLocation(LOCATION_DECK+LOCATION_EXTRA)，这是上游同类脚本的常用写法（本地脚本库有55个脚本这样写，例如 c10186633.lua 第43行、c12079734.lua 第61行）。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c63251695.lua
+++ b/script/c63251695.lua
@@ -102,7 +102,7 @@
 			sg=g2:Select(tp,1,1,nil)
 		end
 		Duel.SendtoDeck(sg,nil,SEQ_DECKSHUFFLE,REASON_EFFECT)
-		if sg:GetFirst():IsLocation(LOCATION_DECK) and c:IsRelateToEffect(e) and c:IsFaceup() then
+		if sg:GetFirst():IsLocation(LOCATION_DECK+LOCATION_EXTRA) and c:IsRelateToEffect(e) and c:IsFaceup() then
 			Duel.BreakEffect()
 			local e1=Effect.CreateEffect(c)
 			e1:SetType(EFFECT_TYPE_SINGLE)
```

## 修后

- 录像：[qa17430-b_after.yrp](qa17430-b_after.yrp)、[qa17430-c_after.yrp](qa17430-c_after.yrp)、[qa17430_after.yrp](qa17430_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
