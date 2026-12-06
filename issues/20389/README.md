# Q&A 20389

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 死者苏生(83764718)、魔玩具·冒失鬼(91034681)、激流葬(53582587) |
| 官方页面 | [Q&A 20389](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=20389&request_locale=ja) |
| 改动的文件 | c91034681.lua |

## 官方裁定

对方发动「死者苏生」，把自己墓地的「魔玩具·冒失鬼」表侧特殊召唤到对方场上。之后不论是自己还是对方发动的「激流葬」把它破坏、送回自己墓地，冒失鬼当时都不处在原本持有者的控制下，所以②（给与对方自己墓地「魔玩具」怪兽数×500伤害）都不能发动。

## 现状（修前）

修前：对方发动的「激流葬」破坏了对方控制的冒失鬼，连锁结束后引擎问自己（持有者）要不要发动冒失鬼②（effect_yn）；回答“是”就真的发动并结算，对方受到500伤害（LP 8000→7500）。自己发动「激流葬」的子场景（20389）修前就不询问，本来一致。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa20389-b_before.yrp](qa20389-b_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c91034681.lua 第41行 damcon2：“因对方的效果离场”这一支只判断 c:GetReasonPlayer()==1-tp（tp 是诱发时的控制者，也就是墓地里的持有者），没有判断离场前是不是自己控制（c:IsPreviousControler(tp)）。冒失鬼被对方控制时被对方的效果破坏，破坏者对持有者来说是“对方”，条件就被误判成立。修法：这一支加上 c:IsPreviousControler(tp)，战斗破坏那一支不动。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c91034681.lua
+++ b/script/c91034681.lua
@@ -38,7 +38,7 @@
 end
 function c91034681.damcon2(e,tp,eg,ep,ev,re,r,rp)
 	local c=e:GetHandler()
-	return (c:IsReason(REASON_BATTLE) or (c:GetReasonPlayer()==1-tp and c:IsReason(REASON_EFFECT)))
+	return (c:IsReason(REASON_BATTLE) or (c:GetReasonPlayer()==1-tp and c:IsPreviousControler(tp) and c:IsReason(REASON_EFFECT)))
 		and c:IsPreviousPosition(POS_FACEUP)
 end
 function c91034681.damfilter(c)
```

## 修后

- 录像：[qa20389-b_after.yrp](qa20389-b_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
