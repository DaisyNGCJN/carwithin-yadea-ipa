# Build trigger

编辑本文件并提交即可重新触发构建。

- #1 #2：macos-14 标签已不被支持（秒级 cancelled）
- #3：macos-latest，xcodebuild 报错：`use of 'connect' refers to instance method`
- #4：加上 diag/ 诊断推送
- #5：patches/0001-darwin-posix.patch（Darwin.bind / Darwin.connect）
