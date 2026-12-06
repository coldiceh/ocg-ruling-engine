# Q&A 21453

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 灵兽使 蕾拉(87118301)、精灵兽 火狮(86396750)、接触的G(87170768)、圣灵兽骑 火狮(86274272)、融合(24094653) |
| 官方页面 | [Q&A 21453](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21453&request_locale=ja) |
| 改动的文件 | procedure.lua |

## 官方裁定

特殊召唤「圣灵兽骑 火狮」时需要「灵兽使」怪兽＋「精灵兽」怪兽作为融合素材，但这种特殊召唤（把自己场上的上记卡除外的方法，不需要「融合」）不当作融合召唤。所以即使「接触的G」的②（控制者进行融合·同调·超量·连接召唤时，只能进行以这张卡为素材的召唤）正在适用，也能照常把蕾拉和火狮除外，从额外卡组特殊召唤「圣灵兽骑 火狮」。

## 现状（修前）

自己通常召唤后，对方发动接触的G①把它守备表示特殊召唤到自己场上；之后自己的空闲选项里没有「特殊召唤 圣灵兽骑 火狮」（接触的G到场前的第 0 步有；把接触的G换成普通怪兽的对照局 21453_control 也有）。在原引擎上按修后场景副本操作，第 4 步 spsummon 直接报 not_found。也就是说，引擎把接触的G②套用到了不是融合召唤的接触融合上，要求接触的G必须当素材，而接触的G不是「灵兽使」/「精灵兽」，所以判成不能特殊召唤。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa21453_before.yrp](qa21453_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/procedure.lua。圣灵兽骑火狮的接触融合手续 Auxiliary.ContactFusionCondition（procedure.lua:1705，第 1711 行）调用 c:CheckFusionMaterial(mg,nil,tp|0x200)。0x200 的意思是“不是融合召唤”（FConditionMix 第 912 行注释；内核 src/core/card.cpp:3013 也据此把召唤类型当作 SUMMON_TYPE_SPECIAL）。素材检查走 FConditionMix → FCheckMixGoal（procedure.lua:972）：第 974 行已经算出 not_fusion=chkfnf&(0x100|0x200)>0，但只用在调弦之魔术师检查上，第 976 行仍无条件执行 MustMaterialCheck(sg,tp,EFFECT_MUST_BE_FMATERIAL)。接触的G的②在脚本里注册成 EFFECT_MUST_BE_FMATERIAL（c87170768.lua:18-24），于是素材组{蕾拉,火狮}因为不含接触的G被判不合格，特召手续条件为假，选项消失。多素材版 FCheckMixRepGoalCheck（procedure.lua:1107，第 1110 行）也有同样的问题。修法：两处都改成只在 not_fusion 为假（真正的融合召唤）时做 must-material 检查。全库只有接触的G注册 EFFECT_MUST_BE_FMATERIAL，所以这个改动只影响接触的G在场时 0x100/0x200 这类“不是融合召唤”的素材检查。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/procedure.lua
+++ b/script/procedure.lua
@@ -973,7 +973,8 @@
 	local chkf=chkfnf&0xff
 	local not_fusion=chkfnf&(0x100|0x200)>0
 	if not not_fusion and sg:IsExists(Auxiliary.TuneMagicianCheckX,1,nil,sg,EFFECT_TUNE_MAGICIAN_F) then return false end
-	if not Auxiliary.MustMaterialCheck(sg,tp,EFFECT_MUST_BE_FMATERIAL) then return false end
+	--"must be used as Fusion Material" only restricts Fusion Summons
+	if not not_fusion and not Auxiliary.MustMaterialCheck(sg,tp,EFFECT_MUST_BE_FMATERIAL) then return false end
 	local g=Group.CreateGroup()
 	return sg:IsExists(Auxiliary.FCheckMix,1,nil,sg,g,fc,sub,...) and (chkf==PLAYER_NONE or Duel.GetLocationCountFromEx(tp,tp,sg,fc)>0)
 		and (not Auxiliary.FCheckAdditional or Auxiliary.FCheckAdditional(tp,sg,fc))
@@ -1107,7 +1108,8 @@
 function Auxiliary.FCheckMixRepGoalCheck(tp,sg,fc,chkfnf)
 	local not_fusion=chkfnf&(0x100|0x200)>0
 	if not not_fusion and sg:IsExists(Auxiliary.TuneMagicianCheckX,1,nil,sg,EFFECT_TUNE_MAGICIAN_F) then return false end
-	if not Auxiliary.MustMaterialCheck(sg,tp,EFFECT_MUST_BE_FMATERIAL) then return false end
+	--"must be used as Fusion Material" only restricts Fusion Summons
+	if not not_fusion and not Auxiliary.MustMaterialCheck(sg,tp,EFFECT_MUST_BE_FMATERIAL) then return false end
 	if Auxiliary.FGoalCheckAdditional and not Auxiliary.FGoalCheckAdditional(tp,sg,fc) then return false end
 	return true
 end
```

## 修后

- 录像：[qa21453_after.yrp](qa21453_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
