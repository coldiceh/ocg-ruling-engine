# Q&A 15214

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 英雄假面(75141056)、妖仙大旋风(79861914) |
| 官方页面 | [Q&A 15214](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=15214&request_locale=ja) |
| 改动的文件 | c79861914.lua |

## 官方裁定

官方回答：自己的「妖仙兽」怪兽因「英雄假面」的效果当作「元素英雄」怪兽（和送去墓地的元素英雄同名）使用时回到手卡，「妖仙大旋风」的①效果（自己场上表侧表示的「妖仙兽」怪兽回到手卡的场合，以对方场上1张卡为对象发动，让它回到持有者手卡）不能发动。官方没写理由；按卡文，看的是这只怪兽在场上时的状态，那时它当作元素英雄同名卡，不算「妖仙兽」怪兽（这句是推断）。

## 现状（修前）

修前引擎：英雄假面让镰叁太刀当作「元素英雄 电光侠」同名卡（回手前一刻场上 current_code=20721928），强制脱出装置让它回到手卡后，引擎照样问要不要发动妖仙大旋风①，可以真的发动、选中对方的魔物狩人，结算后魔物狩人回到对方手卡。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa15214_before.yrp](qa15214_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

script/c79861914.lua 第 38 行 c79861914.cfilter 用 c:IsSetCard(0xb3) 检查回到手卡的卡。这里看的是它“现在”（在手卡里）的字段：英雄假面的改名效果离场时已经重置，手卡里的卡又是「妖仙兽 镰叁太刀」，所以条件成立。应改用 c:IsPreviousSetCard(0xb3)，检查它离场前在场上的字段（同一行另外三个条件 IsPreviousControler/IsPreviousLocation/IsPreviousPosition 本来就看的是离场前）。内核已支持：src/core/card.cpp:492 is_pre_set_card 读 previous.code；src/core/operations.cpp:3980 在表侧表示的卡离开场上时记录 previous.code = get_code()，也就是当时的电光侠卡号。脚本库里已有 77 个脚本这样写（例如 c15294090、c22804410）。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c79861914.lua
+++ b/script/c79861914.lua
@@ -35,7 +35,7 @@
 	Duel.PayLPCost(tp,800)
 end
 function c79861914.cfilter(c,tp)
-	return c:IsSetCard(0xb3) and c:IsPreviousControler(tp)
+	return c:IsSetCard(0xb3) and c:IsPreviousSetCard(0xb3) and c:IsPreviousControler(tp)
 		and c:IsPreviousLocation(LOCATION_MZONE) and c:IsPreviousPosition(POS_FACEUP)
 end
 function c79861914.condition(e,tp,eg,ep,ev,re,r,rp)
```

## 修后

- 录像：[qa15214_after.yrp](qa15214_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
