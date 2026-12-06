# Q&A 8434

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 深红狱炎弹(24566654)、火炎地狱(46918794) |
| 官方页面 | [Q&A 8434](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=8434&request_locale=ja) |
| 改动的文件 | c24566654.lua |

## 官方裁定

官方 8434：对方发动「火炎地狱」，自己连锁「深红狱炎弹」。自己不受伤害；对方受到原本给对方自己的 500，加上转移过去并加倍的 2000，共 2500。

## 现状（修前）

修前：对方自己那 500 也被加倍，对方受到的伤害比官方多。

在上游 Fluorohydride/ygopro-scripts 最新版（3eb2ee8，2026-11-26）上重跑，还是和官方不一致（2026-11-26 查）。

- 录像：[qa8434_before.yrp](qa8434_before.yrp)（配套的局面脚本是同名 .lua）
- [视频](before.mp4) · [动图](before.gif)



## 原因

深红狱炎弹脚本 c24566654.lua 只按连锁编号判断要不要加倍，于是同一个效果给对方的伤害全部加倍，连本来就由对方自己承受的那部分也加倍了。修法和上游未合并的 PR #3326 相同：只把从自己转移过去的那一次伤害加倍。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/c24566654.lua
+++ b/c24566654.lua
@@ -32,20 +32,27 @@
 	e2:SetCode(EFFECT_CHANGE_DAMAGE)
 	e2:SetProperty(EFFECT_FLAG_PLAYER_TARGET)
 	e2:SetTargetRange(0,1)
-	e2:SetLabel(cid)
+	e2:SetLabel(0)
 	e2:SetValue(c24566654.dammul)
 	e2:SetReset(RESET_CHAIN)
 	Duel.RegisterEffect(e2,tp)
+	e1:SetLabelObject(e2)
 end
 function c24566654.refcon(e,re,val,r,rp,rc)
 	local cc=Duel.GetCurrentChain()
 	if cc==0 or bit.band(r,REASON_EFFECT)==0 then return end
 	local cid=Duel.GetChainInfo(0,CHAININFO_CHAIN_ID)
-	return cid==e:GetLabel()
+	if cid~=e:GetLabel() then return false end
+	e:GetLabelObject():SetLabel(cid)
+	return true
 end
 function c24566654.dammul(e,re,val,r,rp,rc)
 	local cc=Duel.GetCurrentChain()
 	if cc==0 or bit.band(r,REASON_EFFECT)==0 then return end
 	local cid=Duel.GetChainInfo(0,CHAININFO_CHAIN_ID)
-	return cid==e:GetLabel() and val*2 or val
+	if cid==e:GetLabel() then
+		e:SetLabel(0)
+		return val*2
+	end
+	return val
 end
```

## 修后

- 录像：[qa8434_after.yrp](qa8434_after.yrp)
- [视频](after.mp4) · [动图](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。

## 客户端录屏

看发动「火炎地狱」一方的血条。修前从 8000 降到 5000，修后降到 5500。另一方在两版都保持 8000。完整视频可分别看修前 6–9 秒和修后 7–10 秒。

| [修前视频](before.mp4) | [修后视频](after.mp4) |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)
