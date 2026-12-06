# Q&A 13366

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 我我我侍(91499077)、毅飞冲天挑战(91677585) |
| 官方页面 | [Q&A 13366](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=13366&request_locale=ja) |
| 改动的文件 | c91677585.lua |

## 官方裁定

官方：适用了自身①（这个回合同1次战斗阶段中可以攻击2次）的我我我侍进行第1次攻击之后，可以以它为对象发动毅飞冲天挑战；这时它在这次战斗阶段只能再攻击1次（合计2次，不会变成可以攻击3次），而且那次攻击适用毅飞冲天挑战的『这个效果让那只怪兽攻击的场合，直到伤害步骤结束时对方不能把魔法·陷阱·怪兽的效果发动』。我我我侍第2次攻击之后，就不能再以它为对象发动毅飞冲天挑战。

## 现状（修前）

修前引擎（sim-latest）：我我我侍发动①（取除兵主部作代价，以自己为对象）后进入战斗阶段直接攻击1次（对方 LP 8000→6100），伤害步骤结束后的战斗时点只给我我我侍再攻击和推进阶段的选项，不给毅飞冲天挑战的发动（探测 absent）；不发动①的对照局 13366_control 在同一时点给出发动（present）。按真实对局历史做的对照局（第1回合从手卡盖放毅飞冲天挑战，第3回合使用）同样在第1次攻击后找不到这个发动（NOT_REPLAYED，第9步 not_found）。所以官方后两点（合计只能攻击2次、那次攻击时对方不能发动效果）在修前根本走不到。第2次攻击后不给发动（13366-b）这一点修前就和官方一致。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa13366_before.yrp](qa13366_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c91677585.lua 第17-20行的对象过滤 c91677585.filter，第19行写成 `c:GetBattledGroupCount()==1 and c:GetEffectCount(EFFECT_EXTRA_ATTACK)==0`。(1) `GetEffectCount(EFFECT_EXTRA_ATTACK)==0` 把身上已有任何『可以多攻击』效果的怪兽排除；我我我侍①处理时给对象登记的正是 EFFECT_EXTRA_ATTACK（c91499077.lua 第49行），所以第1次攻击后它不能成为对象，和官方『可以发动』相反。(2) 同一行的 `GetBattledGroupCount()==1` 被当成『只攻击过1次』，但核心里『战斗过的卡』是按对手 fieldid 去重的表（src/core/card.cpp 第134行 attacker_map::addcard，直接攻击都记在同一个键 0 下；Lua 接口 src/core/libcard.cpp 第1658行返回表的大小），两次直接攻击或两次打同一只怪兽后仍是1，所以只删掉 EXTRA_ATTACK 判断会让第2次攻击后也能发动（13366-b 会变错）。核心对多个 EFFECT_EXTRA_ATTACK 取最大值、不叠加（src/core/field.cpp 第2434-2441行），所以允许以已能攻击2次的怪兽为对象后，它仍合计只能攻击2次。修法：对象条件改为 `c:IsFaceup() and c:IsType(TYPE_XYZ) and c:GetBattledGroupCount()>0 and c:GetAttackAnnouncedCount()==1`——保留原来『战斗过』的要求，『只攻击过1次』改用攻击宣言次数（src/core/processor.cpp 第2687行每次新的攻击宣言加1，巻き戻し后重选对象不加；它和战斗过的卡表在回合开始、第2次战斗阶段开始时一起清零，第3710-3715、3922-3927行），去掉 EXTRA_ATTACK 排除。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c91677585.lua
+++ b/script/c91677585.lua
@@ -15,8 +15,10 @@
 	return Duel.GetTurnPlayer()==tp and (Duel.GetCurrentPhase()>=PHASE_BATTLE_START and Duel.GetCurrentPhase()<=PHASE_BATTLE)
 end
 function c91677585.filter(c)
+	--has battled and declared exactly 1 attack; a monster that can already attack twice may be targeted
+	--(EFFECT_EXTRA_ATTACK values do not stack, so it still cannot attack 3 times)
 	return c:IsFaceup() and c:IsType(TYPE_XYZ)
-		and c:GetBattledGroupCount()==1 and c:GetEffectCount(EFFECT_EXTRA_ATTACK)==0
+		and c:GetBattledGroupCount()>0 and c:GetAttackAnnouncedCount()==1
 end
 function c91677585.target(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 	if chkc then return chkc:IsLocation(LOCATION_MZONE) and chkc:IsControler(tp) and c91677585.filter(chkc) end
```

## 修后

- 录像：[qa13366_after.yrp](qa13366_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
