# Build trigger

编辑本文件并提交即可重新触发构建（GitHub Actions 会用 macOS 机器编译 CarWithin 1.0.6 + 雅迪 5 寸，产出 unsigned IPA 并发 Release）。

默认源码地址写在 `.github/workflows/build-ipa.yml` 的 `DEFAULT_SRC`；也可以在 Actions 里手动运行 `Build CarWithin IPA` 并填 `src`。

- build #1 2026-11-29：macos-14 标签已不被支持，run 秒级 cancelled
- build #2 2026-11-29：同上
- build #3 2026-11-29：改用 macos-latest
