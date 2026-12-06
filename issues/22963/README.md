# Q&A 22963

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 战华之义-关云(76416959)、战华之孟-曹德(33545259)、战华史略-十万之矢(33609093) |
| 官方页面 | [Q&A 22963](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22963&request_locale=ja) |
| 改动的文件 | c33609093.lua |

## 官方裁定

官方：自己怪兽区只有风属性的战华之义-关云时攻击、战斗破坏对方怪兽，发动手卡战华之孟-曹德的①，把战华史略-十万之矢作为发动代价送去墓地。在曹德①的发动和处理过程中不能发动十万之矢的②，要等这一连串处理结束后再选择是否发动；选择的时候自己场上已经有风属性关云和炎属性曹德（『战华』怪兽属性有2种），所以结果是十万之矢②可以发动。

## 现状（修前）

修前引擎（sim-latest）：两个子场景（22963：十万之矢从魔陷区作为代价送墓；22963-b：从手卡作为代价送墓）都是关云战斗破坏兵主部（对方 LP 8000→7000）→发动曹德①、选十万之矢送墓→曹德特殊召唤成功→连锁结束后，完全不询问十万之矢②，直接回到战斗阶段的攻击/进阶段选择（探测 absent），十万之矢一直留在墓地。主要阶段用旋风破坏对方盖卡来触发曹德①的对照 22963_control 同样不询问（MISMATCH）；场上事先另有炎属性战华之诡-贾文的对照 22963_control2 会询问（PASS）——说明引擎是按送墓那一刻的场面判断属性条件。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa22963-b_before.yrp](qa22963-b_before.yrp)、[qa22963_before.yrp](qa22963_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c33609093.lua 第20-29行的②（e3：EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O，EVENT_TO_GRAVE，条件 tfcon 第67-70行 `aux.GetAttributeCount(g)>1`）在第23行只设了 EFFECT_FLAG_DELAY。核心对不带 EFFECT_FLAG_ACTIVATE_CONDITION 的诱发效果，在事件发生时检查条件（src/core/processor.cpp 第2030行，field::process_single_event），不满足就根本不登记这次诱发；到即将发动时反而以 neglect_cond=TRUE 不再查条件（同文件第1393行，field::process_point_event 里 is_activateable 的第3个参数）。十万之矢作为曹德①的代价送墓时，曹德还在手卡，场上只有风属性关云，属性数=1，条件为假，②没有登记，所以连锁结束后不询问。script/constant.lua 第338行写明 EFFECT_FLAG_ACTIVATE_CONDITION 就是『诱发效果即将发动时检查条件』。修法：第23行改为 `e3:SetProperty(EFFECT_FLAG_DELAY+EFFECT_FLAG_ACTIVATE_CONDITION)`，属性条件改为在连锁结束、即将选择发动时判断，与官方『選ぶ際に…揃っている状態』一致；同类写法已有 邪恶★双子 璃拉（c36609518.lua 第12行）、幻煌之都 帕西菲斯（c2819435.lua 第30行）等。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c33609093.lua
+++ b/script/c33609093.lua
@@ -20,7 +20,7 @@
 	local e3=Effect.CreateEffect(c)
 	e3:SetDescription(aux.Stringid(33609093,1))
 	e3:SetType(EFFECT_TYPE_SINGLE+EFFECT_TYPE_TRIGGER_O)
-	e3:SetProperty(EFFECT_FLAG_DELAY)
+	e3:SetProperty(EFFECT_FLAG_DELAY+EFFECT_FLAG_ACTIVATE_CONDITION)
 	e3:SetCode(EVENT_TO_GRAVE)
 	e3:SetCountLimit(1,33609094)
 	e3:SetCondition(c33609093.tfcon)
```

## 修后

- 录像：[qa22963-b_after.yrp](qa22963-b_after.yrp)、[qa22963_after.yrp](qa22963_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
