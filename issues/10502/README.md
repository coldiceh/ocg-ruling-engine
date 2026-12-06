# Q&A 10502

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 六武众-矢一(64398890)、技能抽取(82732705) |
| 官方页面 | [Q&A 10502](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=10502&request_locale=ja) |
| 改动的文件 | c64398890.lua |

## 官方裁定

不能攻击宣言。六武众-矢一发动“破坏盖放的魔陷”效果的回合，不管对方是连锁这个效果的发动来发动技能抽取把效果无效（10502），还是等矢一的效果处理完、适用之后才发动技能抽取把效果无效（10502-b），这回合矢一都不能攻击宣言。

## 现状（修前）

以下错误见于上游原版。锁定的萌卡正式服原版在相同局面已禁止矢一攻击。

10502：矢一发动效果（代价里给自己登记“本回合不能攻击宣言”），对方连锁发动技能抽取，处理后矢一被无效，进入战斗阶段时引擎照样给矢一“攻击”选项；修前录像里矢一真的直接攻击，对方 LP 7000→5700。10502-b：矢一的效果处理完、破坏了对方盖放的旋风之后，对方在主要阶段1结束时发动技能抽取，矢一被无效，同样可以攻击宣言，录像里也真的直接攻击打掉 1300。不发动技能抽取时引擎能正确禁止攻击（10502_control）。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa10502-b_before.yrp](qa10502-b_before.yrp)、[qa10502_before.yrp](qa10502_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c64398890.lua 第 38 行（descost）：“这个效果发动的回合这张卡不能攻击宣言”是登记在矢一自己身上的单体效果 EFFECT_CANNOT_ATTACK_ANNOUNCE，只带 EFFECT_FLAG_OATH，没有 EFFECT_FLAG_CANNOT_DISABLE。内核 src/core/effect.cpp 第 76 行（effect::is_available）规定：持有者和所在卡相同的单体效果，只要没有 CANNOT_DISABLE、而这张卡处于 STATUS_DISABLED，就当作不可用。技能抽取让矢一变成“效果无效”，这条攻击限制也跟着失效，于是矢一又能攻击。按官方裁定这是誓约性质的限制，不随矢一的效果被无效而消失。内核这条规则本身没错，同仓库同类限制的 ヴェノム・スネーク(73899015)、ヴェノム・ボア(9284723)、超伝導恐獣(85520851) 都写成 EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_OATH，矢一漏了这个 flag。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c64398890.lua
+++ b/script/c64398890.lua
@@ -35,7 +35,7 @@
 	e1:SetType(EFFECT_TYPE_SINGLE)
 	e1:SetCode(EFFECT_CANNOT_ATTACK_ANNOUNCE)
 	e1:SetReset(RESET_EVENT+RESETS_STANDARD+RESET_PHASE+PHASE_END)
-	e1:SetProperty(EFFECT_FLAG_OATH)
+	e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_OATH)
 	e:GetHandler():RegisterEffect(e1)
 end
 function c64398890.desfilter(c)
```

## 修后

- 录像：[qa10502-b_after.yrp](qa10502-b_after.yrp)、[qa10502_after.yrp](qa10502_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
