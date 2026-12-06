# Q&A 21561

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 铳炮击(49511705)、命运的分岔道(50470982)、大金星！？(84677654)、幸运机会！(96012004) |
| 官方页面 | [Q&A 21561](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21561&request_locale=ja) |
| 改动的文件 | c49511705.lua、c84677654.lua、c96012004.lua |

## 官方裁定

官方 21561：「命运的分岔道」要投掷硬币时，可以连锁发动墓地的「铳炮击」，把投掷结果都当作正面。

## 现状（修前）

修前：这时不给发动墓地铳炮击的选项。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa21561_before.yrp](qa21561_before.yrp)（配套的局面脚本是同名 .lua）
- [视频](before.mp4)



## 原因

铳炮击脚本 c49511705.lua 的墓地效果只认『一方投 2 次以上』，命运的分岔道是双方各投 1 次（合计 2 次），被漏掉了；而且这个效果被写成只能适用一次。修法和上游未合并的 PR #2957 相同：双方各投的次数合起来算，并去掉只能一次的限制；同时把「大金星！？」(c84677654) 的投掷信息改成双方各 1 次，「幸运机会！」(c96012004) 不把双方投掷当成只投 1 次。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c49511705.lua
+++ b/c49511705.lua
@@ -78,7 +78,14 @@
 end
 function c49511705.coincon1(e,tp,eg,ep,ev,re,r,rp)
 	local ex,eg,et,cp,ct=Duel.GetOperationInfo(ev,CATEGORY_COIN)
-	if ex and ct>1 then
+	if not ex then
+		return false
+	end
+	local tot=ct
+	if cp==PLAYER_ALL then
+		tot=ct*2
+	end
+	if tot>1 then
 		e:SetLabelObject(re)
 		return true
 	else return false end
@@ -87,7 +94,6 @@
 	local e1=Effect.CreateEffect(e:GetHandler())
 	e1:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
 	e1:SetCode(EVENT_TOSS_COIN_NEGATE)
-	e1:SetCountLimit(1)
 	e1:SetCondition(c49511705.coincon2)
 	e1:SetOperation(c49511705.coinop2)
 	e1:SetLabelObject(e:GetLabelObject())
--- a/c84677654.lua
+++ b/c84677654.lua
@@ -16,7 +16,7 @@
 	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_LVRANK)
 	local lv=Duel.AnnounceLevel(tp)
 	Duel.SetTargetParam(lv)
-	Duel.SetOperationInfo(0,CATEGORY_COIN,nil,0,PLAYER_ALL,2)
+	Duel.SetOperationInfo(0,CATEGORY_COIN,nil,0,PLAYER_ALL,1)
 end
 function c84677654.operation(e,tp,eg,ep,ev,re,r,rp)
 	local lv=Duel.GetChainInfo(0,CHAININFO_TARGET_PARAM)
--- a/c96012004.lua
+++ b/c96012004.lua
@@ -22,7 +22,7 @@
 end
 function c96012004.coincon(e,tp,eg,ep,ev,re,r,rp)
 	local ex,eg,et,cp,ct=Duel.GetOperationInfo(ev,CATEGORY_COIN)
-	if ex and ct==1 and re:IsActiveType(TYPE_MONSTER) then
+	if ex and cp~=PLAYER_ALL and ct==1 and re:IsActiveType(TYPE_MONSTER) then
 		e:SetLabelObject(re)
 		return true
 	else return false end
@@ -34,7 +34,7 @@
 	if cc==1 then return end
 	local te=Duel.GetChainInfo(cc-1,CHAININFO_TRIGGERING_EFFECT)
 	local ex,eg,et,cp,ct=Duel.GetOperationInfo(cc-1,CATEGORY_COIN)
-	if ex and ct==1 and te:IsActiveType(TYPE_MONSTER) and Duel.SelectYesNo(tp,94) then
+	if ex and cp~=PLAYER_ALL and ct==1 and te:IsActiveType(TYPE_MONSTER) and Duel.SelectYesNo(tp,94) then
 		e:SetLabel(1)
 		e:SetLabelObject(te)
 	end
```

## 修后

- 录像：[qa21561_after.yrp](qa21561_after.yrp)
- [视频](after.mp4)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。

## 客户端录屏

「命运的分岔道」发动后，两边都能连锁「强欲之瓶」。修前点墓地只有「查看列表」，修后多出「发动」，打开候选便能看到「铳炮击」。

| 修前 | 修后 |
|---|---|
| [![修前实操](before.gif)](before.mp4) | [![修后实操](after.gif)](after.mp4) |

[修前 MP4](before.mp4) · [修后 MP4](after.mp4)

[修前实操 YRP](interactive-before.yrp) · [修前 Lua](qa21561_before.lua) · [修后实操 YRP](interactive-after.yrp) · [修后 Lua](qa21561_after.lua)

这组实操的修前版本为 `upstream-original`，修后版本为 `upstream-replay-20261205`。

[录像文件信息](video.json)
