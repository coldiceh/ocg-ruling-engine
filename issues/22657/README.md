# Q&A 22657

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 球体时限炸弹(26302522)、幻影英雄 微光人(61320914) |
| 官方页面 | [Q&A 22657](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22657&request_locale=ja) |
| 改动的文件 | c61320914.lua |

## 官方裁定

官方：对方的「球体时限炸弹」用①（里侧守备表示被攻击时，当作装备卡装备给攻击怪兽）装备在自己的「幻影英雄 微光人」上，之后炸弹②在下一个对方（即自己）的准备阶段把微光人破坏送去墓地、并给与自己伤害时，这只被炸弹效果破坏送去墓地的微光人不能发动①（墓地的这张卡当作永续陷阱卡在自己魔陷区表侧放置）。官方回答没写理由；按卡文推断是因为②的『破坏，给与伤害』同时处理，受到伤害的那一刻微光人还没在墓地。

## 现状（修前）

修前引擎：炸弹②结算时，脚本先 Duel.Destroy 把微光人送去墓地，再 Duel.Damage 给 P0 1200 伤害；伤害事件发出时微光人已在墓地，它的①（EVENT_DAMAGE、墓地诱发）被登记，连锁结束后引擎用 effect_yn 询问 P0 是否发动。修前录像里 P0 选了“是”，①真的发动并结算，微光人从墓地放到魔陷区 2 号格（永续陷阱）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa22657_before.yrp](qa22657_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

原引擎 script/c61320914.lua 第 42–44 行 c61320914.condition 只检查 ep==tp 和伤害原因（战斗/效果），也没在 initial_effect（第 2–14 行）注册通用的 aux.AddThisCardInGraveAlreadyCheck（script/utility.lua 第 1551 行起，专门处理“同一效果同时把这张卡送去墓地并做了别的事，所以‘这张卡在墓地’的条件不成立”），所以没排除“同一效果同时破坏它并造成伤害”的情况。球体时限炸弹 script/c26302522.lua 第 66–67 行按脚本惯例把“破坏，给与伤害”写成先 Destroy 后 Damage、中间不加 BreakEffect（表示同时），但内核是顺序执行的：Damage 发出 EVENT_DAMAGE 时（src/core/processor.cpp 第 1890–1909 行 process_instant_event 收集可选诱发）微光人已在墓地，于是被登记。内核这样顺序执行是 ygopro 的既有设计，上游对这类情况的做法就是在卡片脚本里加这个检查（现有 40 个脚本在用，青い涙の乙女 99176254 就用在 EVENT_DAMAGE 墓地诱发上），所以属于脚本层遗漏。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c61320914.lua
+++ b/script/c61320914.lua
@@ -1,5 +1,7 @@
 --V・HERO ミニマム・レイ
 function c61320914.initial_effect(c)
+	--same effect send this card to grave and inflict damage check
+	local e0=aux.AddThisCardInGraveAlreadyCheck(c)
 	--to field
 	local e1=Effect.CreateEffect(c)
 	e1:SetDescription(aux.Stringid(61320914,0))
@@ -8,6 +10,7 @@
 	e1:SetProperty(EFFECT_FLAG_DAMAGE_STEP+EFFECT_FLAG_DAMAGE_CAL+EFFECT_FLAG_DELAY)
 	e1:SetRange(LOCATION_GRAVE)
 	e1:SetCountLimit(1,61320914)
+	e1:SetLabelObject(e0)
 	e1:SetCondition(c61320914.condition)
 	e1:SetTarget(c61320914.target)
 	e1:SetOperation(c61320914.operation)
@@ -40,7 +43,9 @@
 	c:RegisterEffect(e3)
 end
 function c61320914.condition(e,tp,eg,ep,ev,re,r,rp)
+	local se=e:GetLabelObject():GetLabelObject()
 	return ep==tp and bit.band(r,REASON_BATTLE+REASON_EFFECT)~=0
+		and (se==nil or re~=se)
 end
 function c61320914.target(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return Duel.GetLocationCount(tp,LOCATION_SZONE)>0 end
```

## 修后

- 录像：[qa22657_after.yrp](qa22657_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
