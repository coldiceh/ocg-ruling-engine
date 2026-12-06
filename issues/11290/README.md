# Q&A 11290

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 物质猎鹰(1287123)、魔救之奇迹-巨龙晶石(9464441)、星尘龙(44508094) |
| 官方页面 | [Q&A 11290](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=11290&request_locale=ja) |
| 改动的文件 | c1287123.lua、c1287123.lua |

## 官方裁定

官方 11290：(A) 从手卡发动魔法·陷阱卡、或发动盖放的魔法·陷阱卡（卡的发动）时，对方连锁发动「魔救之奇迹-巨龙晶石」②（那个发动无效并破坏）为连锁2，连锁3不能发动「星尘龙」①：魔法·陷阱卡的发动被无效而破坏，不算在场上被破坏，所以巨龙晶石②不当作『破坏场上的卡的效果』。(B) 已经在魔法与陷阱区域表侧表示存在的魔法·陷阱卡发动效果（不伴随卡的发动）时，巨龙晶石②连锁把它无效并破坏，这时算在场上被破坏，连锁3可以发动星尘龙①。官方说下面这些卡在连锁3能否发动也同样处理：复仇死者·奇美拉①、机皇帝 神智∞-同调吸收③、电子化天使-美朱濡-②、物质猎鹰、纠罪巧-嗜蝎 Archaη.TAIL 怪兽效果②、邪恶★双子轻松通关第2个●。本次修的是物质猎鹰的(B)：自己已表侧存在的魔法·陷阱卡的效果发动被对方巨龙晶石②无效并破坏时，连锁3应能发动物质猎鹰（巨龙晶石是效果怪兽，这个效果破坏的是场上的魔法·陷阱卡，符合猎鹰『持有破坏场上魔法·陷阱卡效果的效果怪兽的效果发动时』）；(A) 那一支物质猎鹰仍然不能发动。

原文关键句：「(A)発動できません。」

## 现状（修前）

修前（原版 sim-latest；整合版的底子 sim-fixed-v2 也一样）：场景 1287123_effect 里，自己（P0）发动场地区表侧的「淘气仙星的灯光舞台」②（以对方盖放的强欲之瓶为对象）为连锁1，对方（P1）连锁发动巨龙晶石②为连锁2；自己连锁3的窗口（第3步，chain_links=2）只有盖放的强欲之瓶，没有物质猎鹰（手卡有2张可作代价）。放弃后灯光舞台被无效，从场地区破坏送墓（destroy, effect）。换成官方字面的『魔法与陷阱区域表侧的永续魔法』（自写 11290-b-cont：位置移动①的效果发动被巨龙晶石②无效，位置移动从魔陷区破坏送墓）也一样只给手卡的旋风，不给物质猎鹰。同一局面里星尘龙和名单里另外5张都被提供，只有物质猎鹰错。(A) 那一支（从手卡发动强欲之壶）原版也不给物质猎鹰，结果对，但原因是第22行一律排除，不是『卡的发动被无效不算场上破坏』。修前录像里自己在连锁3没有物质猎鹰可发动，只能放弃，巨龙晶石②照常把灯光舞台无效并破坏。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa11290_before.yrp](qa11290_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

物质猎鹰脚本 script/c1287123.lua 第22行（发动条件 c1287123.condition）：`if not re:IsActiveType(TYPE_MONSTER) or re:IsHasCategory(CATEGORY_NEGATE) then return false end`，被连锁的怪兽效果只要带 CATEGORY_NEGATE 分类就一律不让发动。巨龙晶石②（c9464441.lua 第56–62行 distg）登记了 CATEGORY_NEGATE，以及以被无效的那张卡为对象的 CATEGORY_DESTROY，所以不管被无效的是『卡的发动』(A) 还是『已表侧卡的效果发动』(B)，猎鹰都在这一行被挡掉，第23–24行『破坏对象里有场上的魔法·陷阱卡』的判断根本走不到。官方名单里另外6张（c44508094.lua 33–34、c13482075.lua 34–35、c30221870.lua 87–88、c78316184.lua 62–63、c81237046.lua 161–162、c34365442.lua 71–72）都是『带 NEGATE 分类、而且连锁 ev-1 的发动效果是 EFFECT_TYPE_ACTIVATE（卡的发动）』时才排除，正是官方(A)(B)的分界。整个脚本库里检查 IsHasCategory(CATEGORY_NEGATE) 的 13 个文件，只有 c1287123 是一律排除，其余 12 个都是这种写法。修法：第22行拆成两句：不是怪兽效果就返回 false；带 NEGATE 分类、而且 Duel.GetChainInfo(ev-1,CHAININFO_TRIGGERING_EFFECT) 是 EFFECT_TYPE_ACTIVATE 时返回 false（和其余6张逐字相同）。其余判断不变。只改这一张卡的脚本，没有改内核和通用函数；名单里其余6张没有这个问题，不用改。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c1287123.lua
+++ b/script/c1287123.lua
@@ -19,7 +19,9 @@
 end
 function c1287123.condition(e,tp,eg,ep,ev,re,r,rp)
 	if e:GetHandler():IsStatus(STATUS_BATTLE_DESTROYED) or not Duel.IsChainNegatable(ev) then return false end
-	if not re:IsActiveType(TYPE_MONSTER) or re:IsHasCategory(CATEGORY_NEGATE) then return false end
+	if not re:IsActiveType(TYPE_MONSTER) then return false end
+	if re:IsHasCategory(CATEGORY_NEGATE)
+		and Duel.GetChainInfo(ev-1,CHAININFO_TRIGGERING_EFFECT):IsHasType(EFFECT_TYPE_ACTIVATE) then return false end
 	local ex,tg,tc=Duel.GetOperationInfo(ev,CATEGORY_DESTROY)
 	return ex and tg~=nil and tc+tg:FilterCount(c1287123.filter,nil)-tg:GetCount()>0
 end
--- a/script/c1287123.lua
+++ b/script/c1287123.lua
@@ -19,7 +19,9 @@
 end
 function c1287123.condition(e,tp,eg,ep,ev,re,r,rp)
 	if e:GetHandler():IsStatus(STATUS_BATTLE_DESTROYED) or not Duel.IsChainNegatable(ev) then return false end
-	if not re:IsActiveType(TYPE_MONSTER) or re:IsHasCategory(CATEGORY_NEGATE) then return false end
+	if not re:IsActiveType(TYPE_MONSTER) then return false end
+	if re:IsHasCategory(CATEGORY_NEGATE)
+		and Duel.GetChainInfo(ev-1,CHAININFO_TRIGGERING_EFFECT):IsHasType(EFFECT_TYPE_ACTIVATE) then return false end
 	local ex,tg,tc=Duel.GetOperationInfo(ev,CATEGORY_DESTROY)
 	return ex and tg~=nil and tc+tg:FilterCount(c1287123.filter,nil)-tg:GetCount()>0
 end
```

## 修后

- 录像：[qa11290_after.yrp](qa11290_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
