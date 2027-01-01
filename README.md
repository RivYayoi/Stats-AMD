# Stats AMD

在 macOS 上用 Stats 3.1.6 展示 AMDZenPM 提供的 Ryzen 温度和功耗。适用于已加载 AMDZenPM、但 VirtualSMC 没有提供 CPU 温度和功耗的机器。已在 Ryzen 9 8940HX、macOS 26.7.5、AMDZenPM 0.0.5 上验证五项读数能实时刷新。

## 使用

1. 在终端运行 `ioreg -r -c AMDZenPM -l -w0 | grep '"Sensors"'`，确认存在传感器字典且多次读取时 Seq 递增。
2. [从 GitHub Releases 下载最新版 Stats AMD](https://github.com/RivYayoi/Stats-AMD/releases/latest)。在 **Assets** 中下载应用压缩包和同名的 `.zip.sha256` 文件，按发布页说明校验。
3. 退出原版 Stats，解压并将 `Stats AMD.app` 放到 `~/Applications`。此 x86_64 构建使用本地临时签名，未经 Apple 公证。其他机器建议从源码构建。
4. 打开 Stats AMD，在「传感器」中开启模块。菜单栏选用堆叠组件，勾选 CPU Tdie 和 CPU 封装功耗。偏好设置与原版分开，历史数据目录共用，请勿同时运行两版。

| 显示项 | AMDZenPM 字段 | 单位 |
| --- | --- | --- |
| CPU Tdie | Tdie_mC | °C |
| CPU CCD 1 和 CCD 2 | Tccd_mC 数组 | °C |
| CPU 封装功耗 | PackagePower_mW | W |
| CPU 核心总功耗 | CoresPower_mW | W |

封装功耗已包含核心功耗。补丁只读 IORegistry，每轮读取一次快照。不会修改 EFI、内核驱动或频率限制，也不提供风扇转速。启动时若驱动尚未提供数据，请在驱动就绪后重新打开应用。缺少单次采样时保留上一读数。

## 离线重建

需要 macOS 命令行开发工具和已安装的原版 `/Applications/Stats.app` 3.1.6。在仓库根目录运行以下命令。

```sh
/bin/zsh -f rebuild.zsh
```

脚本检查校验值，解开上游源码子集，应用 [传感器补丁](AMDZenPM.patch)，编译 Sensors.framework 并复用原版主程序、资源和其他框架。生成的副本位于终端输出的临时目录中，不会自动安装或修改登录项。副本省略桌面小组件扩展、登录辅助程序和特权助手。直接更新为原版会失去本补丁。回退时退出本机版，再打开原版即可。

## 来源

- [Stats v3.1.6](https://github.com/exelban/stats/tree/15584a028df8278ac7941f8afa215fb946d40d9a) 的 Kit、Modules/Sensors、SMC 和许可文件已归档。原作者 Serhiy Mytrovtsiy，见 [MIT 许可](LICENSE)。LevelDB 和 Snappy 许可位于归档内的 Kit/lldb 目录。
- [AMDZenPM](https://github.com/Dino-VN/AMDZen) 提供数据。本仓库不包含驱动、引导配置、用户偏好或历史读数。
