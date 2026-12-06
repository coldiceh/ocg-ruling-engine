# Q&A 20244

| 项目 | 内容 |
|---|---|
| 状态 | 已修 |
| 涉及的卡 | 捕食惑星(51858200)、灵魂之像(49514333) |
| 官方页面 | [Q&A 20244](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=20244&request_locale=ja) |
| 改动的文件 | c49514333.lua、operations.cpp |

## 官方裁定

官方对(E)的回答是：放有捕食指示物的「宝玉兽」被效果破坏、用自身效果当作永续魔法放到魔陷区时，「捕食惑星」①发动，因为被破坏的怪兽先当作离开了场上，之后才放到魔陷区；并且明确说卡被破坏后用「幽灵姬-南瓜公主-」「龙骑兵团-标枪龙」「灵魂之像」「石版神殿」②的效果放到魔陷区的场合也一样。本子场景就是灵魂之像这一条：放有捕食指示物的陷阱怪兽（阿匹卜之化神）被对方的旋风破坏，用灵魂之像的效果不送墓地而在魔陷区盖放，这时捕食惑星①应该发动。（另外 QA 94、QA 24183 也都写明：被破坏后由灵魂之像等放到魔陷区的怪兽当作“从场上离开”处理。）

## 现状（修前）

修前引擎（sim-latest）：旋风结算时问 P1「是否要使用「灵魂之像」的效果？」，选是后阿匹卜之化神从怪兽区直接挪到魔陷区（先表侧，再变成里侧盖放），旋风的连锁结束后捕食惑星①没有发动（连锁数 0，没有任何发动提示）。同一局面选否让它进墓地时，捕食惑星①会自动发动。修前那张卡还被从破坏对象里拿掉了，所以也不算“被破坏”。

在上游 Fluorohydride/ygopro-core 最新版（5b97f8c，2026-11-26）上重跑，这处还是和官方不一致（2026-11-26 查）。

- 录像：[qa20244-h_before.yrp](qa20244-h_before.yrp)（配套的局面脚本是同名 .lua）
- 视频：[before.mp4](before.mp4)（真客户端录屏，下面是同一段的动图预览）

![修前](before.gif)



## 原因

原因在灵魂之像的脚本 script/c49514333.lua：第12–23行把这个效果写成 EFFECT_SEND_REPLACE（代替送墓），在 reptg（第44–63行）里用 Duel.MoveToField（第55行）把卡从怪兽区挪到魔陷区、再用 ChangePosition（第58行）盖放。内核按代替处理（src/core/operations.cpp operation_replace 第5137–5155行）把这张卡从这次破坏的对象里删掉、原因复原，所以它根本不走 send_to；而 move_to_field 对场上到场上的移动只发 EVENT_MOVE（第4828–4829行），不发 EVENT_LEAVE_FIELD_P / EVENT_LEAVE_FIELD。捕食惑星靠 EVENT_LEAVE_FIELD_P 记录“离场的卡里有带捕食指示物的怪兽”（script/c51858200.lua 第11、44–51行），再在 EVENT_LEAVE_FIELD 诱发（第21行），所以不发动。(E)那类宝玉兽走的是内核的 EFFECT_TO_GRAVE_REDIRECT_CB：send_to 第2步发 LEAVE_FIELD_P（第4015行），第3/5步检查这个效果（第4030、4093行），第7/8步把卡放到魔陷区（第4186–4243行），第9步再发 LEAVE_FIELD（第4294行），所以(E)是对的。但这条路只能表侧放置（第4214行写死 POS_FACEUP），灵魂之像要的是盖放。只改脚本、放好后再 ChangePosition 盖放的话，change_position 会把 previous.location 清成 0（第4985行），检查“之前在怪兽区”的离场诱发（例如 QA 24183 的味美喵娱乐★大开胃口火箭②）还是不发动，所以内核也要补一个通用的盖放选项。

## 怎么修

改动见 [fix.diff](fix.diff)：

```diff
--- a/script/c49514333.lua
+++ b/script/c49514333.lua
@@ -9,18 +9,26 @@
 	e1:SetTarget(c49514333.target)
 	e1:SetOperation(c49514333.activate)
 	c:RegisterEffect(e1)
-	--send replace
+	--set instead of sending to the GY: the destroyed card leaves the field first, then is Set (as with "Crystal Beast" monsters)
 	local e2=Effect.CreateEffect(c)
 	e2:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
+	e2:SetCode(EVENT_LEAVE_FIELD_P)
 	e2:SetRange(LOCATION_MZONE)
-	e2:SetCode(EFFECT_SEND_REPLACE)
 	e2:SetCondition(c49514333.repcon)
-	e2:SetTarget(c49514333.reptg)
-	e2:SetValue(c49514333.repval)
+	e2:SetOperation(c49514333.regop)
 	c:RegisterEffect(e2)
+	--send replace (your trap monsters controlled by the opponent: the redirect above only uses the controller's zones)
+	local e3=Effect.CreateEffect(c)
+	e3:SetType(EFFECT_TYPE_FIELD+EFFECT_TYPE_CONTINUOUS)
+	e3:SetRange(LOCATION_MZONE)
+	e3:SetCode(EFFECT_SEND_REPLACE)
+	e3:SetCondition(c49514333.repcon)
+	e3:SetTarget(c49514333.reptg)
+	e3:SetValue(c49514333.repval)
+	c:RegisterEffect(e3)
 	local g=Group.CreateGroup()
 	g:KeepAlive()
-	e2:SetLabelObject(g)
+	e3:SetLabelObject(g)
 end
 function c49514333.target(e,tp,eg,ep,ev,re,r,rp,chk)
 	if chk==0 then return e:IsCostChecked()
@@ -41,15 +49,27 @@
 	return c:IsLocation(LOCATION_MZONE) and c:IsFaceup() and c:GetDestination()==LOCATION_GRAVE and c:GetLeaveFieldDest()==0 and c:IsReason(REASON_DESTROY)
 		and c:GetReasonPlayer()==1-tp and c:GetOwner()==tp and bit.band(c:GetOriginalType(),TYPE_TRAP)~=0 and c:IsCanTurnSet()
 end
+function c49514333.regop(e,tp,eg,ep,ev,re,r,rp)
+	local g=eg:Filter(c49514333.repfilter,e:GetHandler(),tp):Filter(Card.IsControler,nil,tp)
+	for tc in aux.Next(g) do
+		--handled by the core like the "Crystal Beast" redirect; the value makes it Set the card
+		local e1=Effect.CreateEffect(e:GetHandler())
+		e1:SetType(EFFECT_TYPE_SINGLE)
+		e1:SetCode(EFFECT_TO_GRAVE_REDIRECT_CB)
+		e1:SetProperty(EFFECT_FLAG_CANNOT_DISABLE)
+		e1:SetValue(POS_FACEDOWN)
+		e1:SetReset(RESET_EVENT+RESETS_STANDARD)
+		tc:RegisterEffect(e1,true)
+	end
+end
 function c49514333.reptg(e,tp,eg,ep,ev,re,r,rp,chk)
+	local g=eg:Filter(c49514333.repfilter,e:GetHandler(),tp):Filter(Card.IsControler,nil,1-tp)
 	if chk==0 then
-		local count=eg:FilterCount(c49514333.repfilter,e:GetHandler(),tp)
-		return count>0 and Duel.GetLocationCount(tp,LOCATION_SZONE)>=count
+		return #g>0 and Duel.GetLocationCount(tp,LOCATION_SZONE)>=#g
 	end
 	if Duel.SelectYesNo(tp,aux.Stringid(49514333,0)) then
 		local container=e:GetLabelObject()
 		container:Clear()
-		local g=eg:Filter(c49514333.repfilter,e:GetHandler(),tp)
 		local tc=g:GetFirst()
 		while tc do
 			Duel.MoveToField(tc,tp,tp,LOCATION_SZONE,POS_FACEUP,true)
--- a/src/core/operations.cpp
+++ b/src/core/operations.cpp
@@ -4211,7 +4211,12 @@
 			pcard->overlay_target->xyz_remove(pcard);
 		}
 		move_card(pcard->current.controler, pcard, LOCATION_SZONE, seq);
-		pcard->current.position = POS_FACEUP;
+		// a redirect effect whose value contains POS_FACEDOWN Sets the card instead of placing it face-up
+		if(param->predirect->get_value(pcard) & POS_FACEDOWN) {
+			pcard->current.position = POS_FACEDOWN;
+			pcard->set_status(STATUS_SET_TURN, TRUE);
+		} else
+			pcard->current.position = POS_FACEUP;
 		pduel->write_buffer32(pcard->get_public_info_location());
 		pduel->write_buffer32(pcard->current.reason);
 		pcard->set_status(STATUS_LEAVE_CONFIRMED, FALSE);
@@ -4260,7 +4265,8 @@
 			}
 		}
 		for(auto& pcard : param->targets->container) {
-			if(!(pcard->data.type & TYPE_TOKEN))
+			// a card Set by a redirect stays like any other Set card (its effects are enabled when it is turned face-up)
+			if(!(pcard->data.type & TYPE_TOKEN) && !(pcard->current.location == LOCATION_SZONE && pcard->is_position(POS_FACEDOWN)))
 				pcard->enable_field_effect(true);
 			uint8_t nloc = pcard->current.location;
 			if(nloc == LOCATION_HAND)
```

## 修后

- 录像：[qa20244-h_after.yrp](qa20244-h_after.yrp)
- 视频：[after.mp4](after.mp4)（真客户端录屏，下面是同一段的动图预览）

![修后](after.gif)

## 自己复现

局面文件在 [scenario/](scenario/)。录像怎么看见 [docs/录像怎么看.md](../../docs/录像怎么看.md)。
