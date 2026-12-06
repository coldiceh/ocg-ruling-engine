# Q&A 16474

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 宏大木星(16255173)、沉默狼-卡鲁波狼犬(15947754) |
| 官方页面 | [Q&A 16474](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=16474&request_locale=ja) |
| 改动的文件 | c16255173.lua、c15947754.lua |

## 官方裁定

官方：兽带斗神“王者”轩辕十四用自身①把墓地的兽带斗神“百合”胃宿二当装备卡装备后，被技能抽取无效了效果，就不能再把怪兽当装备卡装备，百合被破坏，王者得到的效果也没了。一般原则：把装备魔法以外的卡当装备魔法卡、只能装备给自己的怪兽效果，装备后那只怪兽的效果被无效时，装备卡不能继续装备而被破坏，而且不算被效果破坏。官方列出的同样处理的卡里有宏大木星和沉默狼-卡鲁波狼犬。

## 现状（修前）

修前（原版）：宏大木星①把对方栗子球装备给自己后发动技能抽取，宏大木星显示[无效]、攻击力回到2500，但栗子球一直留在魔陷区装备着（推进到第4、5回合也还在；改用效果遮蒙者无效也一样）。卡鲁波狼犬①把卡组顶的第13人的埋葬者里侧装备后被技能抽取无效，装备卡也一直留着，狼犬还保留+500（1900）。录像场景里狼犬带着1900直接攻击，对方LP 8000→3600（官方应为4100）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa16474_before.yrp](qa16474_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

两张卡给装备卡登记『只能装备给这张卡』的 EFFECT_EQUIP_LIMIT 时只设了 EFFECT_FLAG_CANNOT_DISABLE、没有 EFFECT_FLAG_OWNER_RELATE：script/c16255173.lua 第58行、script/c15947754.lua 第44行。内核 effect.cpp 第74行（effect::is_available）：别的卡登记在这张卡上的单体效果（持有者≠被登记卡），只有带 OWNER_RELATE 且不带 CANNOT_DISABLE 时，才会在持有者被无效（STATUS_DISABLED）后失效；processor.cpp 第5007行（调整阶段第10步装备检查）在找不到接受当前装备对象的有效 EQUIP_LIMIT 时，以 REASON_RULE 破坏装备卡。原写法下这条限制永远有效，所以装备卡不会被破坏。（CANNOT_DISABLE 对这种不带 OWNER_RELATE、持有者≠被登记卡的效果本来就不起作用，真正缺的是 OWNER_RELATE。）官方名单其余42张都能随无效失效：39张用 OWNER_RELATE（如王者 c10604644.lua 第65行），3张（63487632、876330、52601736）在 value 函数里写 not c:IsDisabled()。补丁把两处 CANNOT_DISABLE 改成 OWNER_RELATE，和王者写法一致。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c16255173.lua
+++ b/script/c16255173.lua
@@ -55,7 +55,7 @@
 	local e2=Effect.CreateEffect(c)
 	e2:SetType(EFFECT_TYPE_SINGLE)
 	e2:SetCode(EFFECT_EQUIP_LIMIT)
-	e2:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
+	e2:SetProperty(EFFECT_FLAG_OWNER_RELATE)
 	e2:SetValue(c16255173.eqlimit)
 	e2:SetReset(RESET_EVENT+RESETS_STANDARD)
 	tc:RegisterEffect(e2)
--- a/script/c15947754.lua
+++ b/script/c15947754.lua
@@ -41,7 +41,7 @@
 		--equip limit
 		local e1=Effect.CreateEffect(c)
 		e1:SetType(EFFECT_TYPE_SINGLE)
-		e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
+		e1:SetProperty(EFFECT_FLAG_OWNER_RELATE)
 		e1:SetCode(EFFECT_EQUIP_LIMIT)
 		e1:SetReset(RESET_EVENT+RESETS_STANDARD)
 		e1:SetValue(s.eqlimit)
```

## 修后

- 录像：[qa16474_after.yrp](qa16474_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
