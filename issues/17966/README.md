# Q&A 17966

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 大薰风骑士 翠玉(581014)、邪遗式人鱼风灵(76372778)、No.38 希望魁龙 银河巨神(63767246) |
| 官方页面 | [Q&A 17966](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=17966&request_locale=ja) |
| 改动的文件 | c63767246.lua |

## 官方裁定

官方：自己场上表侧表示的大薰风骑士 翠玉被对方邪遗式人鱼风灵战斗破坏，人鱼风灵在伤害计算后取除素材发动『破坏的那只怪兽不送去墓地回到持有者卡组』，伤害步骤结束时翠玉以里侧表示加入自己的额外卡组。像这样战斗破坏的超量怪兽因人鱼风灵的效果加入额外卡组时，不能发动 No.38 希望魁龙 银河巨神的③（『以自己场上1只超量怪兽为对象，攻击力上升被破坏的那只怪兽1只的原本攻击力』）。

## 现状（修前）

修前引擎：伤害步骤结束时翠玉已经里侧进入额外卡组，引擎仍用发动询问（effect_yn）把 No.38③ 提供给自己。修前录像里实际选择发动，以 No.38 自己为对象，结算后 No.38 攻击力 3000→4800（加上了翠玉的原本攻击力 1800）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa17966_before.yrp](qa17966_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c63767246.lua 第76–79行 atkfilter1（③ 的条件 atkcon 第80–86行用它筛选被破坏的怪兽）只检查破坏原因（战斗/效果）、现在是超量怪兽、原本攻击力>0、之前在自己怪兽区，没有检查那只怪兽被破坏后是否处于公开状态。人鱼风灵的 EFFECT_LEAVE_FIELD_REDIRECT 把翠玉改送卡组，内核 field.cpp move_card 把额外卡组怪兽转去额外卡组并设为 POS_FACEDOWN_DEFENSE（里侧、不公开），这张卡仍然通过筛选，所以③照样能发动。（官方回答只给结论没给理由；'里侧加入额外卡组后原本攻击力无法确认，所以不能发动'这个理由是推断，依据是题目特意写明『裏側表示で加わった』，以及同卡 Q&A 11244：在墓地时已经发动，之后它离开墓地，效果仍照常适用。）修正：在 atkfilter1 末尾加 c:IsFaceup()，只把被破坏后处于表侧（公开）状态的超量怪兽计入：墓地、表侧除外、灵摆超量表侧加入额外卡组仍然算；里侧加入额外卡组、里侧除外不算。只改了发动条件，结算部分 atkop 没动。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c63767246.lua
+++ b/script/c63767246.lua
@@ -76,6 +76,8 @@
 function c63767246.atkfilter1(c,tp)
 	return c:IsReason(REASON_BATTLE+REASON_EFFECT) and c:IsType(TYPE_XYZ) and c:GetBaseAttack()>0
 		and c:IsPreviousLocation(LOCATION_MZONE) and c:IsPreviousControler(tp)
+		--the destroyed monster's original ATK must be public (e.g. not face-down in the Extra Deck)
+		and c:IsFaceup()
 end
 function c63767246.atkcon(e,tp,eg,ep,ev,re,r,rp)
 	local g=eg:Filter(c63767246.atkfilter1,nil,tp)
```

## 修后

- 录像：[qa17966_after.yrp](qa17966_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
