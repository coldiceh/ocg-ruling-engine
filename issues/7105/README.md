# Q&A 7105

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 陷阱捕获(2122975)、阿匹卜之化神(28649820) |
| 官方页面 | [Q&A 7105](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=7105&request_locale=ja) |
| 改动的文件 | c2122975.lua |

## 官方裁定

官方：用陷阱捕获连锁阿匹卜之化神的发动，化神作为怪兽特殊召唤，之后从场上被送去墓地时，陷阱捕获的效果照常适用，化神回到手卡。

## 现状（修前）

发动「阿匹卜之化神」后连锁「陷阱捕获」。化神成为怪兽，再被「黑洞」破坏送墓时，原版没有让它回到手卡。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa7105_before.yrp](qa7105_before.yrp)（配套的局面脚本是同名 .lua）
- [视频](before.mp4) · [动图](before.gif)



## 原因

陷阱捕获登记的回手效果带 RESET_TOFIELD（重置条件 0x17a0000）。内核在卡从魔陷区进怪兽区时施加 RESET_TOFIELD（operations.cpp 约 4683 行，对陷阱怪兽只豁免 RESET_MSCHANGE），回手效果被清掉。补丁去掉 RESET_TOFIELD，并在第一次送墓时执行 e:Reset()，免得之后再送墓时重复触发。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c2122975.lua	2026-11-26 13:44:57.911877636 -0500
+++ b/c2122975.lua	2026-11-26 13:44:57.914039799 -0500
@@ -22,12 +22,16 @@
 		e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
 		e1:SetCode(EVENT_TO_GRAVE)
 		e1:SetOperation(c2122975.thop)
-		e1:SetReset(RESET_EVENT+0x17a0000)
+		e1:SetReset(RESET_EVENT+RESET_TURN_SET+RESET_REMOVE+RESET_TEMP_REMOVE+RESET_TOHAND+RESET_TODECK+RESET_OVERLAY)
 		re:GetHandler():RegisterEffect(e1)
 	end
 end
 function c2122975.thop(e,tp,eg,ep,ev,re,r,rp)
-	if not e:GetHandler():IsHasEffect(EFFECT_NECRO_VALLEY) then
-		Duel.SendtoHand(e:GetHandler(),tp,REASON_EFFECT)
+	e:Reset()
+	local c=e:GetHandler()
+	--a Trap Monster that was not treated as a Trap Card while on the field is not returned (Q&A 6182)
+	if c:IsPreviousLocation(LOCATION_ONFIELD) and (c:GetPreviousTypeOnField()&TYPE_TRAP)~=0
+		and not c:IsHasEffect(EFFECT_NECRO_VALLEY) then
+		Duel.SendtoHand(c,tp,REASON_EFFECT)
 	end
 end
```

## 修后

- 录像：[qa7105_after.yrp](qa7105_after.yrp)
- [视频](after.mp4) · [动图](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。

## 客户端录屏

「黑洞」清场后，修前的化神留在墓地，修后的化神回到手卡。可在画面底部对比这张紫色陷阱卡。完整视频可分别看修前 9–12 秒和修后 9–12 秒。

| [修前视频](before.mp4) | [修后视频](after.mp4) |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)
