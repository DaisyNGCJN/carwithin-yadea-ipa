# carwithin-yadea-ipa

CarWithin 1.0.6 + 雅迪 5 寸仪表投屏协议移植；用 GitHub Actions（macos-14）构建未签名 IPA，自带 1.0.5 包里那份 MFi 配件身份。

## 这个仓库做什么

- 从固定源码包（`DEFAULT_SRC`）拉取 CarWithin 1.0.6；
- 依次打 `patches/*.patch`，补上雅迪仪表所需的改动；
- 用 `xcodebuild` 编出未签名 `.app`，把 `certificate.p7b` / `leaf.cer` / `private.x963` 三个 MFi 身份文件从能用的 1.0.5 包里拷进 App 根目录，打成 `.ipa` 发 Release。

产物需要自己在设备侧签名（TrollStore / AltStore / 自签工具）。签名方式必须能保留 App 根目录的附加文件，否则内置身份会失效。

## 补丁

| 补丁 | 作用 |
| --- | --- |
| `0001-darwin-posix.patch` | `bind` / `connect` 与 `YadeaConnection` 的实例方法重名，显式写成 `Darwin.bind` / `Darwin.connect` |
| `0002-magic-variants.patch` | 同时接受 `YD<`（59 44 3C）与部分仪表回的 `YDL`（59 44 4C）报文头 |
| `0003-yadea-wifi-autostart.patch` | 连上雅迪热点后自动启动本机 CarPlay 并投屏；连接失败自动重试；`carwithin://yadea-autostart` 供快捷指令拉起 |
| `0004-mfi-identity-fallback.patch` | 包里没嵌身份时，允许把三个身份文件丢进 App 的 Documents 手动导入一次（不再依赖启动参数） |
| `0005-yadea-stop-intent.patch` | 新增 `carwithin://yadea-stop`：快捷指令「蓝牙断开 / 离开位置」自动停投屏并收起后台待命，60 秒冷却防反弹 |

## 0003：雅迪 Wi-Fi 自动启动

装好之后在 App 里：

1. 「设置 → 当前输出」选 **雅迪 5 寸**；
2. 「Wi-Fi 与网络」填一次热点名（`YD…ICM`）和密码，存成预设；系统里先手动加入该热点一次，让 iOS 记住（之后靠近会自动回连）；
3. 「输出设置 → 雅迪 5 寸 → 连上 Wi-Fi 自动启动」打开 **连上雅迪 Wi-Fi 自动启动** 和 **后台待命**；
4. 需要的话点 **立即探测并启动** 现场验证一次。

工作方式：

- App 每 3 秒（`NWPathMonitor` 报网络变化时立刻）探测 `192.168.7.1:8888`：连上后发一条只校准时间的 `0x1F`，收到 `YD` 开头的报文即确认；仪表静默时退回看 SSID 是否 `YD` 开头、`ICM` 结尾；
- 确认后走和手动启动完全相同的路径（`toggleReceiver` → `receiver.start(identity:)`），用的就是包里内置的 MFi 配件身份，没有绕开认证；
- 失败退避 12 秒；仪表没打开投屏页面时 `0x10` 握手最多重试 8 次、间隔 2 秒，不用手动重启 CarPlay；
- 「后台待命」靠静音音频让进程常驻，因此锁屏放口袋也能发现热点变化，代价是耗电。

### iOS 的硬限制

iOS 不允许第三方 App 因为「连上某个 Wi-Fi」被系统拉起。能做到的只有：

1. App 在前台 —— 直接自动启动；
2. App 在后台待命 —— 自动启动；
3. App 被系统清掉 —— 用「快捷指令 → 自动化 → Wi-Fi → 连接到仪表热点 → 打开 URL `carwithin://yadea-autostart`」，`SceneDelegate` 收到后冷启动并立刻探测一次。

### 下车自动停止

`carwithin://yadea-stop` 挂在「蓝牙断开」或「离开位置」自动化上，触发后立刻结束投屏（`stop()`）、收掉静音播放、把后台待命标为暂停，并进入 60 秒冷却，避免 URL 冷启动的探针马上又把投屏拉回去。等网络真正变化（下次连上仪表热点）自动恢复待命。

配置：「快捷指令 → 自动化 → 新建 → 蓝牙 → 选车机 → 已断开」（或「离开 → 选停车点」）→ 动作「打开 URL」→ 填 `carwithin://yadea-stop`。

## MFi 配件身份

这个 App 的每一种输出都是「在本机拉起 CarPlay，再把画面转发给仪表」，iPhone 在 iAP2/SAP 认证里是**被当作配件**的一方，所以必须出示一份 Apple 签发的 MFi 配件证书链 + 对应私钥（`certificate.p7b` / `leaf.cer` / `private.x963`）。这份材料不能进源码仓库（`AccessoryIdentity.swift` 里也写明 no identity is embedded in this source file），只能打包时从一份能用的包里拷进去。

缺了它会怎样：启动后状态显示「尚未导入有效的 MFi 身份」，`启动本机 CarPlay` 按钮是灰的——不是 Wi-Fi 或协议的问题。

打包时补身份（三条路任选）：

```bash
# A. 直接修一个已经编好的 unsigned IPA（最省事，改动只发生在包里）
./scripts/embed-identity.sh 你的包.ipa 带身份的包.ipa
# 产物：你的包-mfi.ipa，重签后安装

# B. 手工拷：解包后把三个文件放进 Payload/*.app/ 再压回去
# C. 让 CI 干：工作流的 Package IPA 步骤会自动从 IDENTITY_IPA 里取
```

`IDENTITY_IPA` 原来指向的短链已失效（404），现在改为指向本仓库第一个成功构建的 Release 资产；该步骤也改成缺任一文件就直接失败，避免再发出「能装但用不了」的包。

装好之后如果还是缺身份：0004 之后可以直接把三个文件放进 App 的 Documents（开了文件共享，「文件」App › 我的 iPhone › CarWithin 可见），下次启动会自动导入并写进 Keychain。Keychain 条目名是固定的 `local.tds.carkit.mfi-identity`，所以同一台设备上装过一次带身份的包，之后只要签名主体不变，换包也不用重新导入。

## 状态

- 0001 / 0002 的报文头判定已在实车触发过（见 `TRIGGER.md`）。
- 0003 尚未实车验证：自动启动、锁屏后重连、握手重试都需要对应仪表和固件实测。从后台新建 CarPlay 会话依赖私有接口行为，建议先在前台启动一次确认出画，再依赖后台待命重连。

## 触发构建

编辑 `TRIGGER.md` 并提交（`main` 分支），或手动跑 `Build CarWithin IPA` 工作流。构建成功后 Release 里会有 `CarWithin-yadea5-unsigned.ipa`。
