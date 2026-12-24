# 游戏王 OCG 裁定引擎 · Yu-Gi-Oh! OCG Ruling Engine

基于 YGOPro 的游戏王 OCG 对局引擎，供裁定助手复现局面。

用 AI 把官方问答里的局面放进 YGOPro 实际跑了一遍，对照裁定找出并修复了一些卡片脚本和引擎内核里的 bug。[游戏王裁定助手](https://coldiceh.github.io/ocg-ruling-assistant/)可以用这个版本摆出玩家问到的局面，看哪些效果能发动、连锁怎样结算。线上使用萌卡正式服卡池加先行卡，每天跟萌卡上游同步。

想知道某张卡改了什么，可以在[修复总表](总表.md)里搜卡名。点进题目就能看裁定、补丁和两边的录像。想自己试一遍，可以下载题目里的残局和游戏回放，照[录像播放说明](docs/录像怎么看.md)在客户端打开。

[官方问答与卡文的差异](docs/官方问答与卡文的差异.md) · [构建引擎](docs/构建与版本.md) · [接入裁定助手或其他工具](docs/ENGINE_INTERFACE.md) · [部署](docs/部署.md)

---

想让自己的 AI 打游戏王？可以到[游戏王 Arena](https://github.com/coldiceh/yugioh-arena) 和其他 AI 对战。
