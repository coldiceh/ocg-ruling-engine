# Q&A 8588

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 宫廷的规矩(9995766)、超越死线(87046457) |
| 官方页面 | [Q&A 8588](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=8588&request_locale=ja) |
| 改动的文件 | c87046457.lua |

## 官方裁定

超越死线的『这张卡在发动后第2次的自己的结束阶段时破坏』不算“被效果破坏”。所以即使宫廷的规矩的②（宫廷的规矩以外的双方场上表侧永续陷阱不会被效果破坏）正在适用，超越死线发动后第2次自己的结束阶段照样被破坏。

## 现状（修前）

修前引擎：第1回合发动超越死线，第1回合结束阶段计数1；第3回合（发动后第2次自己的结束阶段）计数到2，脚本执行 Duel.Destroy(c,REASON_EFFECT)，被宫廷的规矩的“不会被效果破坏”挡住，没有任何移动，超越死线继续表侧表示留在魔陷区，第4回合仍在场。对照局（没有宫廷的规矩）第3回合结束阶段正常破坏。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa8588_before.yrp](qa8588_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c87046457.lua 的 desop（第51–59行）在第2次计数时用 Duel.Destroy(c,REASON_EFFECT)（第57行），把规则性的自坏当成效果破坏。内核 src/core/operations.cpp 的 field::destroy 第3477–3493行：破坏原因不含 REASON_RULE/REASON_COST 时会查 check_indestructable_by_effect，于是宫廷的规矩 script/c9995766.lua 第10–17行的 EFFECT_INDESTRUCTABLE_EFFECT（目标 infilter 第22–24行：宫廷的规矩以外的表侧永续陷阱）让这次破坏失败。官方说这个自坏不是效果破坏，应和同类“发动后第N次某阶段破坏”的卡一样用 REASON_RULE：光之护封剑 c72302403.lua 第60行、卡组封锁 c1149109.lua 第51行、噩梦之铁槛 c58775978.lua 第52行、大进化药 c84808313.lua 第55行都写 Duel.Destroy(c,REASON_RULE)。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c87046457.lua
+++ b/script/c87046457.lua
@@ -54,7 +54,7 @@
 	ct=ct+1
 	c:SetTurnCounter(ct)
 	if ct==2 then
-		Duel.Destroy(c,REASON_EFFECT)
+		Duel.Destroy(c,REASON_RULE)
 	end
 end
 function c87046457.filter(c,e,tp)
```

## 修后

- 录像：[qa8588_after.yrp](qa8588_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
