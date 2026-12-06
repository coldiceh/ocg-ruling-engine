# Q&A 11508

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 熔岩魔神(102380)、光辉精灵(97170107) |
| 官方页面 | [Q&A 11508](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=11508&request_locale=ja) |
| 改动的文件 | c97170107.lua |

## 官方裁定

对方解放我方场上2只怪兽、把熔岩魔神从手卡特殊召唤到我方场上时，从我方看属于『对方特殊召唤了怪兽』，所以我方可以发动光辉精灵的效果。判断看的是谁进行了召唤，不是怪兽召唤到谁的场上。

## 现状（修前）

修前引擎：对方(P1)解放我方(P0)的魔物狩人、兵主部，把熔岩魔神特殊召唤到我方场上之后，不向我方询问是否发动光辉精灵（探测结果 absent），对局直接回到对方主要阶段1，熔岩魔神保持3000攻击力，光辉精灵的2个素材都还在。对照：对方把电子龙特殊召唤到他自己场上时会询问。反过来，我方自己把熔岩魔神特殊召唤到对方场上时，修前引擎反而会询问发动光辉精灵，与卡文『对方……召唤成功时』不符。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa11508_before.yrp](qa11508_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

单卡脚本 script/c97170107.lua 第21–23行 c97170107.filter 用 c:IsControler(1-tp) 判断，看的是怪兽现在由谁控制；卡文条件是『对方对怪兽的召唤·特殊召唤成功时』，该看召唤玩家。熔岩魔神是对方召唤的，但放在我方场上、控制者是我方，filter 不成立，第29行 target 的 chk==0（eg:IsExists(c97170107.filter,1,nil,nil,tp)）返回 false，所以引擎不提供发动。内核本身能区分两者：src/core/operations.cpp 第2858–2863行 field::special_summon_rule 把怪兽移到 targetplayer 的场上，同时记 summon_player=sumplayer；src/core/libcard.cpp 第1362–1372行 Card.IsSummonPlayer 比较的就是 summon_player。修法：改成 c:IsSummonPlayer(1-tp)（脚本库里同类卡的惯用写法，69 个脚本这样写）；第33行 operation 用的是同一个 filter，所以结算时对方召唤、但在我方场上的熔岩魔神攻击力也会下降500。内核和通用函数没改。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c97170107.lua
+++ b/script/c97170107.lua
@@ -19,7 +19,7 @@
 	c:RegisterEffect(e2)
 end
 function c97170107.filter(c,e,tp)
-	return c:IsFaceup() and c:IsControler(1-tp) and c:GetAttack()>0 and (not e or c:IsRelateToEffect(e))
+	return c:IsFaceup() and c:IsSummonPlayer(1-tp) and c:GetAttack()>0 and (not e or c:IsRelateToEffect(e))
 end
 function c97170107.cost(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return e:GetHandler():CheckRemoveOverlayCard(tp,1,REASON_COST) end
```

## 修后

- 录像：[qa11508_after.yrp](qa11508_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
