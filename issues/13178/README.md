# Q&A 13178

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 淘气仙星的灯光舞台(35371948)、地中族的决战(74640994) |
| 官方页面 | [Q&A 13178](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=13178&request_locale=ja) |
| 改动的文件 | c35371948.lua |

## 官方裁定

我方「淘气仙星的灯光舞台」②以对方魔陷区盖着的「地中族的决战」为对象发动，对方连锁把这张决战发动；决战的卡文是“发动后不送去墓地，直接盖放”，所以处理完又盖回场上。官方：这张决战没有脱离灯光舞台效果的对象，结束阶段对方要把它送去墓地。官方另列 20 个效果（彼岸的恶鬼 卡尔卡布里纳、兰卡之虫惑魔、夜摄等），在同一连锁上把作为对象的决战发动再盖回时，同样不脱离对象。（为什么只能送墓、不能选发动，官方原文没写；推断是重新盖放的陷阱本回合不能发动。）

原文关键句：「相手は「サブテラーの決戦」を墓地に送ります。」

## 现状（修前）

原版：灯光舞台②处理时什么都不做（不把决战登记为对象、不上锁、不注册结束阶段的处理），结束阶段对方不用做任何选择，决战留在场上；到对方的第 3 回合，抽卡阶段、准备阶段和主要阶段都还能把这张决战发动出来（修前录像里实际发动了）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa13178_before.yrp](qa13178_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c35371948.lua 第 54–55 行：②选对象时给对象卡登记 flag 35371949（label = 本连锁 ID），重置条件 RESET_EVENT+RESETS_STANDARD+RESET_CHAIN；RESETS_STANDARD 含 RESET_TURN_SET（变里侧即重置，script/constant.lua 第 277、289 行）。第 61 行处理时要求 tc:GetFlagEffectLabel(35371949)==cid，不满足就整段跳过。决战连锁发动后由 script/c74640994.lua 第 115–117 行 CancelToGrave + ChangePosition(POS_FACEDOWN) 盖回，内核 src/core/operations.cpp 第 4981 行在表侧→里侧时执行 pcard->reset(RESET_TURN_SET, RESET_EVENT)，flag 被清掉；而 src/core/card.cpp 第 2106–2108 行 RESET_TURN_SET 不清除卡与连锁的关联，IsRelateToEffect 仍为真，挡住处理的只有这个 flag。该 flag 是上游 2018-10-18 提交 d922011（“update”）加入的。修法：flag 的重置去掉 RESET_TURN_SET（写成 RESET_EVENT+RESETS_STANDARD-RESET_TURN_SET+RESET_CHAIN，脚本库里 179 个文件用这种写法），离场等其余重置不变；处理时的 tc:IsFacedown() 检查保留，所以对象被连锁发动后留在表侧（官方 20895）时照旧不处理。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c35371948.lua
+++ b/script/c35371948.lua
@@ -52,7 +52,8 @@
 	Duel.Hint(HINT_SELECTMSG,tp,aux.Stringid(35371948,2))
 	local g=Duel.SelectTarget(tp,c35371948.cfilter,tp,0,LOCATION_SZONE,1,1,e:GetHandler())
 	local cid=Duel.GetChainInfo(0,CHAININFO_CHAIN_ID)
-	g:GetFirst():RegisterFlagEffect(35371949,RESET_EVENT+RESETS_STANDARD+RESET_CHAIN,0,1,cid)
+	--a target activated in this chain and Set again (e.g. Subterror Final Battle) is still the target
+	g:GetFirst():RegisterFlagEffect(35371949,RESET_EVENT+RESETS_STANDARD-RESET_TURN_SET+RESET_CHAIN,0,1,cid)
 end
 function c35371948.operation(e,tp,eg,ep,ev,re,r,rp)
 	local c=e:GetHandler()
```

## 修后

- 录像：[qa13178_after.yrp](qa13178_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

问答中的「地中族的决战」在同一连锁发动后重新盖放，见[原局面](scenario/main_real.json)。如果它最初没有连锁发动，到结束阶段仍可选择[发动决战](formal-cases/ctrl_nochain_grave-activate.json)或[按灯光舞台的效果送墓](formal-cases/ctrl_nochain_grave-send.json)。第一次询问可以放弃，这两个选项可能出现在不同的窗口。其他场景见[原录像场景](scenario/)和[正式服场景](formal-cases/)，录像的打开方法见[播放说明](../../docs/录像怎么看.md)。
