# Q&A 24095

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 神数的圣选士(98076754)、永远的至爱(87532344) |
| 官方页面 | [Q&A 24095](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=24095&request_locale=ja) |
| 改动的文件 | c98076754.lua |

## 官方裁定

官方：盖放的永远的至爱翻开时不能同时使用融合的效果，要先完成卡的发动；官方列为同样处理的卡包括神数的圣选士（●10种类）。

## 现状（修前）

修前：主卡永远的至爱是对的；神数的圣选士翻开时，原版在同一连锁环节就允许把它作为代价送墓，并把对方手卡、场上、墓地各 1 张洗回卡组。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa24095_zefra_before.yrp](qa24095_zefra_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

引擎翻开永续陷阱时会问"是否同时发动这张卡的效果"（processor.cpp 约 4132 行），圣选士●10 的代价检查没有要求"这张卡的效果已经生效"。补丁加上这一条，写法和宝玉的集结等卡一致。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c98076754.lua
+++ b/c98076754.lua
@@ -65,7 +65,7 @@
 	return Duel.GetMatchingGroup(c98076754.cfilter,tp,LOCATION_EXTRA,0,nil):GetClassCount(Card.GetCode)==10
 end
 function c98076754.tdcost(e,tp,eg,ep,ev,re,r,rp,chk)
-	if chk==0 then return e:GetHandler():IsAbleToGraveAsCost() end
+	if chk==0 then return e:GetHandler():IsStatus(STATUS_EFFECT_ENABLED) and e:GetHandler():IsAbleToGraveAsCost() end
 	Duel.SendtoGrave(e:GetHandler(),REASON_COST)
 end
 function c98076754.tdtg(e,tp,eg,ep,ev,re,r,rp,chk)
```

## 修后

- 录像：[qa24095_zefra_after.yrp](qa24095_zefra_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
