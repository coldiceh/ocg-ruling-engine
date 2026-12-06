# Q&A 14133

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 凭依解放(25704359)、谜之剑士 LV6(60482781) |
| 官方页面 | [Q&A 14133](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=14133&request_locale=ja) |
| 改动的文件 | c25704359.lua |

## 官方裁定

自己场上里侧守备表示的怪兽被对方谜之剑士 LV6的效果破坏时：如果它被送去墓地，凭依解放③（自己场上的怪兽被战斗·效果破坏的场合，从卡组特召1只原本属性和那只怪兽不同、守备力1500的魔法师族怪兽）可以发动；如果按谜之剑士 LV6“破坏的怪兽可以不送去墓地，放到对方卡组最上面”的处理被放到了卡组，凭依解放③不能发动。本子场景 14133-b 是后一种情况，官方结论是不能发动。

## 现状（修前）

修前引擎（sim-latest）：P1 的谜之剑士 LV6 攻击 P0 里侧守备的魔物狩人，伤害步骤开始时效果发动、处理，P1 选“是”，魔物狩人以“破坏+效果”的原因移到 P0 卡组最上面（墓地 0 张）。连锁处理完后，引擎在“伤害步骤开始时”问 P0 是否发动凭依解放的诱发效果（effect_yn，通用描述 221，探测记 present）；接受后凭依解放真的发动并结算，从卡组把风灵使 薇茵表侧攻击表示特殊召唤到 P0 怪兽区。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa14133-b_before.yrp](qa14133-b_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c25704359.lua 第49–52行 cfilter 只检查破坏原因（战斗/效果）、原本属性不为0、原本位置是怪兽区、原本控制者是自己，没有检查被破坏的怪兽现在是否处在公开的位置。第53–55行 spcon（第38行 e4:SetCondition）和第62行 sptg（求可用属性）都用这个 cfilter。谜之剑士 LV6 的 script/c60482781.lua 第33行用 Duel.Destroy(d,REASON_EFFECT,LOCATION_DECK) 把怪兽破坏后放到卡组；内核 src/core/operations.cpp 第217–224行保留卡组这个去向，src/core/field.cpp 第158行把进卡组的卡设成里侧（POS_FACEDOWN），operations.cpp 第4387行照常发出 EVENT_DESTROYED（它确实被破坏了，内核这样做没错）。于是这张已经在卡组里、原本属性无法确认的怪兽仍满足 cfilter，凭依解放③被当作可以发动，还按它的原本属性求出了可特召的属性。修法：cfilter 加 c:IsFaceup()，只认离场后处在公开状态的被破坏怪兽（墓地、表侧除外、表侧加入额外卡组；衍生物离场后保留原表示形式，不受影响），放进卡组、手卡、里侧额外卡组/里侧除外的不算。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c25704359.lua
+++ b/script/c25704359.lua
@@ -49,6 +49,7 @@
 function c25704359.cfilter(c,tp)
 	return c:IsReason(REASON_BATTLE+REASON_EFFECT) and c:GetOriginalAttribute()~=0
 		and c:IsPreviousLocation(LOCATION_MZONE) and c:IsPreviousControler(tp)
+		and c:IsFaceup()
 end
 function c25704359.spcon(e,tp,eg,ep,ev,re,r,rp)
 	return eg:IsExists(c25704359.cfilter,1,nil,tp) and e:GetHandler():IsStatus(STATUS_EFFECT_ENABLED)
```

## 修后

- 录像：[qa14133-b_after.yrp](qa14133-b_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
