# Q&A 23507

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 海龙神-利维坦(23931679)、魔术师的导门阵(7922915) |
| 官方页面 | [Q&A 23507](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=23507&request_locale=ja) |
| 改动的文件 | c23931679.lua |

## 官方裁定

官方：对方有海龙神-利维坦和场地「海」时，自己场上没有怪兽发动魔术师的导门阵，黑魔术师特殊召唤后场上已有非水属性怪兽，从卡组特殊召唤那一步不进行。（千查万别同理，原版这一支是对的）

## 现状（修前）

修前：原版特召黑魔术师后，仍把我我我魔术师从卡组特召上场，再按规则把黑魔术师送墓。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa23507_before.yrp](qa23507_before.yrp)（配套的局面脚本是同名 .lua）
- [视频](before.mp4) · [动图](before.gif)



## 原因

海龙神"不能再特召非水怪"读的是场面调整时才刷新的缓存数字，导门阵在同一次处理里连续特召两只，中间没刷新。补丁在缓存之外加实时检查，只会让限制变严。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c23931679.lua
+++ b/c23931679.lua
@@ -68,7 +68,9 @@
 end
 function c23931679.sumlimit(e,c,sump,sumtype,sumpos,targetp)
 	if sumpos and bit.band(sumpos,POS_FACEDOWN)>0 then return false end
-	return c:IsNonAttribute(ATTRIBUTE_WATER) and c23931679[targetp or sump]==1
+	local p=targetp or sump
+	return c:IsNonAttribute(ATTRIBUTE_WATER) and (c23931679[p]==1
+		or Duel.IsExistingMatchingCard(c23931679.wtfilter,p,LOCATION_MZONE,0,1,nil))
 end
 function c23931679.wtfilter(c)
 	return c:IsNonAttribute(ATTRIBUTE_WATER) and c:IsFaceup()
```

## 修后

- 录像：[qa23507_after.yrp](qa23507_after.yrp)
- [视频](after.mp4) · [动图](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。

## 客户端录屏

首只黑魔术师出场后，修前又叫出我我我魔术师，最后留下的是后者。修后只有黑魔术师留场。完整视频可分别看修前 7–10 秒和修后 5–8 秒。

| [修前视频](before.mp4) | [修后视频](after.mp4) |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)
