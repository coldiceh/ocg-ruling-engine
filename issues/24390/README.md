# Q&A 24390

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 增殖的G(23434538)、欢聚友伴·抖抖海月水母(84192580)、沉默斗者-沉默魔术师(99522650) |
| 官方页面 | [Q&A 24390](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=24390&request_locale=ja) |
| 改动的文件 | c100268010.lua |

## 官方裁定

对方的增殖的G和抖抖海月水母效果适用中，自己从手卡特殊召唤沉默斗者-沉默魔术师，对方因这两张卡的效果各抽1张（合计2张）时：沉默魔术师的②（1回合最多2次，每次对方抽卡才能发动，自己抽1张；对方用自身卡的效果抽卡的场合改为抽那个数量）能发动2次，每次处理时各抽1张。官方特别说明：不能只发动1次就抽2张。

原文关键句：「2回発動でき、その処理時に1枚ずつドローします。」

## 现状（修前）

修前引擎（sim-pre，先行卡脚本 c100268010.lua）：特殊召唤成功后对方分两次各抽1张，同一个连锁窗口里②的两个诱发都列出（决策序号13，从0数，两个选项）。发动其中1个作为连锁1之后，另一个诱发就再也不提供了：之后自己的连锁窗口都没有选项，探测结果只有第1次发动本身（present_auto）。连锁结算后自己只抽1张，回到主要阶段1。要发动第2次的场景副本（cases/24390/24390_twice.json）在修前引擎上卡在第7步，报 not_found。

这是 MyCard 先行卡（ygopro-super-pre 29.34）里的脚本，要改 MyCard 那边。

- 录像：[qa24390_before.yrp](qa24390_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)

修前“第 2 次不提供发动”只在菜单里能看到，录像回放里看不出来，以局面文件和上面的说明为准。

## 原因

原因在先行卡脚本 script/c100268010.lua。这个脚本给对方的每次抽卡记一条记录（张数和所属 era），诱发发动时只从当前可见的 era 里取记录：s.available 第156–168行，s.remove_one 第181–190行；s.drtg 第194–210行在 chk==0 时要求可见记录数>0，发动时用第206行 s.remove_one 拿走一条。连锁外的抽卡由 s.regop（第130–137行）对每个新的抽卡事件组调用 s.openwin（第112–120行），而 openwin 在 Duel.GetCurrentChain()==0 时（第113–115行）不管是不是同一时点，都会把 era+1，并把 visible 设成新 era。增殖的G（c23434538.lua drop1）和抖抖海月水母是两个永续效果，在同一次特殊召唤成功时各调用一次 Duel.Draw，产生两个连锁外的 EVENT_DRAW。于是第2次抽卡把 visible 推到新 era，第1次抽卡的记录就看不见了：两个诱发只剩1条可见记录可用。第1次发动拿走这条记录后，内核在 src/core/processor.cpp process_point_event case 4（第1371–1400行）用 is_activateable 重新检查剩下的诱发，drtg chk==0 失败，这个诱发就被从 new_ochain_s 里删掉。内核本身没问题，两个诱发都正确生成，也都列出来了。修法：连锁外只在同一时点的第一次抽卡时开新 era，用一个 RESET_CHAIN 的玩家标记 Duel.RegisterFlagEffect(0,id+o,RESET_CHAIN,0,1) 表示这个窗口已经开了，同一时点后面的抽卡沿用这个 era。这个标记会被内核清掉：这个时点的诱发处理完、没组成连锁时，在 processor.cpp process_point_event case 10（第1498行起，第1517行 reset_chain()）；在这个时点组成了连锁时，在连锁结束的 solve_chain case 12（第4575行起，第4584行 reset_chain()）。所以不同时点的抽卡还是各开新 era，跟原来一样。连锁中抽卡的分支（第116–119行）、chainop、cendop 都没改。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c100268010.lua
+++ b/script/c100268010.lua
@@ -111,8 +111,13 @@
 end
 function s.openwin()
 	if Duel.GetCurrentChain()==0 then
-		s.era=s.era+1
-		s.visible=s.era
+		--draws outside a chain that happen before the same trigger window (e.g. two "each time" draws for one summon)
+		--share one era; the RESET_CHAIN flag is cleared when that window closes or the chain built there ends
+		if Duel.GetFlagEffect(0,id+o)==0 then
+			Duel.RegisterFlagEffect(0,id+o,RESET_CHAIN,0,1)
+			s.era=s.era+1
+			s.visible=s.era
+		end
 	elseif Duel.GetFlagEffect(0,id)==0 then
 		Duel.RegisterFlagEffect(0,id,RESET_CHAIN,0,1)
 		s.era=s.era+1
```

## 修后

- 录像：[qa24390_after.yrp](qa24390_after.yrp)、[qa24390_after_twice.yrp](qa24390_after_twice.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

默认正式服引擎可使用[正式卡号的局面](formal-cases/)。其中[连续发动两次](formal-cases/24390_twice.json)会分别结算两次抽卡。原录像和 [scenario/](scenario/) 使用当时的先行卡号。

游戏录像的打开方法见[播放说明](../../docs/录像怎么看.md)。
