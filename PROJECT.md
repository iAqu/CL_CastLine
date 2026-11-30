# CastLine 项目约定

## 项目

- Roblox 抛竿远投钓鱼游戏。开发代码与 Rojo Manager 项目均为 `CastLineRojo`。
- 默认 Studio 工程为 `#CL_DEV`，Place ID 为 `84106335829275`。Rojo 端口为 `34872`，Studio 共享锁标识为 `place:84106335829275`。

## 数据源与导入

[Google 表格](https://docs.google.com/spreadsheets/d/1UlSnNuUBmQ1BQB43Jj3y8J9RYDzOF5g0Z5Js0PzHB8Y/edit?gid=977245643#gid=977245643) 保存可编辑的原始数据，游戏使用前须导入双端。“导数据／同步表格”默认更新仓库 `CastLineRojo/src/ReplicatedFirst/Data` 和 Studio `#CL_DEV` 的 `ReplicatedFirst.Data`，目标明确时无需重复确认。

1. **导出并检查。** 用 `google-sheet-sync` 技能在仓库根目录按 [sheet-sync.json](sheet-sync.json) 仅导出本次请求的表，对生成文件运行 `selene`。临时筛选时保留完整页签配置。导出或检查失败的数据不得写入 Studio，表格内容有误时不得猜测修正。
2. **导入 Studio。** 检查通过后取得共享锁，刷新连接列表并核实 Place ID 和 Edit 模式，再按该技能执行 `preflight`、`apply`、`verify`。以本次成功导出的完整 ModuleScript 清单为准，包含 Git 无差异的文件。不删除未导出的模块，不改动 DataHelpers、其他脚本或美术资源，不自动保存或发布工程。
3. **回读并汇报。** 所有请求模块双端回读一致后才报告完成。Studio 未打开、不可用或处于 Play／Run 时，保留仓库导出结果并报告 Studio 待处理。失败或部分完成时，分别列出双端已完成、待处理的模块及原因。

[CastLineRojo/default.project.json](CastLineRojo/default.project.json) 将 `ReplicatedFirst/Data` 排除在 Rojo 同步之外。每次仅将本次导出的数据模块通过 MCP 导入 Studio。仓库其他脚本一律通过 Rojo 同步。

## 参考项目

- 源码只看 `Ref_Game_Code`，`Ref_Game_Rbxl` 仅用于在 Studio 打开参考工程。
- 工程未打开时，在参考项目目录定位 `.rbxl` 或 `.rbxlx`（通常在 `Ref_Game_Rbxl`），禁止在 Studio 内搜索工程。每次告知用户工程名和完整路径并获确认后，用命令行按完整路径打开。打开后刷新连接列表，核实目标，再按共享锁流程查看。
- 简称为 Grow a Garden 2（GAG2）、Be a Fish Bait（FishBait）、Throw Food For Animals（ThrowFood）、Goal Kick Simulator（GoalKick）、Kick a Lucky Block（KickLuckyBlock）、Fish It（FishIt）、Fish From Moon（FishFromMoon）、Triathlon Star Simulator（Triathlon）、Steal An Egg（StealEgg）、Greedy Growers（GreedyGrower）、Cast For Fish（CastForFish）、Harpoon a Fish（HarpoonFish）、Fish For Sea Animals（FishForSeaAnimals）。

## Studio 与 Rojo 操作

- 操作 Studio 前先阅读 [Studio 排队工具](tools/README.md)，按文档取得共享锁、执行测试清理和处理异常。遇到过期队首，核实原会话已停止且目标 Studio 处于 Edit 后，直接 `recover` 并用原票据继续排队。无法核实时保留票据。详见 [异常恢复流程](tools/README.md#异常恢复)。
- 需要 Rojo 同步或发现意外断连时，先获共享锁，再用 Rojo Manager MCP 主动检查 `CastLineRojo` 对应的 `#CL_DEV`。确认意外断连后自动重连，无需重复确认。核实 `Connected` 和目标地址后继续。已连接时不重连，用户主动暂停或断开时保持现状，禁止另起 Rojo 或恢复旧 launchd 服务。详见 [Rojo 自动恢复](tools/ROJO.md)。
