# Q&A 21783

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 恶之卡组破坏病毒(85555787)、黯黑之魔王 迪亚波罗斯(50383626) |
| 官方页面 | [Q&A 21783](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21783&request_locale=ja) |
| 改动的文件 | c85555787.lua |

## 官方裁定

官方：对方手卡0张、卡组5张（合计不到6张）时，自己照样能解放攻击力3000的「黯黑之魔王 迪亚波罗斯」发动「恶之卡组破坏病毒」。处理时本来要对方选6张破坏，张数不够就尽可能选：本题对方把卡组剩下的5张全部破坏送去墓地。

## 现状（修前）

修前（sim-latest）：同样局面（自己场上只有迪亚波罗斯、盖着病毒，对方手卡0、卡组5张），自己主要阶段1的空闲菜单里根本没有这张陷阱的发动选项（probe 结果 absent），对局里没法发动，只能直接进结束阶段。另放一只攻击力1200的暗属性怪兽（第13人的埋葬者）时陷阱能发动，但解放候选只有1200那只，迪亚波罗斯不在候选里；只能解放1200那只，对方只破坏2张。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa21783_before.yrp](qa21783_before.yrp)、[qa21783_c2_before.yrp](qa21783_c2_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c85555787.lua 的 target 函数：第22行先数对方手卡·卡组张数 dc，第23行把可解放怪兽的攻击力上限设成 matk=math.min(3000,dc*500)；第27行发动检查 CheckReleaseGroup、第29行 SelectReleaseGroup 都把 matk 传给第14–15行的 costfilter（IsAttackBelow(matk)）。对方只有5张时上限变成2500，攻击力3000的迪亚波罗斯被过滤掉。脚本把“攻击力每500破坏1张”当成要求对方张数够，但官方裁定是张数不够照样能解放发动、处理时尽可能选。修法：costfilter 固定用卡文的“攻击力3000以下”，不再按张数压低上限；保留原来“对方手卡·卡组至少1张”才能发动的条件。处理时“尽可能选”不用改：核心 src/core/playerop.cpp 第247–250行 select_card 会把 max 压到候选张数、min 压到 max，对方必须选满5张。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c85555787.lua
+++ b/script/c85555787.lua
@@ -11,22 +11,21 @@
 	e1:SetOperation(c85555787.activate)
 	c:RegisterEffect(e1)
 end
-function c85555787.costfilter(c,matk)
-	return c:IsAttribute(ATTRIBUTE_DARK) and c:IsAttackBelow(matk)
+function c85555787.costfilter(c)
+	return c:IsAttribute(ATTRIBUTE_DARK) and c:IsAttackBelow(3000)
 end
 function c85555787.cost(e,tp,eg,ep,ev,re,r,rp,chk)
 	e:SetLabel(100)
 	return true
 end
 function c85555787.target(e,tp,eg,ep,ev,re,r,rp,chk)
-	local dc=Duel.GetFieldGroupCount(tp,0,LOCATION_HAND+LOCATION_DECK)
-	local matk=math.min(3000,dc*500)
 	if chk==0 then
 		if e:GetLabel()~=100 then return false end
 		e:SetLabel(0)
-		return matk>0 and Duel.CheckReleaseGroup(tp,c85555787.costfilter,1,nil,matk)
+		return Duel.GetFieldGroupCount(tp,0,LOCATION_HAND+LOCATION_DECK)>0
+			and Duel.CheckReleaseGroup(tp,c85555787.costfilter,1,nil)
 	end
-	local g=Duel.SelectReleaseGroup(tp,c85555787.costfilter,1,1,nil,matk)
+	local g=Duel.SelectReleaseGroup(tp,c85555787.costfilter,1,1,nil)
 	local atk=g:GetFirst():GetAttack()
 	e:SetLabel(atk)
 	Duel.Release(g,REASON_COST)
```

## 修后

- 录像：[qa21783_after.yrp](qa21783_after.yrp)、[qa21783_c2_after.yrp](qa21783_c2_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
