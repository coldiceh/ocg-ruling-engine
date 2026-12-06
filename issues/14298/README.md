# Q&A 14298

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | DNA改造手术(74701381)、异色眼灵摆龙(16178681)、融合(24094653)、秘术眼灵摆龙(1516510) |
| 官方页面 | [Q&A 14298](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=14298&request_locale=ja) |
| 改动的文件 | c1516510.lua |

## 官方裁定

DNA改造手术让场上的异色眼灵摆龙被当作魔法师族，这时发动融合，把它和手卡的异色眼灵摆龙作为素材融合召唤秘术眼灵摆龙，结果就是用2只异色眼灵摆龙做了融合素材。秘术眼的①是按「异色眼灵摆龙以外的融合素材怪兽」的原本等级得到效果，这种情况没有这样的素材，所以什么效果都得不到，只能进行通常的1次攻击。

## 现状（修前）

修前引擎把被当作魔法师族的那只异色眼灵摆龙当成「异色眼以外的素材」，取它的原本等级7，给了「5星以上：同1次战斗阶段中最多3次向怪兽攻击」。秘术眼第1次攻击把魔物狩人战斗破坏后，第11步仍提供秘术眼的攻击宣言；修前录像里真的又攻击了2次，兵主部、机关炮装甲车也被战斗破坏，对方3只怪兽全灭，LP 8000→3600。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa14298_before.yrp](qa14298_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

卡片脚本 script/c1516510.lua 的 valcheck（第60-86行）。第65行 lg1 = 卡名是异色眼灵摆龙或能当融合代替的素材；两只素材都满足（lg1 数量为2）时，第66行 lg2 只按魔法师族筛选，第68-70行直接取其中原本等级最高的作为「另一只素材」的等级，没有排除本身卡名就是「异色眼灵摆龙」的素材。DNA改造手术把场上那只异色眼变成魔法师族后，它被当成「异色眼以外的素材」，等级7>4 → flag 0x2，召唤成功时（operation 第26-40行）登记 EFFECT_EXTRA_ATTACK_MONSTER 值2。修法：新增 lvfilter2（魔法师族且卡名不是异色眼灵摆龙），这个分支只从满足它的素材里取等级，一只都没有时等级为0、不得到效果；原来 lg2 为空时 lg2:GetFirst() 为 nil 也会报错，一并避免。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c1516510.lua
+++ b/script/c1516510.lua
@@ -54,6 +54,9 @@
 function c1516510.lvfilter(c,fc)
 	return c:IsCode(16178681) or c:CheckFusionSubstitute(fc)
 end
+function c1516510.lvfilter2(c)
+	return c:IsRace(RACE_SPELLCASTER) and not c:IsCode(16178681)
+end
 function c1516510.imfilter(c)
 	return c:IsLocation(LOCATION_MZONE) and c:IsSummonType(SUMMON_TYPE_PENDULUM)
 end
@@ -63,11 +66,12 @@
 	if g:GetCount()==2 then
 		local lv=0
 		local lg1=g:Filter(c1516510.lvfilter,nil,c)
-		local lg2=g:Filter(Card.IsRace,nil,RACE_SPELLCASTER)
+		--a material named "Odd-Eyes Pendulum Dragon" is never the other material
+		local lg2=g:Filter(c1516510.lvfilter2,nil)
 		if lg1:GetCount()==2 then
-			lv=lg2:GetFirst():GetOriginalLevel()
-			local lc=lg2:GetNext()
-			if lc then lv=math.max(lv,lc:GetOriginalLevel()) end
+			for lc in aux.Next(lg2) do
+				lv=math.max(lv,lc:GetOriginalLevel())
+			end
 		else
 			local lc=g:GetFirst()
 			if lc==lg1:GetFirst() then lc=g:GetNext() end
```

## 修后

- 录像：[qa14298_after.yrp](qa14298_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
