# Q&A 22593

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 命运视界(91407982) |
| 官方页面 | [Q&A 22593](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=22593&request_locale=ja) |
| 改动的文件 | c91407982.lua |

## 官方裁定

官方 22593：「命运视界」③处理后，第一次本来要受到战斗伤害的战斗，伤害变为 0，之后恢复正常。在那之前打到守备怪兽、本来就没有战斗伤害的战斗，不算这一次。

## 现状（修前）

修前：第一次战斗打的是守备怪兽、没有伤害，效果也被用掉了；到下一次真正要受伤害时不再变为 0。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa22593_before.yrp](qa22593_before.yrp)（配套的局面脚本是同名 .lua）
- [视频](before.mp4) · [动图](before.gif)



## 原因

命运视界脚本 c91407982.lua 用的是『这次伤害计算不受战斗伤害』，第一次伤害计算一结束就失效，不管那次有没有伤害。修法和上游未合并的 PR #2209 相同：第一次真的要受到战斗伤害时才把它变为 0，之后恢复。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c91407982.lua
+++ b/c91407982.lua
@@ -61,9 +61,18 @@
 function c91407982.damop(e,tp,eg,ep,ev,re,r,rp)
 	local e1=Effect.CreateEffect(e:GetHandler())
 	e1:SetType(EFFECT_TYPE_FIELD)
-	e1:SetCode(EFFECT_AVOID_BATTLE_DAMAGE)
+	e1:SetCode(EFFECT_CHANGE_DAMAGE)
 	e1:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
 	e1:SetTargetRange(1,0)
-	e1:SetReset(RESET_PHASE+PHASE_DAMAGE_CAL+PHASE_END)
+	e1:SetValue(c91407982.damval)
+	e1:SetReset(RESET_PHASE+PHASE_END)
 	Duel.RegisterEffect(e1,tp)
 end
+function c91407982.damval(e,re,val,r,rp,rc)
+	local c=e:GetHandler()
+	if bit.band(r,REASON_BATTLE)~=0 and c:GetFlagEffect(91407982)==0 then
+		c:RegisterFlagEffect(91407982,RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END,0,1)
+		return 0
+	end
+	return val
+end
```

## 修后

- 录像：[qa22593_after.yrp](qa22593_after.yrp)
- [视频](after.mp4) · [动图](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。

## 客户端录屏

第一次攻击守备怪兽，本来就没有伤害。比较后面两次攻击，修前最终剩 4000 LP，修后第一次本应受到的伤害变成 0，最终剩 5600 LP。完整视频可分别看修前 17–21 秒和修后 16–20 秒。

| [修前视频](before.mp4) | [修后视频](after.mp4) |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)
