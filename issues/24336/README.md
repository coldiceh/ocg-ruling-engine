# Q&A 24336

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 交响魔人 剑击指挥(25341652) |
| 官方页面 | [Q&A 24336](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=24336&request_locale=ja) |
| 改动的文件 | c25341652.lua |

## 官方裁定

官方：自己的「破械焰魔天 阎摩」②（场上的这张卡被战斗·效果破坏时，可以改为破坏自己或对方场上1张表侧表示的卡）选了对方的阎摩作代替，对方不能再适用那只阎摩的②，它被破坏。官方接着说明：适用阎摩②或「代理龙」的效果时，名单里的代替破坏效果同样都不能适用，名单里有「交响魔人 剑击指挥」。所以被阎摩②或代理龙选来作代替破坏的卡，不能再用剑击指挥的效果（取除那只「魔人」超量怪兽1个超量素材作代替）免于破坏，应当被破坏。

## 现状（修前）

修前（原版 sim-latest）：P0 发动雷破破坏自己的阎摩，处理时适用阎摩②、选 P1 的剑击指挥作代替后，引擎马上问 P1 要不要用剑击指挥的效果代替破坏（是否询问，desc 96）；答“是”就取除兵主部，剑击指挥留在场上。代理龙选自己连接区的剑击指挥作代替时同样会问；阎摩②选 P1 的别的「魔人」超量怪兽（弦魔人 跃跃节奏）时，剑击指挥也会出来保护它。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa24336-proxy_before.yrp](qa24336-proxy_before.yrp)、[qa24336_before.yrp](qa24336_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

脚本 c25341652.lua 第48–50行的 repfilter（第52行 reptg 的 eg:IsExists、第54行 eg:Filter、第60行 repval 都用它）只检查表侧、自己控制、在怪兽区、「魔人」字段(0x6d)、能取除超量素材，没有检查 not c:IsReason(REASON_REPLACE)。阎摩②（c94014327.lua 第98行）和代理龙（c22862454.lua 第44行）都用 Duel.Destroy(…, REASON_EFFECT+REASON_REPLACE) 破坏作代替的卡；内核 operations.cpp 第208行（field::destroy）在检查代替效果（第3607行 operation_replace(EFFECT_DESTROY_REPLACE)）之前把卡的 current.reason 直接设成这个原因，所以被选中的卡带着 REASON_REPLACE，剑击指挥的 EFFECT_DESTROY_REPLACE 照样判成可用并询问。官方名单列的 49 张卡加阎摩、代理龙共 51 个脚本逐个查过：其余 50 个都有 IsReason(REASON_REPLACE) 判断，只有这张漏了。补丁在 repfilter 末尾加一行 and not c:IsReason(REASON_REPLACE)，写法同永火主教 c54320860.lua 第29行。内核和通用函数没动。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c25341652.lua
+++ b/script/c25341652.lua
@@ -47,6 +47,7 @@
 end
 function c25341652.repfilter(c,tp)
 	return c:IsFaceup() and c:IsControler(tp) and c:IsLocation(LOCATION_MZONE) and c:IsSetCard(0x6d) and c:CheckRemoveOverlayCard(tp,1,REASON_EFFECT)
+		and not c:IsReason(REASON_REPLACE)
 end
 function c25341652.reptg(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return eg:IsExists(c25341652.repfilter,1,nil,tp) end
```

## 修后

- 录像：[qa24336-proxy_after.yrp](qa24336-proxy_after.yrp)、[qa24336_after.yrp](qa24336_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
