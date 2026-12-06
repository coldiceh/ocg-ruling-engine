# Q&A 9547

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 超量超控(32999573)、星圣·昴星团(73964868) |
| 官方页面 | [Q&A 9547](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=9547&request_locale=ja) |
| 改动的文件 | c32999573.lua |

## 官方裁定

官方：超量超控在场地卡的发动上连锁时，只能正常取除素材；场地卡的发动处理完后，双方都可以用它代替取除素材。

## 现状（修前）

修前：我方用最后一张手卡发动超量超控并结算，对方手持青眼白龙发动昴星团时，原版不给对方替代选项，强制取除素材。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa9547_override_before.yrp](qa9547_override_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

内核处理取除素材时以场地卡控制者的身份判断替代能不能用（operations.cpp remove_overlay_card），真正执行替代时却以支付者的身份运行；脚本条件查的是场地主的手卡。补丁改成查支付者的手卡。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c32999573.lua
+++ b/c32999573.lua
@@ -20,7 +20,7 @@
 	return e:GetHandler():GetFlagEffect(32999573+ep)==0
 		and bit.band(r,REASON_COST)~=0 and re:IsActivated() and re:IsActiveType(TYPE_XYZ)
 		and re:GetHandler():GetOverlayCount()>=ev-1
-		and Duel.IsExistingMatchingCard(Card.IsAbleToRemove,tp,LOCATION_HAND,0,1,nil,tp,POS_FACEDOWN)
+		and Duel.IsExistingMatchingCard(Card.IsAbleToRemove,ep,LOCATION_HAND,0,1,nil,ep,POS_FACEDOWN)
 end
 function c32999573.rop(e,tp,eg,ep,ev,re,r,rp)
 	e:GetHandler():RegisterFlagEffect(32999573+ep,RESET_PHASE+PHASE_END,0,1)
```

## 修后

- 录像：[qa9547_override_after.yrp](qa9547_override_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
