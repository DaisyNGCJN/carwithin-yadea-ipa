# Build trigger

编辑本文件并提交即可重新触发构建（GitHub Actions 用 macOS 机器编译 CarWithin 1.0.6 + 雅迪 5 寸，产出 unsigned IPA 并发 Release）。

- build #1 2026-11-29：macos-14 已不被支持，秒级 cancelled
- build #2 2026-11-29：同上
- build #3 2026-11-29：改用 macos-latest，xcodebuild 失败（无日志可读）
- build #4 2026-11-29：失败时把摘要推到 diag/ 目录
