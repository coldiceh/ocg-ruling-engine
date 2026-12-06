# 完整卡片状态

对应裁定助手 `feat/engine-repro-observed-state` 的 `a9fd8380d6a754f47a08b7b993941c5dcdc3b95a`，
`docs/ocg-engine-integration.md` 中的「引擎状态接口规格」。本改动只更新引擎响应，不部署服务。

`POST /v1/reproduce` 的 `result.state.players["0"|"1"]` 包含 `lp` 和
`mzone`、`szone`、`hand`、`grave`、`removed`、`extra`、`deck`。每张非空卡项都包含下列字段。
场地区仍为 `szone` 的 `seq: 5`；空场地槽保留 `null`。所有玩家编号均为题目中的玩家标签，
包括 `first_player: 1` 时的 `controller`、`owner` 和关系中的 `player`。

## 字段及查询来源

来源均为固定核心 `mycard/ygopro-core` 的 `3209cd866a55e8501a0ed358d3064d9ae0ae6b30`，
以其 [common.h](https://github.com/mycard/ygopro-core/blob/3209cd866a55e8501a0ed358d3064d9ae0ae6b30/common.h)
和 [card.cpp](https://github.com/mycard/ygopro-core/blob/3209cd866a55e8501a0ed358d3064d9ae0ae6b30/card.cpp)
的 `card::get_infos` 为准。现有 `QUERY_ALL` 已请求这些字段，本改动把解析结果完整传到状态响应。
每区只查询一次，使用 `use_cache=0`；查询期间不推进对局。关系在双方全部区域读取后统一解析。

| 字段 | Query 位 | 含义 |
| --- | --- | --- |
| `card`, `name` | `QUERY_CODE 0x1` | 保持原卡号；名称取固定中文卡库，不改变现有卡名语义 |
| `code_now`, `name_now` | `QUERY_ALIAS 0x4` | 这张卡现在的卡名（核心 `card::get_code()`：“卡名当作…”、复制得到的卡名等效果之后）；与 `card` 相同时为 `null`（2026-12-02 起） |
| `position`, `controller`, `seq` | `QUERY_POSITION 0x2` | 保持原表示形式字符串；包括除外、额外等全部区域 |
| `type` | `QUERY_TYPE 0x8` | 当前种类位标志 |
| `level` | `QUERY_LEVEL 0x10` | 等级；无等级为 `null` |
| `rank` | `QUERY_RANK 0x20` | 超量怪兽阶级 |
| `attribute` | `QUERY_ATTRIBUTE 0x40` | 当前属性位标志 |
| `race` | `QUERY_RACE 0x80` | 当前种族位标志 |
| `attack`, `defense` | `QUERY_ATTACK 0x100`, `QUERY_DEFENSE 0x200` | 当前攻守，signed int32 |
| `base_attack`, `base_defense` | `QUERY_BASE_ATTACK 0x400`, `QUERY_BASE_DEFENSE 0x800` | 当前的原本攻守，signed int32 |
| `equip_target` | `QUERY_EQUIP_CARD 0x4000` | `{player, location, seq, card}` 或 `null` |
| `targets` | `QUERY_TARGET_CARD 0x8000` | 持续对象列表，同装备对象的地址格式 |
| `overlay` | `QUERY_OVERLAY_CARD 0x10000` | `[{card, name}]`，保持核心素材顺序 |
| `counters` | `QUERY_COUNTERS 0x20000` | `[{type, count, name}]`，type 为整数；名称取固定 `strings.conf` 的 `!counter`，无名称时 `null` |
| `owner` | `QUERY_OWNER 0x40000` | 持有者 0/1，与当前控制者区分 |
| `disabled` | `QUERY_STATUS 0x80000` | `STATUS_DISABLED 0x1` 是否置位 |
| `lscale`, `rscale` | `QUERY_LSCALE 0x200000`, `QUERY_RSCALE 0x400000` | 灵摆刻度 |
| `link`, `link_marker` | `QUERY_LINK 0x800000` | 此查询顺序返回两个 uint32：连接数、连接标记 |

不适用的数值为 `null`，没有指示物、素材或持续对象时为 `[]`。魔法/陷阱的怪兽数值为 `null`；
连接怪兽的等级、阶级和守备力为 `null`；超量怪兽等级为 `null`；非灵摆卡的刻度为 `null`。
核心漏返回必需查询字段时不从数据库猜当前值，也不把未取得冒充不适用。
若持续对象指向素材，`location` 为 `overlay`，`seq` 是宿主序号，另带 `overlay_seq` 标识素材索引。

`base_*` 保留查询得到的负数，例如非怪兽区的印刷「?」值；在怪兽区，固定核心的
`get_base_atk_def` 会先将负数按 0 处理，再应用改变原本攻守的效果。此时返回核心实际得到的 0 或效果值，
不能从卡库把它改回负数，否则会覆盖已经适用的效果。

## 固定版本位值核对

`common.h` 中的 TYPE 位与客户端规格相同，包含：
`MONSTER=0x1, SPELL=0x2, TRAP=0x4, NORMAL=0x10, EFFECT=0x20, FUSION=0x40, RITUAL=0x80,`
`TRAPMONSTER=0x100, SPIRIT=0x200, UNION=0x400, DUAL=0x800, TUNER=0x1000, SYNCHRO=0x2000,`
`TOKEN=0x4000, QUICKPLAY=0x10000, CONTINUOUS=0x20000, EQUIP=0x40000, FIELD=0x80000,`
`COUNTER=0x100000, FLIP=0x200000, TOON=0x400000, XYZ=0x800000, PENDULUM=0x1000000,`
`SPSUMMON=0x2000000, LINK=0x4000000`。

连接标记依次是左下 `0x1`、下 `0x2`、右下 `0x4`、左 `0x8`、右 `0x20`、左上 `0x40`、上 `0x80`、右上 `0x100`。
属性为地 `0x1`、水 `0x2`、炎 `0x4`、风 `0x8`、光 `0x10`、暗 `0x20`、神 `0x40`；可组合，不局限于单个位。

## 兼容性

保留旧卡号、卡名、序号、表示形式、控制者、持有者、场上无效标记和装备关系 `equip_to`。
非空素材列表格式不变；现在空素材也显式返回 `[]`。未改核心、脚本、卡库、场景/动作 schema 或回放过程。

旧实现与新规格有两处无法同时满足的同名值要求，因此不是对所有旧消费者都严格无破坏：

- 旧非空 `counters` 为十六进制键字典，新规格要求列表；旧字典保留在 `counters_legacy`（非空时出现），便于旧消费者迁移。
- 连接怪兽旧 `defense: 0` 按新规格改为 `null`；非怪兽如临时仍在怪兽区，其不适用攻守同样为 `null`。

主仓库不在本次修改范围。其 `a9fd838` 的 `normalizeCardState` 对非灵摆卡的 `lscale:null` / `rscale:null`
调用 `Number(null)`，会额外显示「灵摆刻度 0」；引擎仍遵循要求返回 `null`，该显示问题需客户端另行修正。

## 验证与部署边界

CI 使用现有 `Containerfile` 构建镜像，运行原冻结集和服务测试以及完整状态测试，再执行 HTTP 冒烟。
`feat/full-card-state` 的推送只触发构建和测试，不推送镜像、不部署 Cloud Run。
具体执行结果、响应体积及属性场景原始 JSON 记录在本次报告与 `PROJECT_STATE.md`。

后续部署步骤（本次不执行）：

1. 确认待部署提交及 CI 成功，按现有 `Containerfile` 构建并推送镜像，记录镜像摘要。
2. 读取当时 Cloud Run 服务、运行身份、密钥引用、IAM、资源配置与流量，保存当前 Ready revision 作为回滚点。
3. 只替换镜像，创建不接流量的新 revision，核对其他配置不变。
4. 检查新 revision 的健康、鉴权、25 个冻结场景及完整状态 HTTP 用例，尤其属性、指示物、素材和装备关系。
5. 验收通过后才切换流量；失败切回已记录的 Ready revision。保留回滚 revision，复查健康与配置。
