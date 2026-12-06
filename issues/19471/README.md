# Q&A 19471

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 同盟格纳库(66399653)、活死人的呼声(97077563)、Y-龙头(65622692) |
| 官方页面 | [Q&A 19471](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=19471&request_locale=ja) |
| 改动的文件 | utility.lua |

## 官方裁定

官方：Y-龙头是机械族·光属性同盟怪兽，也确实被特殊召唤了；但特殊召唤发生时，同盟格纳库这张卡的发动（连锁1）还没有处理完，所以不能因为这次特殊召唤发动同盟格纳库②（『自己场上有机械族·光属性同盟怪兽召唤·特殊召唤的场合』的效果）。

## 现状（修前）

修前引擎：连锁2的活死人的呼声特殊召唤Y-龙头时，同盟格纳库的发动还在连锁1上，但脚本里合并事件的监听照样把Y-龙头记了下来；等整条连锁结束（EVENT_CHAIN_END）才放出自定义事件，这时格纳库已经处理完、效果已经生效，于是引擎询问是否发动②（effect_yn）。修前录像里选『是』，②真的发动并结算：以Y-龙头为对象，从卡组把Z-金属履带装备给它（攻守变成2100/2200）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa19471_before.yrp](qa19471_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/utility.lua。同盟格纳库②（c66399653.lua 第12、16行）用 aux.RegisterMergedDelayedEvent_ToSingleCard 把召唤·特殊召唤合并成一个自定义事件。监听是第1732行 RegisterMergedDelayedEvent_ToSingleCard_AddOperation 用 Duel.RegisterEffect 注册的全局持续效果：事件发生时调用第1756行 MergedDelayEventCheck1_ToSingleCard，第1758行 g:Merge(eg) 不看持有卡当时效果有没有生效就把卡记下；连锁结束时第1771行 MergedDelayEventCheck2_ToSingleCard（还有第1786行全局的 RaiseEvent）再把 g 当作自定义事件放出。内核对普通诱发效果，是在事件发生那一刻检查持有卡的 STATUS_EFFECT_ENABLED（src/core/processor.cpp 第1873、1895行）：魔陷卡发动时设为未生效（processor.cpp 第4050行 enable_field_effect(false)），处理到它自己那条连锁时才生效（第4439行 enable_field_effect(true)）。合并事件把『事件发生的时刻』推到了连锁结束，绕过了这个检查。修法：Check1 里，持有卡在场上表侧、但还没有 STATUS_EFFECT_ENABLED（例如它自己的发动还在连锁上）时，不把这次事件的卡并入 g，跟内核对普通诱发的判断一致；里侧的卡（盖放的卡靠这个监听）不受影响。没有按卡号特判。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/utility.lua
+++ b/script/utility.lua
@@ -1755,9 +1755,13 @@
 end
 function Auxiliary.MergedDelayEventCheck1_ToSingleCard(e,tp,eg,ep,ev,re,r,rp)
 	local g=e:GetLabelObject()
-	g:Merge(eg)
 	local code,event=e:GetLabel()
 	local c=e:GetOwner()
+	-- a face-up card whose effects are not ready yet (e.g. its own activation is still on the chain)
+	-- must not be triggered by this event later, the same as the core's STATUS_EFFECT_ENABLED check for triggers
+	if not (c:IsOnField() and c:IsFaceup() and not c:IsStatus(STATUS_EFFECT_ENABLED)) then
+		g:Merge(eg)
+	end
 	-- clear if the owner card is in the event group
 	if eg:IsContains(c) then
 		g:Clear()
```

## 修后

- 录像：[qa19471_after.yrp](qa19471_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
