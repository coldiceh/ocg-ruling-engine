# Q&A 11348

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 被封印的艾克佐迪亚(33396948)、被封印者的左足(44519536) |
| 官方页面 | [Q&A 11348](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=11348&request_locale=ja) |
| 改动的文件 | c33396948.lua |

## 官方裁定

后攻玩家最初5张起手里凑齐艾克佐迪亚等5种时：在先攻玩家第1回合抽卡阶段开始时，不推进阶段，当即判后攻玩家胜利。双方最初5张起手都凑齐时：同样在先攻玩家第1回合抽卡阶段开始时，当即判平局。

## 现状（修前）

11348（只有后攻P1凑齐）：引擎发完双方起手后、第1回合开始之前（log_info turn=0，还没有NEW_TURN）就给P0确认P1手卡并判P1胜：胜者对，时点错，对局根本没进入第1回合。11348-b（双方都凑齐）：先攻P0的5张起手一发完，P0手里的艾克佐迪亚效果立刻处理，这时P1还没有手卡，于是判P0胜（winner=0），P1的起手根本没发（P1卡组还是8张）；官方是平局。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa11348-b_before.yrp](qa11348-b_before.yrp)、[qa11348_before.yrp](qa11348_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

卡片脚本 script/c33396948.lua 第3–10行：胜利效果只有 e1（FIELD+CONTINUOUS，EVENT_TO_HAND，范围手卡），没有条件，也没有对局开始时的检查。起手由核心 ocgapi.cpp start_duel 第98–101行作为两次规则抽卡依次排队（先0号玩家、后1号玩家）；operations.cpp field::draw 第430–438行每次都发 EVENT_TO_HAND 并 process_instant_event；processor.cpp 第1852–1861行不在连锁/永续处理中时持续效果直接入列，第1946–1953行加 PROCESSOR_SOLVE_CONTINUOUS，排在后攻方发牌之前执行；solve_continuous 第4363行 adjust_all → adjust_step 第4872–4877行写出 MSG_WIN。所以艾克佐迪亚在第1回合开始前（turn 0）就判胜负，先攻方凑齐时后攻方还没手卡，平局变成先攻胜。修法（只改这张卡的脚本）：e1 加条件 Duel.GetTurnCount()>0（发起手时不判）；新增 e2＝e1 的复制、代码 EVENT_PREDRAW、条件 Duel.GetTurnCount()==1，在第1回合抽卡阶段开始时（processor.cpp 第3792–3794行：MSG_NEW_PHASE 之后立即发 EVENT_PREDRAW，此时没有任何连锁窗口，先攻第1回合也不抽卡）用原 operation 检查双方手卡：一方凑齐判该方胜，双方凑齐 Duel.Win(PLAYER_NONE) 平局。没用 EVENT_PHASE_START+PHASE_DRAW，因为它在第3776行、MSG_NEW_PHASE 之前发出，客户端看来还没进入抽卡阶段。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c33396948.lua
+++ b/script/c33396948.lua
@@ -6,8 +6,20 @@
 	e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE+EFFECT_FLAG_UNCOPYABLE+EFFECT_FLAG_DELAY)
 	e1:SetCode(EVENT_TO_HAND)
 	e1:SetRange(LOCATION_HAND)
+	e1:SetCondition(c33396948.wincon)
 	e1:SetOperation(c33396948.operation)
 	c:RegisterEffect(e1)
+	--opening hands: checked at the start of the first turn's Draw Phase, after both hands are dealt
+	local e2=e1:Clone()
+	e2:SetCode(EVENT_PREDRAW)
+	e2:SetCondition(c33396948.startcon)
+	c:RegisterEffect(e2)
+end
+function c33396948.wincon(e,tp,eg,ep,ev,re,r,rp)
+	return Duel.GetTurnCount()>0
+end
+function c33396948.startcon(e,tp,eg,ep,ev,re,r,rp)
+	return Duel.GetTurnCount()==1
 end
 function c33396948.filter(c)
 	return c:IsCode(8124921,44519536,70903634,7902349,33396948)
```

## 修后

- 录像：[qa11348-b_after.yrp](qa11348-b_after.yrp)、[qa11348_after.yrp](qa11348_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
