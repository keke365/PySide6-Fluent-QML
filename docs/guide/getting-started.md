# 快速开始

本指南将帮助您快速上手 PySide6-FluentUI-QML。

## 环境要求

- Python 3.8+
- PySide6 6.0+

## 安装

### 使用 pip 安装

```bash
pip install PySide6-FluentUI-QML
```

### 从源码安装

```bash
git clone https://github.com/your-repo/PySide6-FluentUI-QML.git
cd PySide6-FluentUI-QML
pip install -e .
```

## 创建第一个应用

### 1. 项目结构

推荐的项目结构如下：

```
my_app/
├── main.py              # Python 入口文件
├── qml/
│   ├── main.qml         # 主窗口 QML
│   └── pages/           # 页面目录
│       └── Home.qml
└── resources/           # 资源文件
    └── images/
```

### 2. 创建 Python 入口文件

```python
# main.py
import sys
from PySide6.QtCore import QUrl
from PySide6.QtQml import QQmlApplicationEngine
from PySide6.QtWidgets import QApplication
from PySide6.QtQuickControls2 import QQuickStyle
from FluentUI import FluentUI

def main():
    # 创建应用程序
    app = QApplication(sys.argv)
    
    # 设置应用程序信息
    app.setOrganizationName("MyCompany")
    app.setApplicationName("MyFluentApp")
    
    # 创建 QML 引擎
    engine = QQmlApplicationEngine()
    
    # 注册 FluentUI 组件（必须在加载 QML 之前调用）
    FluentUI.registerTypes(engine)
    
    # 加载主 QML 文件
    engine.load(QUrl.fromLocalFile("qml/main.qml"))
    
    if not engine.rootObjects():
        sys.exit(-1)
    
    sys.exit(app.exec())

if __name__ == "__main__":
    main()
```

### 3. 创建主窗口 QML

```qml
// qml/main.qml
import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluWindow {
    id: window
    width: 1000
    height: 680
    title: "我的 FluentUI 应用"
    
    // 启动模式：Standard, SingleTask, SingleInstance, SingleTop
    launchMode: FluWindowType.SingleTask
    
    FluNavigationView {
        id: nav_view
        anchors.fill: parent
        
        // 导航栏标题
        title: "FluentUI 示例"
        
        // 导航栏 Logo
        logo: "qrc:/images/logo.png"
        
        // 显示模式：Auto, Open, Compact, Minimal
        displayMode: FluNavigationViewType.Auto
        
        // 页面模式：Stack（堆栈）或 NoStack（无堆栈）
        pageMode: FluNavigationViewType.Stack
        
        // 导航项
        items: FluObject {
            FluPaneItem {
                title: qsTr("首页")
                icon: FluentIcons.Home
                url: "qrc:/pages/Home.qml"
                onTap: { nav_view.push(url) }
            }
            
            FluPaneItemExpander {
                title: qsTr("设置")
                icon: FluentIcons.Settings
                
                FluPaneItem {
                    title: qsTr("主题")
                    url: "qrc:/pages/Theme.qml"
                    onTap: { nav_view.push(url) }
                }
            }
        }
        
        // 底部导航项
        footerItems: FluObject {
            FluPaneItem {
                title: qsTr("关于")
                icon: FluentIcons.Info
                url: "qrc:/pages/About.qml"
                onTap: { nav_view.push(url) }
            }
        }
    }
}
```

### 4. 创建页面

```qml
// qml/pages/Home.qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("首页")
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        FluText {
            text: qsTr("欢迎使用 FluentUI！")
            font: FluTextStyle.Title
        }
        
        FluFrame {
            Layout.fillWidth: true
            Layout.preferredHeight: 100
            padding: 20
            
            ColumnLayout {
                anchors.fill: parent
                
                FluText {
                    text: qsTr("这是一个示例页面")
                }
                
                FluButton {
                    text: qsTr("点击我")
                    onClicked: {
                        showSuccess(qsTr("按钮被点击了！"))
                    }
                }
            }
        }
    }
}
```

### 5. 运行应用

```bash
python main.py
```

## 下一步

- [项目集成](./integration.md) - 了解如何将 FluentUI 集成到现有项目
- [主题配置](../theme/theme.md) - 自定义应用主题
- [组件文档](../components/basic-input/buttons.md) - 查看所有可用组件

