# FluRouter 路由

`FluRouter` 是一个全局单例，用于管理多窗口应用的路由和导航。

## 基本概念

FluRouter 提供了类似于 Web 应用的路由功能，可以：
- 注册路由映射
- 在窗口之间导航
- 传递参数
- 管理窗口生命周期

## 注册路由

在应用启动时注册路由：

```qml
FluWindow {
    Component.onCompleted: {
        FluRouter.routes = {
            "/": "qrc:/qml/MainWindow.qml",
            "/settings": "qrc:/qml/SettingsWindow.qml",
            "/about": "qrc:/qml/AboutWindow.qml",
            "/hotload": "qrc:/qml/HotLoadWindow.qml"
        }
    }
}
```

## 导航

### 基本导航

```qml
FluButton {
    text: "打开设置"
    onClicked: {
        FluRouter.navigate("/settings")
    }
}
```

### 带参数导航

```qml
FluButton {
    text: "打开详情"
    onClicked: {
        FluRouter.navigate("/detail", {
            id: 123,
            title: "示例标题"
        })
    }
}
```

### 在目标窗口接收参数

```qml
// DetailWindow.qml
FluWindow {
    property var argument: ({})
    
    Component.onCompleted: {
        console.log("ID:", argument.id)
        console.log("标题:", argument.title)
    }
}
```

## 窗口启动模式

窗口的 `launchMode` 属性影响路由行为：

| 模式 | 说明 |
|------|------|
| Standard (0) | 每次导航创建新窗口 |
| SingleTask (1) | 如果窗口已存在，激活并更新参数 |
| SingleInstance (2) | 关闭旧窗口，创建新窗口 |

```qml
FluWindow {
    launchMode: FluWindowType.SingleTask
}
```

## 窗口管理

### 获取所有窗口

```qml
var windows = FluRouter.windows
console.log("窗口数量:", windows.length)
```

### 退出应用

```qml
FluButton {
    text: "退出"
    onClicked: {
        FluRouter.exit(0)  // 退出码 0
    }
}
```

## 完整示例

### 主窗口

```qml
// MainWindow.qml
import QtQuick 2.15
import FluentUI 1.0

FluWindow {
    id: mainWindow
    width: 800
    height: 600
    title: "主窗口"
    launchMode: FluWindowType.SingleTask
    
    Component.onCompleted: {
        // 注册路由
        FluRouter.routes = {
            "/": "qrc:/qml/MainWindow.qml",
            "/settings": "qrc:/qml/SettingsWindow.qml",
            "/about": "qrc:/qml/AboutWindow.qml"
        }
    }
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        FluButton {
            text: "打开设置"
            onClicked: {
                FluRouter.navigate("/settings", {
                    theme: FluTheme.dark ? "dark" : "light"
                })
            }
        }
        
        FluButton {
            text: "关于"
            onClicked: {
                FluRouter.navigate("/about")
            }
        }
        
        FluButton {
            text: "退出应用"
            onClicked: {
                FluRouter.exit(0)
            }
        }
    }
}
```

### 设置窗口

```qml
// SettingsWindow.qml
import QtQuick 2.15
import FluentUI 1.0

FluWindow {
    id: settingsWindow
    width: 600
    height: 400
    title: "设置"
    launchMode: FluWindowType.SingleTask
    
    property var argument: ({})
    
    Column {
        anchors.centerIn: parent
        spacing: 20
        
        FluText {
            text: "当前主题: " + (argument.theme || "未知")
            font: FluTextStyle.Title
        }
        
        FluToggleSwitch {
            text: "深色模式"
            checked: FluTheme.dark
            onClicked: {
                FluTheme.darkMode = checked ? 
                    FluThemeType.Dark : FluThemeType.Light
            }
        }
        
        FluButton {
            text: "关闭"
            onClicked: settingsWindow.close()
        }
    }
}
```

## 下一步

- [FluEventBus 事件总线](./flueventbus.md)
- [FluTools 工具类](./flutools.md)

