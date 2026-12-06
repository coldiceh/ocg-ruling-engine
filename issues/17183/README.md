# Q&A 17183

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 超级运动员 四分卫球员(98229575)、超级运动员 无畏扣篮手(71279983)、死灵守卫者(4906301) |
| 官方页面 | [Q&A 17183](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=17183&request_locale=ja) |
| 改动的文件 | c98229575.lua |

## 官方裁定

无畏扣篮手攻击宣言时发动四分卫球员的②（这张卡攻击力下降800，自己的攻击怪兽攻击力上升800），对方连锁死灵守卫者把这次攻击无效。官方：攻击被死灵守卫者无效后，扣篮手不再当作“攻击怪兽”，所以四分卫球员的效果只处理“这张卡攻击力下降800”就结束，扣篮手不上升800（四分卫球员2600→1800，扣篮手保持2500）。

## 现状（修前）

修前引擎：连锁2死灵守卫者结算，Duel.NegateAttack 成功（攻击已被无效）；接着连锁1四分卫球员结算，自身攻击力2600→1800，同时仍给扣篮手+800，扣篮手攻击力2500→3300。attack_disabled 消息到连锁结束后才发出，但攻击在死灵守卫者结算时就已中止。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa17183_before.yrp](qa17183_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c98229575.lua 的 atkop（第50行起）第61行只用 `at:IsFaceup() and at:IsRelateToBattle()` 判断攻击怪兽还算不算在攻击，没有判断攻击是否已被无效。内核 IsRelateToBattle（src/core/libcard.cpp 第2107–2117行）只比较 fieldid_r 和 core.pre_field[0]/[1]；Duel.NegateAttack（src/core/libduel.cpp 第2491行 duel_disable_attack → src/core/processor.cpp 第509–534行 PROCESSOR_ATTACK_DISABLE）只给攻击怪兽加 EFFECT_ATTACK_DISABLED、设 STATUS_ATTACK_CANCELED（第525行）并触发 EVENT_ATTACK_DISABLED，不清 pre_field，所以攻击被无效后直到这次战斗结束 IsRelateToBattle 仍为真，脚本照样给扣篮手+800。上游已有19个卡片脚本在脚本里另加 `not IsStatus(STATUS_ATTACK_CANCELED)` 处理“攻击已被无效”（如 c60080151.lua 第24行、c86157908.lua 第47行），这张卡漏了。修法：第61行加 `and not at:IsStatus(STATUS_ATTACK_CANCELED)`；自身-800的部分不变。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c98229575.lua
+++ b/script/c98229575.lua
@@ -58,7 +58,7 @@
 		e1:SetValue(-800)
 		e1:SetReset(RESET_EVENT+RESETS_STANDARD)
 		c:RegisterEffect(e1)
-		if at:IsFaceup() and at:IsRelateToBattle() then
+		if at:IsFaceup() and at:IsRelateToBattle() and not at:IsStatus(STATUS_ATTACK_CANCELED) then
 			local e2=e1:Clone()
 			e2:SetValue(800)
 			at:RegisterEffect(e2)
```

## 修后

- 录像：[qa17183_after.yrp](qa17183_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
