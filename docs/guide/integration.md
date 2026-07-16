# 项目集成

本指南介绍如何将 PySide6-FluentUI-QML 集成到您的项目中。

## 安装方式

### 方式一：pip 安装（推荐）

```bash
pip install PySide6-FluentUI-QML
```

### 方式二：源码集成

将 `FluentUI` 目录复制到您的项目中：

```
your_project/
├── FluentUI/              # FluentUI 组件库
│   ├── __init__.py
│   ├── FluentUI.py
│   ├── FluTheme.py
│   ├── FluApp.py
│   ├── FluTools.py
│   └── imports/
│       └── FluentUI/
│           └── Controls/  # QML 组件
├── main.py
└── qml/
```

## 初始化配置

### 基本初始化

```python
import sys
from PySide6.QtCore import QUrl
from PySide6.QtQml import QQmlApplicationEngine
from PySide6.QtWidgets import QApplication
from FluentUI import FluentUI

app = QApplication(sys.argv)
engine = QQmlApplicationEngine()

# 注册 FluentUI 组件（必须在加载 QML 之前）
FluentUI.registerTypes(engine)

# 加载 QML
engine.load(QUrl.fromLocalFile("main.qml"))
```

### 配置应用图标

```python
from PySide6.QtGui import QIcon

app = QApplication(sys.argv)
app.setWindowIcon(QIcon(":/images/app_icon.png"))
```

### 配置 QML 导入路径

如果使用源码集成，需要添加导入路径：

```python
engine.addImportPath("./FluentUI/imports")
```

## QML 中使用

### 导入 FluentUI

```qml
import FluentUI 1.0
```

### 使用组件

```qml
import QtQuick 2.15
import FluentUI 1.0

FluWindow {
    width: 800
    height: 600
    
    FluButton {
        text: "Hello FluentUI"
        onClicked: console.log("Clicked!")
    }
}
```

## 资源文件配置

### 使用 Qt 资源系统

创建 `resources.qrc` 文件：

```xml
<!DOCTYPE RCC>
<RCC version="1.0">
    <qresource prefix="/">
        <file>qml/main.qml</file>
        <file>qml/pages/Home.qml</file>
        <file>images/logo.png</file>
    </qresource>
</RCC>
```

编译资源文件：

```bash
pyside6-rcc resources.qrc -o resources_rc.py
```

在 Python 中导入：

```python
import resources_rc  # 导入编译后的资源
```

### 使用文件路径

也可以直接使用文件路径：

```python
engine.load(QUrl.fromLocalFile("qml/main.qml"))
```

## 多窗口应用

### 配置路由

```python
# 在 Python 中无需额外配置
# 路由在 QML 中通过 FluRouter 管理
```

### QML 中配置路由

```qml
// main.qml
import FluentUI 1.0

FluWindow {
    Component.onCompleted: {
        // 注册路由
        FluRouter.routes = {
            "/": "qrc:/qml/MainWindow.qml",
            "/settings": "qrc:/qml/SettingsWindow.qml",
            "/about": "qrc:/qml/AboutWindow.qml"
        }
    }
}
```

### 导航到其他窗口

```qml
FluButton {
    text: "打开设置"
    onClicked: {
        FluRouter.navigate("/settings", {theme: "dark"})
    }
}
```

## 国际化支持

### 配置翻译

```python
from PySide6.QtCore import QTranslator, QLocale

translator = QTranslator()
translator.load(QLocale.system(), "myapp", "_", "translations")
app.installTranslator(translator)
```

### QML 中使用翻译

```qml
FluButton {
    text: qsTr("Click Me")  // 使用 qsTr() 标记可翻译文本
}
```

## 打包发布

### 使用 PyInstaller

```bash
pip install pyinstaller
pyinstaller --windowed --add-data "FluentUI:FluentUI" main.py
```

### 使用 Nuitka

```bash
pip install nuitka
nuitka --standalone --enable-plugin=pyside6 main.py
```

## 常见问题

### Q: 组件未找到

确保在加载 QML 之前调用 `FluentUI.registerTypes(engine)`。

### Q: 样式不正确

检查是否正确导入了 FluentUI：`import FluentUI 1.0`

### Q: 图标不显示

确保 FluentIcons 字体已正确加载，这在 `registerTypes` 时自动完成。

## 下一步

- [主题配置](../theme/theme.md) - 自定义应用主题
- [窗口组件](../components/layout/window.md) - 了解窗口配置

