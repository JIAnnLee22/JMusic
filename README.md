# JMusic -- KMP + CMP打造的跨端音乐软件
这个项目主要是使用kotlin跨平台能力打造跨平台音乐软件；安卓（主要开发方向）、桌面（主要是Linux）、ios（计划外，无开发环境）；KMP真是好文明，要是桌面端能编译成Native就好了。

## 基础框架
- KMP + CMP共享逻辑与UI
- 数据库 Room KMP
- 简单键值对 DataStore KMP
- 依赖注入 Koin
- 图片加载 Coil 3
- 网络请求 Ktor

## 平台差异
- 安卓 Media3
- Linux FFmpeg/VLCJ/JavaFx Media

## Nix 开发环境
支持 `x86_64-linux` 上的 Android 和 Compose Desktop 开发。启用 Nix 的 `nix-command` 和 `flakes` 后，在项目根目录运行：

```sh
nix develop
kotlin build -m androidApp       # 构建 Android Debug APK
kotlin build -m desktopApp       # 构建 Linux 桌面模块
kotlin run -m desktopApp --no-compose-hot-reload
```

Flake 固定了 JDK 25 和 Kotlin Toolchain 0.15.0，并提供 `adb`。Android 构建优先使用 `ANDROID_HOME`（未设置时用 `ANDROID_SDK_ROOT`）指向的可写 SDK，否则使用 `~/Android/Sdk-kotlin-toolchain`，不会修改只读的 Nix SDK。首次构建需要联网下载 Maven 依赖及缺失的 Android SDK 组件（默认平台 37.2、Build Tools 37.0.0），并可能需要接受 Android SDK 许可。NixOS 上运行 Kotlin Toolchain 下载的 Android 原生工具需要系统启用 `programs.nix-ld.enable = true;`。iOS 构建仍需 macOS 和 Xcode，不在此开发环境的支持范围内。

## 待办事项
- 本地音乐播放

