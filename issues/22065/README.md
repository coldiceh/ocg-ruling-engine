# Q&A 22065

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 毒之魔妖-束胫(5325155)、翼之魔妖-波旬(41729254)、激流葬(53582587) |
| 官方页面 | [Q&A 22065](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22065&request_locale=ja) |
| 改动的文件 | c5325155.lua |

## 官方裁定

官方：自己场上表侧表示的「翼之魔妖-波旬」和「毒之魔妖-束胫」被对方发动的「激流葬」同时破坏送去墓地时，束胫是和其他「魔妖」怪兽同时被破坏的，不属于②“这张卡在墓地存在，束胫以外的自己的「魔妖」怪兽被战斗或者对方的效果破坏的场合”（束胫必须在那只魔妖被破坏之前就已经在墓地），所以墓地的束胫不能发动②把自己特殊召唤。

## 现状（修前）

修前引擎（sim-latest）：激流葬结算、三只怪兽同时被破坏后，在诱发时点把墓地束胫的②列为 P0 可以发动的效果（三眼怪的必发效果自动成为连锁1后，束胫②可以作为连锁2发动）；对照场景（场上没有三眼怪）里引擎直接询问是否发动束胫的效果，同样允许。修前录像里 P0 真的发动了束胫②（连锁2），结算时选了怪兽区第2格、表侧守备，束胫从墓地特殊召唤上场。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa22065_before.yrp](qa22065_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c5325155.lua 第27–29行 c5325155.spcon 只写了 eg:IsExists(c5325155.cfilter,1,nil,tp,rp)，即“这批被破坏的卡里有束胫以外的自己的魔妖被战斗/对方效果破坏”，没有排除“束胫自己也在同一批被破坏的卡里”。这个效果是 SetRange(LOCATION_GRAVE)、EFFECT_FLAG_DELAY 的 EVENT_DESTROYED 场地诱发（第9–11行），同时被破坏时内核发出 EVENT_DESTROYED 的那一刻束胫已经在墓地，于是被当成满足条件。修法是按脚本库对“这张卡在墓地存在的状态下……的场合”的惯用写法补上 and not eg:IsContains(e:GetHandler())（本版脚本里有 174 个脚本用这个写法，如 c10000090、c11335209）。不涉及内核和通用函数。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c5325155.lua
+++ b/script/c5325155.lua
@@ -25,7 +25,7 @@
 		and (c:IsReason(REASON_BATTLE) or (rp==1-tp and c:IsReason(REASON_EFFECT)))
 end
 function c5325155.spcon(e,tp,eg,ep,ev,re,r,rp)
-	return eg:IsExists(c5325155.cfilter,1,nil,tp,rp)
+	return eg:IsExists(c5325155.cfilter,1,nil,tp,rp) and not eg:IsContains(e:GetHandler())
 end
 function c5325155.spcost(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return Duel.GetCustomActivityCount(5325155,tp,ACTIVITY_SPSUMMON)==0 end
```

## 修后

- 录像：[qa22065_after.yrp](qa22065_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
