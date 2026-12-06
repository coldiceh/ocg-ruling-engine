# Q&A 11248

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 双西格马大日(39987164)、正义盟军 灾亡虫(26593852) |
| 官方页面 | [Q&A 11248](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=11248&request_locale=ja) |
| 改动的文件 | c39987164.lua |

## 官方裁定

官方：结果取决于谁攻击。①装备着暗属性怪兽的双西格马大日攻击灾亡虫：伤害步骤开始时西格马为连锁1、灾亡虫为连锁2发动；先结算的灾亡虫效果把西格马破坏；之后结算西格马的效果时，西格马自身已不在场、它装备的怪兽也已不存在，所以不能破坏灾亡虫（只有西格马被破坏）。②灾亡虫攻击：灾亡虫连锁1、西格马连锁2；西格马先破坏灾亡虫，之后灾亡虫的效果照样破坏西格马（双方都被破坏）。本条修的是①。

## 现状（修前）

修前引擎：连锁顺序和官方一致（西格马连锁1、灾亡虫连锁2）；连锁2结算时西格马被破坏，装备着的栗子球因失去装备对象送墓；但连锁1结算时西格马的效果照样把灾亡虫破坏，结果双方都进了墓地。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa11248_before.yrp](qa11248_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c39987164.lua 第 77–82 行的 desop（伤害步骤开始时的破坏效果）只检查战斗对手 dt:IsRelateToBattle()，既不检查西格马自身是否还在场（c:IsRelateToEffect(e)），也不检查它是否仍装备着由这个效果装备、且与对手同属性的怪兽；所以西格马和装备卡都已离场后，效果仍会破坏对手。修法：desop 里补上这两项检查（工作区文件第 78、80–81 行），效果照常发动，结算时条件不满足就什么都不做。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c39987164.lua
+++ b/script/c39987164.lua
@@ -75,8 +75,10 @@
 	Duel.SetOperationInfo(0,CATEGORY_DESTROY,e:GetLabelObject(),1,0,0)
 end
 function c39987164.desop(e,tp,eg,ep,ev,re,r,rp)
+	local c=e:GetHandler()
 	local dt=e:GetLabelObject()
-	if dt:IsRelateToBattle() then
+	if c:IsRelateToEffect(e) and dt:IsRelateToBattle()
+		and c:GetEquipGroup():IsExists(c39987164.desfilter,1,nil,dt:GetAttribute()) then
 		Duel.Destroy(dt,REASON_EFFECT)
 	end
 end
```

## 修后

- 录像：[qa11248_after.yrp](qa11248_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
