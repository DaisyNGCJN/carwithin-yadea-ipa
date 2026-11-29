# Build trigger

编辑本文件并提交即可重新触发构建（GitHub Actions 会用 macos-14 编译 CarWithin 1.0.6 + 雅迪 5 寸，产出 unsigned IPA 并发 Release）。

默认源码地址写在 `.github/workflows/build-ipa.yml` 的 `DEFAULT_SRC`；也可以在 Actions 里手动运行 `Build CarWithin IPA` 并填 `src`。

第 1 次触发：2026-11-29 build #1（失败，无日志）
第 2 次触发：2026-11-29 build #2（带诊断）
