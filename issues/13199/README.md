# Q&A 13199

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 超巨大空中宫殿 钟声协和号(3814632)、洗脑解除(94739788) |
| 官方页面 | [Q&A 13199](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=13199&request_locale=ja) |
| 改动的文件 | c3814632.lua |

## 官方裁定

官方：钟声协和号的效果以对方控制、原本属于自己的怪兽为对象发动，对方连锁洗脑解除使控制权回到自己时，处理时不破坏那只怪兽、不给伤害；发动后本回合不能攻击的限制照常适用。

## 现状（修前）

修前：强制转移把精灵剑士交给对方后，钟声协和号以它为对象，对方连锁洗脑解除收回控制权；原版处理时仍破坏精灵剑士并给对方 1000 伤害。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa13199_before.yrp](qa13199_before.yrp)（配套的局面脚本是同名 .lua）
- [视频](before.mp4) · [动图](before.gif)



## 原因

怪兽区之间的控制权变更不会切断对象关系，脚本只检查 IsRelateToEffect。补丁加 tc:IsControler(1-tp)，和卡文"那张对方的卡"一致；"不能攻击"在代价里登记，不受影响。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c3814632.lua
+++ b/c3814632.lua
@@ -37,7 +37,7 @@
 end
 function c3814632.operation(e,tp,eg,ep,ev,re,r,rp)
 	local tc=Duel.GetFirstTarget()
-	if tc:IsRelateToEffect(e) then
+	if tc:IsRelateToEffect(e) and tc:IsControler(1-tp) then
 		if Duel.Destroy(tc,REASON_EFFECT)~=0 then
 			Duel.Damage(1-tp,1000,REASON_EFFECT)
 		end
```

## 修后

- 录像：[qa13199_after.yrp](qa13199_after.yrp)
- [视频](after.mp4) · [动图](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。

## 客户端录屏

洗脑解除后，修前钟声协和号仍破坏精灵剑士，对方降到 7000 LP。修后精灵剑士留场，对方保持 8000 LP。完整视频可分别看修前 13–16 秒和修后 10–13 秒。

| [修前视频](before.mp4) | [修后视频](after.mp4) |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)
