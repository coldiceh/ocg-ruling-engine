# Q&A 15732

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 英雄假面(75141056)、元素英雄 电光侠(20721928)、娱乐法师 帽子戏法师(31292357)、戏法箱(93983867) |
| 官方页面 | [Q&A 15732](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=15732&request_locale=ja) |
| 改动的文件 | c93983867.lua |

## 官方裁定

官方：「娱乐法师 帽子戏法师」被「英雄假面」的效果当作「元素英雄 电光侠」使用时，被战斗或效果破坏的话，在场上被破坏的那只怪兽是「元素英雄 电光侠」，不是「娱乐法师」怪兽，所以不能发动「戏法箱」。

## 现状（修前）

修前引擎：两个子场景里帽子戏法师都先被英雄假面改名（电光枪的发动被给出，证明改名在场上已生效），15732 被对方「雷破」破坏，15732-b 攻击攻击力 1600 的「机关炮装甲车」被战斗破坏；它进墓地后，引擎在连锁窗口照样给出「戏法箱」的发动。修前录像里真的发动了：选对方的机关炮装甲车为对象夺取控制权，再把墓地的帽子戏法师特殊召唤到对方场上。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa15732-b_before.yrp](qa15732-b_before.yrp)、[qa15732_before.yrp](qa15732_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c93983867.lua 第 16 行 cfilter 用 c:IsSetCard(0xc6) 判断“娱乐法师”。这个条件在 EVENT_TO_GRAVE 时检查，那时卡已经在墓地，英雄假面的改名效果已随离场重置，IsSetCard 读到的是墓地里的原卡名（帽子戏法师，属于 Em），不是它在场上被破坏时的卡名（电光侠）。同一行后面的位置、表示形式、控制者都用 IsPrevious* 看离场前的状态，只有字段没这样做。内核已提供离场前的字段：src/core/operations.cpp 第 3979–3981 行在表侧在场的卡离场时记录 previous.code = get_code()（含改名效果），src/core/card.cpp 第 492 行 is_pre_set_card 按 previous.code 判断字段，对应 Lua 的 Card.IsPreviousSetCard。修法：改成 c:IsPreviousSetCard(0xc6)。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c93983867.lua
+++ b/script/c93983867.lua
@@ -13,7 +13,7 @@
 	c:RegisterEffect(e1)
 end
 function c93983867.cfilter(c,tp)
-	return c:IsSetCard(0xc6) and c:IsReason(REASON_DESTROY) and c:IsPreviousPosition(POS_FACEUP)
+	return c:IsSetCard(0xc6) and c:IsPreviousSetCard(0xc6) and c:IsReason(REASON_DESTROY) and c:IsPreviousPosition(POS_FACEUP)
 		and c:IsPreviousLocation(LOCATION_MZONE) and c:IsPreviousControler(tp)
 end
 function c93983867.condition(e,tp,eg,ep,ev,re,r,rp)
```

## 修后

- 录像：[qa15732-b_after.yrp](qa15732-b_after.yrp)、[qa15732_after.yrp](qa15732_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
