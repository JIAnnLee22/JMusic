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

## 待办事项
- 本地音乐播放

