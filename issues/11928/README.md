# Q&A 11928

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 晴之天气模样(89355716)、雷天气 姜黄(91299846) |
| 官方页面 | [Q&A 11928](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=11928&request_locale=ja) |
| 改动的文件 | c89355716.lua |

## 官方裁定

官方：被英雄假面当作「元素英雄 电光侠」的「雷天气 姜黄」被晴之天气模样给予的效果解放时，按解放时场上适用的卡名比较，可以特殊召唤姜黄。

## 现状（修前）

修前：原版按姜黄进墓地后恢复的原名比较，选卡菜单里漏掉手卡的姜黄和刚解放到墓地的姜黄；只剩姜黄可选时什么也不特召。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa11928_weather_before.yrp](qa11928_weather_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

脚本先解放再读卡名，读到的是墓地里的原名。补丁改成读离场前在场上的卡名（GetPreviousCodeOnField）。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c89355716.lua
+++ b/c89355716.lua
@@ -51,7 +51,7 @@
 	if tc:IsControler(tp) and tc:IsRelateToEffect(e) and Duel.Release(tc,REASON_EFFECT)>0
 		and Duel.GetLocationCount(tp,LOCATION_MZONE)>0 then
 		Duel.Hint(HINT_SELECTMSG,tp,HINTMSG_SPSUMMON)
-		local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(c89355716.spfilter),tp,LOCATION_HAND+LOCATION_GRAVE,0,1,1,nil,e,tp,tc:GetCode())
+		local g=Duel.SelectMatchingCard(tp,aux.NecroValleyFilter(c89355716.spfilter),tp,LOCATION_HAND+LOCATION_GRAVE,0,1,1,nil,e,tp,tc:GetPreviousCodeOnField())
 		if g:GetCount()>0 then
 			Duel.SpecialSummon(g,0,tp,tp,false,false,POS_FACEUP)
 		end
```

## 修后

- 录像：[qa11928_weather_after.yrp](qa11928_weather_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
