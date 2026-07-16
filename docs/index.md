# PySide6-FluentUI-QML 文档

欢迎使用 PySide6-FluentUI-QML！这是一个基于 PySide6 和 QML 的 Fluent Design 风格 UI 组件库。

## 项目简介

PySide6-FluentUI-QML 是一个将微软 Fluent Design 设计语言带入 PySide6/QML 开发的组件库。它提供了丰富的现代化 UI 组件，帮助开发者快速构建美观、一致的桌面应用程序。

### 特性

- 🎨 **Fluent Design 风格** - 完整实现微软 Fluent Design 设计语言
- 🌓 **深色/浅色主题** - 内置主题切换支持，可跟随系统设置
- 🎯 **丰富的组件** - 提供按钮、输入框、对话框、导航等 80+ 组件
- 🔧 **高度可定制** - 支持自定义主题色、字体等样式
- 📦 **易于集成** - 简单的 API 设计，快速集成到现有项目
- 🖥️ **跨平台支持** - 支持 Windows、macOS、Linux

## 快速开始

### 安装

```bash
pip install PySide6-FluentUI-QML
```

### 基本使用

1. **创建 Python 入口文件**

```python
import sys
from PySide6.QtCore import QUrl
from PySide6.QtQml import QQmlApplicationEngine
from PySide6.QtWidgets import QApplication
from FluentUI import FluentUI

if __name__ == "__main__":
    app = QApplication(sys.argv)
    engine = QQmlApplicationEngine()
    
    # 注册 FluentUI 组件
    FluentUI.registerTypes(engine)
    
    # 加载 QML 文件
    engine.load(QUrl.fromLocalFile("main.qml"))
    
    if not engine.rootObjects():
        sys.exit(-1)
    
    sys.exit(app.exec())
```

2. **创建 QML 界面文件**

```qml
import QtQuick 2.15
import QtQuick.Controls 2.15
import FluentUI 1.0

FluWindow {
    id: window
    width: 800
    height: 600
    title: "我的 FluentUI 应用"
    
    FluNavigationView {
        anchors.fill: parent
        title: "FluentUI 示例"
        
        FluPaneItem {
            title: "首页"
            icon: FluentIcons.Home
            url: "qrc:/pages/Home.qml"
        }
    }
}
```

## 文档目录

### 核心概念

- [项目介绍](./guide/introduction.md) - 项目概述和设计理念
- [快速开始](./guide/getting-started.md) - 安装和基本使用
- [项目集成](./guide/integration.md) - 如何将 FluentUI 集成到项目中
- [打包与部署](./guide/packaging.md) - 应用打包和发布

### 主题系统

- [主题配置](./theme/theme.md) - 主题设置和切换
- [颜色系统](./theme/colors.md) - 颜色定义和使用
- [字体样式](./theme/typography.md) - 文本样式系统

### 组件文档

#### 基础输入
- [按钮 Button](./components/basic-input/buttons.md)
- [复选框 CheckBox](./components/basic-input/checkbox.md)
- [单选按钮 RadioButton](./components/basic-input/radiobutton.md)
- [开关 ToggleSwitch](./components/basic-input/toggleswitch.md)
- [滑块 Slider](./components/basic-input/slider.md)

#### 表单控件
- [文本框 TextBox](./components/form/textbox.md)
- [日期选择器 DatePicker](./components/form/datepicker.md)
- [时间选择器 TimePicker](./components/form/timepicker.md)
- [颜色选择器 ColorPicker](./components/form/colorpicker.md)

#### 布局组件
- [窗口 FluWindow](./components/layout/window.md)
- [页面 FluPage](./components/layout/page.md)
- [导航视图 NavigationView](./components/layout/navigationview.md)

#### 弹窗和对话框
- [内容对话框 ContentDialog](./components/dialogs/contentdialog.md)
- [菜单 Menu](./components/dialogs/menu.md)
- [提示 InfoBar](./components/dialogs/infobar.md)

#### 导航组件
- [标签视图 TabView](./components/navigation/tabview.md)
- [树视图 TreeView](./components/navigation/treeview.md)
- [面包屑 BreadcrumbBar](./components/navigation/breadcrumbbar.md)

### 工具和 API

- [FluTools 工具类](./api/flutools.md)
- [FluRouter 路由](./api/flurouter.md)
- [FluEventBus 事件总线](./api/flueventbus.md)

## 示例项目

查看 `example` 目录获取完整的示例项目，包含所有组件的使用演示。

## 许可证

本项目基于 MIT 许可证开源。

