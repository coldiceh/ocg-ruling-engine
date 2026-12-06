# Q&A 15827

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 轮盘蜘蛛(36708764)、禁忌的圣枪(27243130) |
| 官方页面 | [Q&A 15827](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=15827&request_locale=ja) |
| 改动的文件 | c36708764.lua |

## 官方裁定

轮盘蜘蛛掷出3时的效果（选自己场上1只怪兽，攻击对象转移为那只怪兽进行伤害计算）不是适用于自己怪兽的效果，所以可以选禁忌的圣枪适用中（不受其他魔法·陷阱卡效果影响）的自己怪兽作为新的攻击对象；转移攻击对象后的伤害计算也照常进行。

## 现状（修前）

修前引擎（sim-latest）：对方青眼白龙攻击自己的机关炮装甲车，攻击宣言时发动轮盘蜘蛛、掷出3，选项里有圣枪适用中的兵主部，也能选中它；但处理时脚本发现兵主部不受这张魔法卡的效果影响，直接不进行伤害计算，攻击对象也没有转移。青眼白龙原来的攻击继续打机关炮装甲车，机关炮装甲车被战斗破坏，自己受到1400伤害（8000→6600），兵主部留在场上。修后：轮盘蜘蛛处理中青眼白龙和兵主部（圣枪后攻击力700）进行伤害计算，自己受到2300伤害（8000→5700），兵主部被战斗破坏，原来那次攻击随之结束，机关炮装甲车留在场上（和不用圣枪的对照局 15827_control 的处理方式一样）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa15827_before.yrp](qa15827_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c36708764.lua 第38行（骰子3分支，第31–42行）：`if at:IsAttackable() and not at:IsImmuneToEffect(e) and not tc:IsImmuneToEffect(e) then Duel.CalculateDamage(at,tc) end`。其中 `not tc:IsImmuneToEffect(e)` 把效果3当成适用于所选自己怪兽的效果；禁忌的圣枪让兵主部不受其他魔法·陷阱卡效果影响，IsImmuneToEffect(e) 为真，于是跳过 Duel.CalculateDamage。官方说明这个效果不是适用于自己怪兽的效果，所选怪兽的抗性不应阻止转移和伤害计算。修法：只删掉骰子3分支里对 tc 的 IsImmuneToEffect 判断；对攻击怪兽 at 的判断和骰子4分支都没动。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c36708764.lua
+++ b/script/c36708764.lua
@@ -35,7 +35,7 @@
 			Duel.Hint(HINT_SELECTMSG,tp,aux.Stringid(36708764,0))
 			local tc=g:Select(tp,1,1,nil):GetFirst()
 			local at=Duel.GetAttacker()
-			if at:IsAttackable() and not at:IsImmuneToEffect(e) and not tc:IsImmuneToEffect(e) then
+			if at:IsAttackable() and not at:IsImmuneToEffect(e) then
 				Duel.CalculateDamage(at,tc)
 			end
 		end
```

## 修后

- 录像：[qa15827_after.yrp](qa15827_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
