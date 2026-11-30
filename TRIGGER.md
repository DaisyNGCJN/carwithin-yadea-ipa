# Build trigger

编辑本文件并提交即可重新触发构建。

- #1 #2：macos-14 已不支持（秒级 cancelled）
- #3：connect 被实例方法遮蔽
- #4：加 diag/ 诊断推送
- #5：成功（缺 MFi 身份文件）
- #6：嵌入 certificate.p7b / leaf.cer / private.x963 后成功（实车报「报文头不匹配：59 44 4C」）
- #7：接受 ``YDL`` 与 ``YD<`` 两种报文头（patches/0002-magic-variants.patch）
- #8：连上雅迪热点自动启动本机 CarPlay 并投屏；0x10 握手按次重试；carwithin://yadea-autostart 供快捷指令拉起（patches/0003-yadea-wifi-autostart.patch）
- #9：自动启动开关挪到「输出设置 → 雅迪 5 寸」；身份文件缺失可在 App 的 Documents 手动导入（0004）；工作流改用可下载的 IDENTITY_IPA 并缺文件即失败
- #10：新增 carwithin://yadea-stop，配蓝牙断开/离开位置自动化下车停投屏；60 秒冷却 + 后台待命暂停（patches/0005-yadea-stop-intent.patch）
- #11：构建机从 macos-latest（arm64）换成 macos-15-intel（x86_64）；macos-13 已于 2025-12-04 退役，macos-15-intel 是官方 Intel 替代标签，可用到 2027-08
- #12：修 Xcode 16.4 类型检查超时——`YadeaProtocol.timePayload()` 的 8 元素数组字面量拆成独立变量（patches/0006-timepayload-typecheck.patch）。#11 的失败与构建机架构无关
