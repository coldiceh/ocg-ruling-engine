# 官方问答 24318

[官方原文](https://www.db.yugioh-card.com/yugiohdb/faq_search.action?ope=5&fid=24318&request_locale=ja)

涉及的卡为 车道限制(47914440)、I：P百变莱娜(65741786)、锁龙蛇-骷髅四面鬼(74997493)、紫毒之魔术师(48461764)、雾动机龙·腕龙(368382)、魔物狩人(1184620)。

## 局面和处理

官方 24318：对方的「车道限制」②（对方往自己的主要怪兽区域召唤·特殊召唤怪兽时，必须从可用的最左边的格子起依次使用）适用中，自己能不能灵摆召唤多只怪兽：(A) 自己左边的额外怪兽区域有「I：P百变莱娜」、主要怪兽区域没有怪兽、能灵摆召唤的只有额外卡组表侧的 2 只：只能灵摆召唤 1 只——从额外卡组往主要怪兽区域灵摆召唤时必须放在连接怪兽的连接端，第 1 只特殊召唤后，下一个必须使用的是和莱娜同一纵列的主要怪兽区域，所以第 2 只不能从额外卡组特殊召唤。(B) 莱娜在右边的额外怪兽区域：1 只也不能灵摆召唤。(C) 莱娜在左边、能灵摆召唤的是手卡 1 只和额外卡组表侧 2 只；(D) 莱娜在左边、主要怪兽区域只有和莱娜同一纵列的格子有怪兽、额外卡组表侧 2 只；(E) 左边额外怪兽区域是「锁龙蛇-骷髅四面鬼」、额外卡组表侧 2 只；(F) 主要怪兽区域没有怪兽、能灵摆召唤的只有手卡 2 只：都能全部灵摆召唤。

## 修前表现

修前：(A)(B)(F) 已和官方一致；(C)(D)(E) 只能灵摆召唤 1 只额外卡组的怪兽（C 只能出 1 只额外卡组的加手卡那只）。

## 改动

「车道限制」②用『必须使用的格子』（EFFECT_MUST_USE_MZONE）实现，每次只开放当时最左边的空格。灵摆召唤手续 procedure.lua 的 Auxiliary.PendOperation 在选卡之前就按『额外卡组的怪兽现在能用几格』（Duel.GetLocationCountFromEx）限定只数，车道限制下算出来是 1；而且选好以后由内核（operations.cpp 的 special_summon_rule 第 23 步）按卡的编号顺序一只只放，先放的那只占了哪格决定后面的能不能放。官方的意思是按从左到右的顺序给格子配怪兽：出 k 只时用到最左边 k 个可用格子，额外卡组来的只能配到其中是连接端的格子，手卡来的随便。改法只在这类『按固定顺序使用格子』的效果适用时生效，没有时灵摆召唤的询问和结果完全不变：① 新加效果属性 EFFECT_FLAG2_MZONE_IN_ORDER（effect.h、constant.lua，取值 0x40000000，避开上游以后会用的位）：EFFECT_MUST_USE_MZONE 效果带上它，表示玩家必须按固定顺序使用主要怪兽区域，几只怪兽能否一起出场取决于放置顺序；「车道限制」c47914440.lua 的两个效果（第 14、23 行附近）加上这个属性。② 内核新加通用检查（field.cpp 的 check_mzone_placement / get_mzone_placement_zones，脚本里是 Duel.CheckMZonePlacement(玩家,卡片组)）：这一组卡能不能一只接一只、按某个顺序全部放进该玩家的怪兽区域，每只放的都是当时规则允许的格子（『必须使用的格子』、额外卡组怪兽只能放连接端等都按引擎原有的判断算；前面放下的占掉的格子用模拟的方式算入，结果记忆化）。③ 灵摆召唤手续：有这种属性的效果适用时，不再用『手卡几只、额外卡组几只』的固定上限，而是对选的这一组整体用上面的检查判断能不能一起出（新函数 Auxiliary.MZoneInOrder、Auxiliary.PendOperationCheckInOrder、Auxiliary.PendPlacementCheck）；还有空格时额外卡组的怪兽也列为可选，能不能选进来由整体检查决定。④ 内核放置灵摆召唤的那组卡时（operations.cpp special_summon_rule 第 23、24 步）：有这种属性的效果适用时，按编号顺序找第一只『放下后其余的还能全部放下』的卡先放；只有某只卡必须避开它本来能用的某些格子时才限制它的格子，否则询问照旧。

改动文件包括 `c47914440.lua`、`constant.lua`、`procedure.lua`、`effect.h`、`field.cpp`、`field.h`、`libduel.cpp`、`operations.cpp`、`scriptlib.h`。完整差异见 [fix.diff](fix.diff)。

## 修前和修后录像

| 版本 | YGOPro 录像 | 配套残局脚本 | 本次播放所用的场景 | 引擎观察记录 |
|---|---|---|---|---|
| 修前 | [YRP](qa24318_before.yrp) | [Lua](qa24318_before.lua) | [JSON](cases/auto-c.json) | [记录](before-observed.json.gz) |
| 修后 | [YRP](qa24318_after.yrp) | [Lua](qa24318_after.lua) | [JSON](cases/auto-c-after.json) | [记录](after-observed.json.gz) |


回放需要与这一侧相符的卡片脚本和内核。[播放说明](../../docs/录像怎么看.md)解释怎样安装两份文件。

## 客户端录屏

「魔物狩人」只在修后出现在自己的怪兽区。

[修前录像](before.mp4) · [修后录像](after.mp4)

| 修前 | 修后 |
|---|---|
| ![修前画面](before.gif) | ![修后画面](after.gif) |

[录像文件信息](video.json)

本条有 17 条验收记录。[全部场景](cases/)和[逐条运行结果](evidence.json)可供复现。修前修后录像各选择一个能呈现差异的情形，所用场景、文件摘要和重放结果见 [replay.json](replay.json)。
