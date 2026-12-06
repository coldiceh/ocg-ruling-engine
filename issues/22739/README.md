# Q&A 22739

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 海晶少女 妙晶心(94207108)、海晶少女 石狗公(5524387) |
| 官方页面 | [Q&A 22739](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22739&request_locale=ja) |
| 改动的文件 | c94207108.lua |

## 官方裁定

妙晶心①把装备着的石狗公特殊召唤后，就算妙晶心在结束阶段之前已经不在场上，特殊召唤出来的石狗公身上仍然适用着“这个效果特殊召唤的怪兽在结束阶段当作装备卡给这张卡装备”这个效果。这时结束阶段装备的处理没法进行，石狗公改为送去墓地。

## 现状（修前）

修前引擎（sim-latest）三个子场景结果一样：伤害计算时妙晶心①真的发动并结算，石狗公从魔陷区特殊召唤到怪兽区；战斗阶段结束时对方让妙晶心离场（22739 用雷破破坏，-b 用强制脱出装置弹回额外卡组，-c 用骑士魔防阵除外）。进入结束阶段后什么都没发生，石狗公一直留在怪兽区（第2回合还在 1 号格），墓地里没有它。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa22739-b_before.yrp](qa22739-b_before.yrp)、[qa22739-c_before.yrp](qa22739-c_before.yrp)、[qa22739_before.yrp](qa22739_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c94207108.lua。①的处理 spop1 在第52–54行给妙晶心和特殊召唤的怪兽各记一个标记（标记值是妙晶心的 FieldID，离场就清掉），第55–64行注册结束阶段的延迟效果（第62–63行：条件 eqcon、处理 eqop）。eqcon（第82–91行）第86行要求妙晶心的标记和特殊召唤的怪兽的标记都还在，只要一个不在，就在第87行 e:Reset() 并返回 false。所以妙晶心一离场，延迟效果直接被删掉，eqop（第92行起，第96行 Duel.Equip）根本不执行；就算执行，Duel.Equip 因装备对象不在怪兽区而失败，也只是 return，不会把怪兽送墓。脚本把“妙晶心离场”和“特殊召唤的怪兽离场”当成同一种情况（效果作废）处理，但官方裁定里只有后者会让效果不再适用；前者效果照样适用，装备不了就把怪兽送去墓地。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c94207108.lua
+++ b/script/c94207108.lua
@@ -83,7 +83,7 @@
 	return
 		function (e,tp,eg,ep,ev,re,r,rp)
 			local tc=e:GetLabelObject()
-			if mc:GetFlagEffectLabel(94207108)~=e:GetLabel() or tc:GetFlagEffectLabel(94207108)~=e:GetLabel() then
+			if tc:GetFlagEffectLabel(94207108)~=e:GetLabel() then
 				e:Reset()
 				return false
 			else return true end
@@ -93,6 +93,12 @@
 	return
 		function (e,tp,eg,ep,ev,re,r,rp)
 			local tc=e:GetLabelObject()
+			if mc:GetFlagEffectLabel(94207108)~=e:GetLabel() then
+				--this card left the field: the summoned monster cannot be equipped and is sent to the GY
+				Duel.SendtoGrave(tc,REASON_RULE)
+				e:Reset()
+				return
+			end
 			if not Duel.Equip(tp,tc,mc) then return end
 			local e1=Effect.CreateEffect(mc)
 			e1:SetType(EFFECT_TYPE_SINGLE)
```

## 修后

- 录像：[qa22739-b_after.yrp](qa22739-b_after.yrp)、[qa22739-c_after.yrp](qa22739-c_after.yrp)、[qa22739_after.yrp](qa22739_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
