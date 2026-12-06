# Q&A 20436

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 常暗的契约书(9030160)、古代的机械混沌巨人(51788412)、DD 魔导贤者 开普勒(11609969)、DD 魔导贤者 伽利莱(74605254) |
| 官方页面 | [Q&A 20436](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=20436&request_locale=ja) |
| 改动的文件 | c9030160.lua |

## 官方裁定

常暗的契约书①不算怪兽受到的效果，所以即使是不受魔法·陷阱效果影响的古代的机械混沌巨人，对方也不能把它作为魔法·陷阱效果的对象、上级召唤的解放，也不能作为融合·同调·超量召唤的素材。

## 现状（修前）

修前引擎只有“不能成为魔法·陷阱效果的对象”对巨人生效（20436 是 PASS），其余限制对巨人全部失效：对方可以解放巨人上级召唤5星的战神 奥利安(20436-b)，可以用手卡电子龙＋场上巨人发动融合（嵌合超载龙）(20436-c)，可以用两只巨人超量召唤古斯塔夫最大炮(20436-d)。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa20436-b_before.yrp](qa20436-b_before.yrp)、[qa20436-c_before.yrp](qa20436-c_before.yrp)、[qa20436-d_before.yrp](qa20436-d_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)

这道题问的是能不能选这些操作，录像回放里看不到菜单，所以视频是用同一个客户端的残局模式点出来的：修前菜单里有解放巨人上级召唤、发动融合、超量召唤古斯塔夫最大炮，修后没有。另外修前还能看到：融合能发动，但处理时没有融合召唤，直接送去墓地。

## 原因

单卡脚本 script/c9030160.lua 第23行：“不能作上级召唤的解放”e3 的 SetProperty 只有 EFFECT_FLAG_SET_AVAILABLE，没有像第13行“不能成为对象”e2 那样带 EFFECT_FLAG_IGNORE_IMMUNE；第28–37行的 e5/e6/e7（不能作融合/同调/超量素材）都是 e3:Clone()，一并缺这个标志。核心对场地效果按免疫过滤：src/core/card.cpp 第2604–2606行 default_aura_filter 要求 c->is_affect_by_effect(peffect)，第3641–3649行 is_affect_by_effect 在效果没有 EFFECT_FLAG_IGNORE_IMMUNE 时调用 effect::is_immuned（src/core/effect.cpp 第573行）；巨人的免疫（script/c51788412.lua 第17行 EFFECT_IMMUNE_EFFECT，第43–44行 efilter 为 te:IsActiveType(TYPE_SPELL+TYPE_TRAP)）因此把契约书这四个场地效果过滤掉，card.cpp 第3779行 is_releasable_by_summon、第4077/4106/4133行 is_can_be_fusion/synchro/xyz_material 都查不到限制。脚本库里同类“不能解放/不能作素材”的规则性限制通行写法就是 EFFECT_FLAG_SET_AVAILABLE+EFFECT_FLAG_IGNORE_IMMUNE（例如皇帝斗技场 script/c35059553.lua 第23行）。修法：e3 的属性加上 EFFECT_FLAG_IGNORE_IMMUNE，克隆出的 e5/e6/e7 自动继承；核心里这个标志只在 is_affect_by_effect（card.cpp 第3644行）用到，不会影响别的判定。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c9030160.lua
+++ b/script/c9030160.lua
@@ -20,7 +20,7 @@
 	e3:SetType(EFFECT_TYPE_FIELD)
 	e3:SetRange(LOCATION_SZONE)
 	e3:SetCode(EFFECT_UNRELEASABLE_SUM)
-	e3:SetProperty(EFFECT_FLAG_SET_AVAILABLE)
+	e3:SetProperty(EFFECT_FLAG_IGNORE_IMMUNE+EFFECT_FLAG_SET_AVAILABLE)
 	e3:SetTargetRange(LOCATION_MZONE,LOCATION_MZONE)
 	e3:SetCondition(c9030160.condition)
 	e3:SetValue(c9030160.sumlimit)
```

## 修后

- 录像：[qa20436-b_after.yrp](qa20436-b_after.yrp)、[qa20436-c_after.yrp](qa20436-c_after.yrp)、[qa20436-d_after.yrp](qa20436-d_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
