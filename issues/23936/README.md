# Q&A 23936

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 黑羽-兵翼鸦(76913983)、黑羽-下弦之光弓鸟(54594017)、闪刀姬-飒天(8491308)、黑鸟断道翼(80254726) |
| 官方页面 | [Q&A 23936](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=23936&request_locale=ja) |
| 改动的文件 | c80254726.lua |

## 官方裁定

官方：这种情况下仍然可以从手卡发动黑鸟断道翼，但不能把兵翼鸦当作代价。理由：伤害计算时确定被战斗破坏的怪兽在那时并不离场，要到伤害步骤结束时才被破坏离场；从伤害计算到伤害计算后，它作为“确定被战斗破坏的怪兽”留在场上。但这种状态的怪兽不能用作“可以任意发动的效果”的代价。所以伤害计算后，“自己场上有「黑羽」同调怪兽或黑翼龙存在的场合”这个从手卡发动的条件是满足的（兵翼鸦还在场上），而①“把自己场上1只表侧表示的「黑羽」怪兽送去墓地才能发动”的代价不能用兵翼鸦。（由此推出：本题发动时只能把下弦之光弓鸟送去墓地作代价。）

## 现状（修前）

修前引擎（sim-latest）：对方飒天攻击守备表示的兵翼鸦，伤害计算后飒天②发动，P0 能从手卡连锁发动黑鸟断道翼（这点和官方一致），但选代价时兵翼鸦和下弦之光弓鸟都被列为可选。选兵翼鸦的话，引擎真的把它以代价原因（cost）送去墓地，黑鸟断道翼照常结算：无效飒天②的发动并破坏飒天。对照：场上只有确定被战斗破坏的兵翼鸦这一只「黑羽」时，修前引擎照样让从手卡发动黑鸟断道翼（拿兵翼鸦付代价），按官方规则这时没有可用的代价、根本不能发动。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa23936_before.yrp](qa23936_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c80254726.lua 第26-28行的代价过滤函数 c80254726.discfilter 只检查 IsFaceup、IsSetCard(0x33)、IsAbleToGraveAsCost，没有排除已确定被战斗破坏（STATUS_BATTLE_DESTROYED）的怪兽；第29-34行 cost 的可否发动检查（第30行 chk==0）和选卡（第32行）都用它，所以兵翼鸦既让卡能发动、又出现在选项里。内核 card::is_capable_cost_to_grave（src/core/card.cpp 第3854-3882行）不看这个状态，ygopro 一贯由脚本自己在代价过滤里写 not c:IsStatus(STATUS_BATTLE_DESTROYED)（同库同结构的反击陷阱 c41510920.lua 神星因子——同样是 EVENT_CHAINING、把自己场上1只表侧怪兽送去墓地作代价——第18行，以及永续陷阱 c27541563.lua 幻变骚灵协议 第45行都这样写）。内核在伤害计算时给被战斗破坏的怪兽设上这个状态（src/core/processor.cpp 第3130行），到伤害步骤结束才清除（第3220-3222行），所以伤害计算后飒天②发动时兵翼鸦仍在场并带着该状态，却被代价过滤选中。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c80254726.lua
+++ b/script/c80254726.lua
@@ -24,7 +24,7 @@
 	return ep~=tp and loc==LOCATION_MZONE and re:IsActiveType(TYPE_MONSTER) and Duel.IsChainNegatable(ev)
 end
 function c80254726.discfilter(c)
-	return c:IsFaceup() and c:IsSetCard(0x33) and c:IsAbleToGraveAsCost()
+	return c:IsFaceup() and c:IsSetCard(0x33) and c:IsAbleToGraveAsCost() and not c:IsStatus(STATUS_BATTLE_DESTROYED)
 end
 function c80254726.cost(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return Duel.IsExistingMatchingCard(c80254726.discfilter,tp,LOCATION_MZONE,0,1,nil) end
```

## 修后

- 录像：[qa23936_after.yrp](qa23936_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
