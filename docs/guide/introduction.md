# 项目介绍

## 什么是 PySide6-FluentUI-QML？

PySide6-FluentUI-QML 是一个基于 PySide6 和 QML 的现代化 UI 组件库，实现了微软 Fluent Design 设计语言。它为 Python 开发者提供了一套完整的、美观的桌面应用程序 UI 解决方案。

## 设计理念

### Fluent Design

Fluent Design 是微软推出的设计语言，强调以下核心原则：

- **光感 (Light)** - 使用光线引导用户注意力
- **深度 (Depth)** - 通过阴影和层次创建空间感
- **动效 (Motion)** - 流畅的动画增强交互体验
- **材质 (Material)** - 亚克力等材质效果
- **缩放 (Scale)** - 适应不同设备和屏幕尺寸

### 架构设计

PySide6-FluentUI-QML 采用 Python + QML 的混合架构：

```
┌─────────────────────────────────────┐
│           QML 界面层                 │
│  (FluWindow, FluButton, FluPage...) │
├─────────────────────────────────────┤
│         Python 后端层                │
│  (FluTheme, FluApp, FluTools...)    │
├─────────────────────────────────────┤
│           PySide6/Qt                 │
└─────────────────────────────────────┘
```

## 核心模块

### 1. FluentUI 主模块

`FluentUI` 是组件库的入口模块，负责注册所有 QML 组件：

```python
from FluentUI import FluentUI

# 注册所有 FluentUI 组件到 QML 引擎
FluentUI.registerTypes(engine)
```

### 2. FluTheme 主题管理

`FluTheme` 是一个单例对象，管理应用程序的主题设置：

- 深色/浅色模式切换
- 主题色自定义
- 动画效果开关
- 窗口模糊效果

### 3. FluApp 应用管理

`FluApp` 管理应用程序级别的设置：

- 窗口图标
- 系统标题栏设置
- 国际化支持

### 4. FluTools 工具类

`FluTools` 提供常用的工具方法：

- 剪贴板操作
- 文件路径处理
- 系统信息获取
- 加密哈希计算

### 5. FluRouter 路由管理

`FluRouter` 管理多窗口应用的路由：

- 窗口注册和导航
- 窗口启动模式
- 参数传递

## 组件分类

### 基础输入组件
- FluButton - 标准按钮
- FluFilledButton - 填充按钮
- FluTextButton - 文本按钮
- FluIconButton - 图标按钮
- FluCheckBox - 复选框
- FluRadioButton - 单选按钮
- FluToggleSwitch - 开关
- FluSlider - 滑块

### 表单组件
- FluTextBox - 文本输入框
- FluPasswordBox - 密码输入框
- FluMultilineTextBox - 多行文本框
- FluComboBox - 下拉选择框
- FluDatePicker - 日期选择器
- FluTimePicker - 时间选择器
- FluColorPicker - 颜色选择器

### 布局组件
- FluWindow - 主窗口
- FluWindowDialog - 对话框窗口
- FluPage - 页面容器
- FluScrollablePage - 可滚动页面
- FluNavigationView - 导航视图
- FluFrame - 框架容器
- FluExpander - 展开器

### 弹窗组件
- FluContentDialog - 内容对话框
- FluMenu - 菜单
- FluTooltip - 工具提示
- FluInfoBar - 信息栏
- FluSheet - 底部弹出面板

### 导航组件
- FluTabView - 标签视图
- FluTreeView - 树视图
- FluBreadcrumbBar - 面包屑导航
- FluPivot - 透视视图
- FluPagination - 分页器

### 数据展示
- FluTableView - 表格视图
- FluCarousel - 轮播图
- FluBadge - 徽章
- FluProgressBar - 进度条
- FluProgressRing - 进度环

### 图表组件
- FluChart - 图表（支持折线图、柱状图、饼图等）

## 下一步

- [快速开始](./getting-started.md) - 开始使用 FluentUI
- [项目集成](./integration.md) - 将 FluentUI 集成到您的项目

