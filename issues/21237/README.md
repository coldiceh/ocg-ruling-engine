# Q&A 21237

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 水精鳞-深渊海仙女(71133680)、冰沙怪(84650463) |
| 官方页面 | [Q&A 21237](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=21237&request_locale=ja) |
| 改动的文件 | c71133680.lua |

## 官方裁定

深渊海仙女①处理时不能选原本攻守都是0的怪兽破坏；但如果因为连锁的卡处理后，对象以外的自己手卡·场上水属性怪兽只剩原本攻守都是0的怪兽，就破坏那只0/0怪兽完成处理。

## 现状（修前）

对方用雷破连锁破坏水之舞女后，处理时只剩冰沙怪(0/0)，引擎根本不给选择，什么都没破坏，冰沙怪留在场上。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa21237-c_before.yrp](qa21237-c_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c71133680.lua：第39-41行 desfilter 要求原本攻击力或原本守备力>0，第52行 atkop 处理时的 Duel.SelectMatchingCard 也用同一个 desfilter，没有“只剩0/0时就从0/0里选”的退路，所以候选为空、什么也不破坏。发动时的检查（第37行 atkfilter 调 desfilter，只有0/0时不能发动）本身是对的，没动。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c71133680.lua
+++ b/script/c71133680.lua
@@ -36,8 +36,8 @@
 	return c:IsFaceup() and c:IsAttribute(ATTRIBUTE_WATER)
 		and Duel.IsExistingMatchingCard(c71133680.desfilter,tp,LOCATION_MZONE+LOCATION_HAND,0,1,Group.FromCards(c,e:GetHandler()))
 end
-function c71133680.desfilter(c)
-	return c:IsAttribute(ATTRIBUTE_WATER) and (c:GetBaseAttack()>0 or c:GetBaseDefense()>0)
+function c71133680.desfilter(c,zero)
+	return c:IsAttribute(ATTRIBUTE_WATER) and (zero or c:GetBaseAttack()>0 or c:GetBaseDefense()>0)
 end
 function c71133680.atktg(e,tp,eg,ep,ev,re,r,rp,chk,chkc)
 	if chkc then return chkc:IsControler(tp) and chkc:IsLocation(LOCATION_MZONE) and c71133680.atkfilter(chkc,e,tp) end
@@ -48,8 +48,10 @@
 end
 function c71133680.atkop(e,tp,eg,ep,ev,re,r,rp)
 	local tc=Duel.GetFirstTarget()
+	--if only monsters whose original ATK/DEF are both 0 remain, one of them is destroyed
+	local zero=not Duel.IsExistingMatchingCard(c71133680.desfilter,tp,LOCATION_MZONE+LOCATION_HAND,0,1,tc)
 	Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_DESTROY)
-	local dc=Duel.SelectMatchingCard(tp,c71133680.desfilter,tp,LOCATION_MZONE+LOCATION_HAND,0,1,1,tc):GetFirst()
+	local dc=Duel.SelectMatchingCard(tp,c71133680.desfilter,tp,LOCATION_MZONE+LOCATION_HAND,0,1,1,tc,zero):GetFirst()
 	if dc and Duel.Destroy(dc,REASON_EFFECT)~=0 then
 		if tc:IsFacedown() or not tc:IsRelateToEffect(e) then return end
 		local atk=dc:GetBaseAttack()
```

## 修后

- 录像：[qa21237-c_after.yrp](qa21237-c_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
