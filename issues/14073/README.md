# Q&A 14073

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 魔族召唤师(94944637)、超二重召唤(95750695) |
| 官方页面 | [Q&A 14073](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=14073&request_locale=ja) |
| 改动的文件 | c94944637.lua |

## 官方裁定

官方：魔族召唤师的效果处理前，超二重召唤被旋风破坏、召唤师变回通常怪兽时，效果仍会特殊召唤，但之后召唤师离场时，特殊召唤的怪兽不被破坏（不能再继续取对象）。

## 现状（修前）

修前：旋风连锁破坏超二重召唤，召唤师处理时已是通常怪兽，仍特召栗子球并登记对象关系；之后强制脱出装置弹回召唤师，栗子球被连带破坏。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa14073_before.yrp](qa14073_before.yrp)（配套的局面脚本是同名 .lua）
- [视频](before.mp4) · [动图](before.gif)



## 原因

脚本在登记对象关系前没检查召唤师是否仍处于再度召唤状态。补丁加 c:IsDualState()。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c94944637.lua
+++ b/c94944637.lua
@@ -35,7 +35,7 @@
 	local tc=g:GetFirst()
 	if tc then
 		if Duel.SpecialSummon(tc,0,tp,tp,false,false,POS_FACEUP)==0 then return end
-		if c:IsFaceup() and c:IsRelateToEffect(e) then c:SetCardTarget(tc) end
+		if c:IsFaceup() and c:IsDualState() and c:IsRelateToEffect(e) then c:SetCardTarget(tc) end
 	end
 end
 function c94944637.desfilter(c,rc)
```

## 修后

- 录像：[qa14073_after.yrp](qa14073_after.yrp)
- [视频](after.mp4) · [动图](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。

## 客户端录屏

看被魔族召唤师复活的栗子球。修前召唤师回手时栗子球也进墓地，修后栗子球仍在怪兽区域。完整视频可分别看修前 13–16 秒和修后 14–16 秒。

| [修前视频](before.mp4) | [修后视频](after.mp4) |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)
