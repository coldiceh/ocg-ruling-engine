# Q&A 12153

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 奥西里斯之天空龙(10000020)、真炎龙 白界龙(38811586) |
| 官方页面 | [Q&A 12153](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=12153&request_locale=ja) |
| 改动的文件 | c10000020.lua |

## 官方裁定

用白界龙②让奥西里斯之天空龙和对方怪兽同时特殊召唤时，奥西里斯④不发动：④要求奥西里斯已经在怪兽区域表侧表示存在，之后再有其他怪兽攻击表示召唤·特殊召唤才发动。

原文关键句：「発動しません。」

## 现状（修前）

修前引擎在白界龙②处理完后让奥西里斯④对同时特召到对方场上的攻击表示怪兽（填充卡魔物狩人）强制发动，攻击力1500下降2000变成0并把它破坏。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa12153_before.yrp](qa12153_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c10000020.lua：④的诱发效果 e8/e9（第54–65行，FIELD+TRIGGER_F，范围 MZONE，EVENT_SUMMON_SUCCESS/EVENT_SPSUMMON_SUCCESS）没有 SetCondition，atktg（第102–106行）只用 eg:IsExists(atkfilter,1,e:GetHandler(),1-tp) 把自己排除在计数之外，没有排除“奥西里斯自己就在这次召唤的 eg 里”（同时特召）的情况。核心 effect::is_activateable（src/core/effect.cpp 第244行起）对场上诱发不检查“事件发生前是否已在场”，这一点在本库里一律由脚本 condition 写 not eg:IsContains(e:GetHandler())（174 个脚本这样写，例如王虎 c83986578.lua 第22行、龙大神 c63737050.lua 第19行），奥西里斯漏了这一条。修法：给 e8 加 SetCondition(c10000020.atkcon)（e9 是 e8 的 Clone，一并继承），atkcon 返回 not eg:IsContains(e:GetHandler())。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c10000020.lua
+++ b/script/c10000020.lua
@@ -57,6 +57,7 @@
 	e8:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_TRIGGER_F)
 	e8:SetRange(LOCATION_MZONE)
 	e8:SetCode(EVENT_SUMMON_SUCCESS)
+	e8:SetCondition(c10000020.atkcon)
 	e8:SetTarget(c10000020.atktg)
 	e8:SetOperation(c10000020.atkop)
 	c:RegisterEffect(e8)
@@ -99,6 +100,9 @@
 function c10000020.atkfilter(c,tp)
 	return c:IsControler(tp) and c:IsPosition(POS_FACEUP_ATTACK)
 end
+function c10000020.atkcon(e,tp,eg,ep,ev,re,r,rp)
+	return not eg:IsContains(e:GetHandler())
+end
 function c10000020.atktg(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return eg:IsExists(c10000020.atkfilter,1,e:GetHandler(),1-tp) end
 	local g=eg:Filter(c10000020.atkfilter,e:GetHandler(),1-tp)
```

## 修后

- 录像：[qa12153_after.yrp](qa12153_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
