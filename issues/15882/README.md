# Q&A 15882

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 女神的圣弓-矢月(83743222)、王后骑士(25652259)、卫兵骑士(90876561) |
| 官方页面 | [Q&A 15882](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=15882&request_locale=ja) |
| 改动的文件 | c83743222.lua |

## 官方裁定

官方：战斗阶段中对方最初发动的那张卡的效果，场上每一张「女神的圣弓-矢月」的②效果都会对它适用（一起把它无效）。所以有多张矢月时，结果是各自的装备怪兽在这个战斗阶段都能作2次攻击；题目局面里「王后骑士」和「卫兵骑士」都能攻击2次。

## 现状（修前）

修前引擎：对方在王后骑士攻击宣言时发动「强欲之瓶」，两张矢月的②（EVENT_CHAIN_SOLVING 的永续效果）都执行了：第一张把强欲之瓶的效果无效，并给王后骑士登记追加1次攻击；第二张也执行，但它调用 Duel.NegateEffect 时连锁已经被第一张无效，返回 false，于是不给卫兵骑士登记追加攻击（它这回合的1次也照样用掉了）。两只各攻击1次后，攻击选项里只剩王后骑士，卫兵骑士不能再攻击。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa15882_before.yrp](qa15882_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c83743222.lua 第65行（negop）：`if Duel.NegateEffect(ev,true) then` 才登记 EFFECT_EXTRA_ATTACK，把卡文“这个效果适用的战斗阶段中可以2次攻击”写成了“这次调用亲手把效果无效成功才给2次攻击”。内核 field::disable_chain（src/core/operations.cpp 第41–60行，第48行判断 !(pchain.flag & CHAIN_DISABLE_EFFECT)）对已经被无效的连锁返回 FALSE，这是正常语义（很多卡的“无效，那之后…”靠它），不该改内核；所以第二张矢月拿不到2次攻击。修法：改成 `if Duel.NegateEffect(ev,true) or Duel.IsChainDisabled(ev) then`，效果已被（第一张矢月等）无效时也算这张矢月的效果适用了。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c83743222.lua
+++ b/script/c83743222.lua
@@ -62,7 +62,7 @@
 end
 function c83743222.negop(e,tp,eg,ep,ev,re,r,rp)
 	local c=e:GetHandler()
-	if Duel.NegateEffect(ev,true) then
+	if Duel.NegateEffect(ev,true) or Duel.IsChainDisabled(ev) then
 		local e1=Effect.CreateEffect(c)
 		e1:SetType(EFFECT_TYPE_EQUIP)
 		e1:SetCode(EFFECT_EXTRA_ATTACK)
```

## 修后

- 录像：[qa15882_after.yrp](qa15882_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
