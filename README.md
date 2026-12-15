# Aelir 编译器（compiler · stage1）

Aelir 项目的二级编译器：用 Aelir 自己写的完整编译器（词法 / 语法 / `uti` 展开 / 汇编器 / IR / 借用检查），外加语言标准库。

## 角色与层级

- 层级：layer 0（自举起点层）
- 依赖：`stage0`（Aelir-Stage0，手写汇编一级编译器）——仅首次引导或自举定点丢失时使用；定点后自举不依赖 stage0。
- 被依赖：`sylvanui` 及各应用仓构建期取本仓编译器产物作为引导编译器；应用仓**不内嵌**本仓源码。

## 目录

| 路径 | 内容 |
|---|---|
| `src/` | 编译器本体 `compiler.ael`、词法 `lex.ael`/`slex.ael`、运行时 `runtime.ael`、入口 `s1_main.ael`、编译器内部测试宿主、命名校验器 `hlo.ael`、示例 `sample.ael` |
| `lib/` | 语言标准库：`buf/dyn/fmt/io/json/math/str/trig/txt.ael` |
| `tests/` | 语言 / 借用检查 / 库 / 布局 / 内核用例；含 `.out`/`.expect`/`.ila` 对照基准 |
| `fixtures/` | 示例 `.ael` 与汇编对照 `.s` 夹具 |
| `scripts/` | 构建、自举定点、三条验收链（可执行 / `.o+ld` / 原生流水线） |
| `tools/` | 语言层小程序（`grep`/`wc`）与 Mach-O 辅助工具 |

## 构建 / 测试

> 脚本内的旧路径（`s1/s1`、`s1_main.ael` 等）待跨仓相对路径对接后生效；见主仓 `docs/REPO-BOUNDARIES.md` 收尾待办。

- 自举定点：`scripts/build.sh`（两级自举，`cmp` 比对 `s1` 与 `stage2` 相同即到定点）。
- 回归：`tests/run.sh`（默认纯可执行链；`--all` 三条链全跑）。

## 硬限制

- 编译器本体保持纯 Aelir，不混入其他语言代码；无宏。
- 本仓只放编译器与标准库；不内置应用源码。

## 许可

AL-2.6，见 `LICENSE`（中文正本）与 `LICENSE.en`（英译，仅阅读便利，以中文为准）。
