# Aelir Stage1 编译器

Aelir 的二级编译器，本身用 Aelir 写：词法、语法、`uti` 展开、汇编、IR 和借用检查都在里面，另外带一套语言标准库。

## 分层关系

Stage0（Aelir-Stage0）是手写汇编的一级编译器，只在第一次引导、或者自举定点对不上的时候才需要。跑到定点之后，自举就不再依赖 Stage0。

上层的应用仓——Sylvan 地基和浏览器、IDE、终端、计算器——构建时取本仓的编译器产物当引导编译器，源码不内嵌进来。

## 目录

| 路径 | 内容 |
|---|---|
| `src/` | 编译器本体 `compiler.ael`、词法 `lex.ael`/`slex.ael`、运行时 `runtime.ael`、入口 `s1_main.ael`、内部测试宿主、命名校验 `hlo.ael`、示例 `sample.ael` |
| `lib/` | 标准库：`buf/dyn/fmt/io/json/math/str/trig/txt.ael` |
| `tests/` | 语言、借用检查、库、布局、内核用例，配 `.out`/`.expect`/`.ila` 对照结果 |
| `scripts/` | 构建、自举定点和三条验收链 |
| `tools/` | 语言层小程序（`grep`/`wc`）和 Mach-O 辅助工具 |

## 构建和测试

- 自举定点：`scripts/build.sh`，两级自举，`cmp` 比对 `s1` 和 `stage2`，一致即到定点。
- 回归：`tests/run.sh`，默认跑纯可执行链；`--all` 三条链全跑。

脚本里现在还是旧的 `s1/...` 路径，等跨仓相对路径对接之后生效。

## 几点说明

- 编译器本体纯 Aelir，不混别的语言，不用宏。
- 本仓只放编译器和标准库，不带应用源码。

## 许可

AL-2.6。`LICENSE` 是中文正本，`LICENSE.en` 只是英译方便阅读，有出入以中文为准。
