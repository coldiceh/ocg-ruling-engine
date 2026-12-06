# Q&A 16472

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 超骑甲虫 绝对大力独角仙(50855622)、灰烬龙 落胤龙(41373230)、技能抽取(82732705) |
| 官方页面 | [Q&A 16472](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=16472&request_locale=ja) |
| 改动的文件 | c50855622.lua、c41373230.lua |

## 官方裁定

官方：「DDD 双晓王 末法神」①这种“召唤·特殊召唤成功时立刻在怪兽区适用”的效果，如果召唤成功那一刻已被「技能抽取」无效，就不适用；之后技能抽取不再适用，也不会补上。官方点名同样处理的卡里有「超骑甲虫 绝对大力独角仙」①（融合召唤成功的场合，直到下次自己回合结束不受其他卡的效果影响）和「灰烬龙 落胤龙」②（融合召唤时适用，这回合不受从额外卡组特殊召唤的其他怪兽发动的效果影响）。所以技能抽取适用中融合召唤这两张卡，抗性始终不产生：技能抽取在场时没有，技能抽取离场后也没有。另一面（官方对末法神的说明）：召唤时已经适用的，之后再被无效，本回合仍保持。

原文关键句：「適用されません。」

## 现状（修前）

修前（原版 sim-latest）：技能抽取适用中融合召唤后——独角仙：技能抽取还在场时确实没有抗性（月之书能把它变里侧），但旋风破坏技能抽取后抗性冒出来，月之书处理后它仍表侧攻击（sd-50855622 判错）。落胤龙：技能抽取还在场时就有抗性——自身显示[无效]、攻击力2500，对方连接栗子球①处理后攻击力仍是2500（sd-41373230-during 判错）；技能抽取离场后，卡斯泰尔②也弹不回它（sd-41373230 判错）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa16472-b_before.yrp](qa16472-b_before.yrp)、[qa16472_before.yrp](qa16472_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c50855622.lua 第 9 行、script/c41373230.lua 第 16 行：两张卡都用“特殊召唤成功时执行的永续型处理”（EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS，EVENT_SPSUMMON_SUCCESS）去登记抗性，而这个处理带了 EFFECT_FLAG_CANNOT_DISABLE。内核 src/core/effect.cpp 第 353-354 行（is_activateable：持有者已被无效、又没有这个标志时不执行）因此放行，被技能抽取无效的召唤时刻也照样登记抗性。独角仙登记的抗性（第 32-43 行，SINGLE_RANGE、不带该标志）在技能抽取适用期间被压住，技能抽取一走就生效；落胤龙登记的抗性（第 61-67 行）自己也带该标志，所以技能抽取在场时就已生效。名单里其余 16 张卡的同类处理都不带这个标志（例如蒂迈欧 c85899505.lua 第 9-13 行和独角仙几乎一样，只差这个标志），这些卡的场景都符合。修法：删掉这两行，和名单里其他卡一致；登记出来的抗性本身不动，所以“召唤时已适用、之后被无效仍保持”不变。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c50855622.lua
+++ b/script/c50855622.lua
@@ -6,7 +6,6 @@
 	--unaffected
 	local e1=Effect.CreateEffect(c)
 	e1:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
-	e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
 	e1:SetCode(EVENT_SPSUMMON_SUCCESS)
 	e1:SetCondition(c50855622.regcon)
 	e1:SetOperation(c50855622.regop)
--- a/script/c41373230.lua
+++ b/script/c41373230.lua
@@ -13,7 +13,6 @@
 	local e2=Effect.CreateEffect(c)
 	e2:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_CONTINUOUS)
 	e2:SetCode(EVENT_SPSUMMON_SUCCESS)
-	e2:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
 	e2:SetCondition(c41373230.imcon)
 	e2:SetOperation(c41373230.imop)
 	c:RegisterEffect(e2)
```

## 修后

- 录像：[qa16472-b_after.yrp](qa16472-b_after.yrp)、[qa16472_after.yrp](qa16472_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
