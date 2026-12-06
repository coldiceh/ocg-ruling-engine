# Q&A 15782

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 副作用？(30922149)、恶魔喜剧演员(81172176) |
| 官方页面 | [Q&A 15782](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=15782&request_locale=ja) |
| 改动的文件 | c30922149.lua |

## 官方裁定

官方回答：对方卡组0张时不能发动「副作用？」。「副作用？」发动后被对方连锁「恶魔喜剧演员」，到「副作用？」处理时对方卡组已经变成0张的场合，「副作用？」的处理中对方最少也必须抽1张，对方抽不了卡，因此决斗败北。

## 现状（修前）

修前引擎（sim-latest）：「恶魔喜剧演员」猜错，把P1卡组的2张送去墓地，P1卡组变成0张；随后「副作用？」处理时脚本把抽卡数算成0，调用 Duel.Draw(p,0)，什么都不发生、也不回复基本分，P1不败北，对局继续（没有 win 事件）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa15782-b_before.yrp](qa15782-b_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

卡片脚本 script/c30922149.lua 第22–23行 `local ac=0` / `if ct==1 then ac=1 end` 只在卡组剩1张时把抽卡数定为1，卡组0张时 ac 保持0，第29行 `Duel.Draw(p,ac,REASON_EFFECT)` 就以0张调用。内核 src/core/operations.cpp 第346–349行 field::draw 遇到 count==0 直接返回、不设置 core.overdraw，所以 src/core/processor.cpp 第4845–4856行 按 overdraw 判“抽不了卡败北”的检查不会触发。内核本身没问题（以≥1张对空卡组抽卡就会判负），错在脚本把“最少抽1张”写成了“卡组0张时抽0张”。修法：抽卡数默认为1（卡组≤1张时抽1张，卡组0张时抽不到→败北），卡组≥2张时照旧让对方宣言。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c30922149.lua
+++ b/script/c30922149.lua
@@ -19,8 +19,7 @@
 	local p=Duel.GetChainInfo(0,CHAININFO_TARGET_PLAYER)
 	if not Duel.IsPlayerCanDraw(p) then return end
 	local ct=Duel.GetFieldGroupCount(p,LOCATION_DECK,0)
-	local ac=0
-	if ct==1 then ac=1 end
+	local ac=1
 	if ct>1 then
 		Duel.Hint(HINT_SELECTMSG,p,aux.Stringid(30922149,0))
 		if ct==2 then ac=Duel.AnnounceNumber(p,1,2)
```

## 修后

- 录像：[qa15782-b_after.yrp](qa15782-b_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
