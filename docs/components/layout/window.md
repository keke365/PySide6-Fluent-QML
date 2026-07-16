# 窗口 FluWindow

`FluWindow` 是 FluentUI 的主窗口组件，提供了 Fluent Design 风格的窗口框架。

## 基本用法

```qml
import FluentUI 1.0

FluWindow {
    id: window
    width: 800
    height: 600
    title: "我的应用"
}
```

## 属性

| 属性 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| title | string | "" | 窗口标题 |
| launchMode | int | Standard | 启动模式 |
| appBar | Component | null | 自定义标题栏 |
| autoMaximize | bool | false | 启动时自动最大化 |
| autoCenter | bool | true | 启动时自动居中 |
| autoVisible | bool | true | 启动时自动显示 |
| fixSize | bool | false | 固定窗口大小 |

## 启动模式

`FluWindowType` 提供了四种启动模式：

| 模式 | 值 | 说明 |
|------|-----|------|
| Standard | 0 | 标准模式，每次创建新窗口 |
| SingleTask | 1 | 单任务模式，如果窗口已存在则激活 |
| SingleInstance | 2 | 单实例模式，关闭旧窗口创建新窗口 |
| SingleTop | 3 | 栈顶模式 |

```qml
FluWindow {
    launchMode: FluWindowType.SingleTask
}
```

## 自定义标题栏

```qml
FluWindow {
    appBar: FluAppBar {
        title: "自定义标题栏"
        showMinimize: true
        showMaximize: true
        showClose: true
    }
}
```

## 消息提示方法

FluWindow 提供了多种消息提示方法：

```qml
FluWindow {
    id: window
    
    FluButton {
        text: "显示消息"
        onClicked: {
            // 成功提示
            window.showSuccess("操作成功！")
            
            // 信息提示
            window.showInfo("这是一条信息")
            
            // 警告提示
            window.showWarning("请注意！")
            
            // 错误提示
            window.showError("操作失败！")
            
            // 加载提示
            window.showLoading("加载中...")
        }
    }
}
```

### 隐藏加载提示

```qml
window.showLoading("加载中...")
// 异步操作完成后
window.hideLoading()
```

## FluWindowDialog

对话框窗口，用于显示模态对话框。

```qml
FluWindowDialog {
    id: dialog
    title: "对话框标题"
    width: 400
    height: 300
    
    // 对话框内容
    FluText {
        text: "这是对话框内容"
    }
}

// 显示对话框
FluButton {
    text: "打开对话框"
    onClicked: dialog.show()
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluWindow {
    id: window
    width: 1000
    height: 680
    title: "FluentUI 示例应用"
    launchMode: FluWindowType.SingleTask
    autoCenter: true
    
    // 使用导航视图作为主要内容
    FluNavigationView {
        anchors.fill: parent
        title: "我的应用"
        
        items: FluObject {
            FluPaneItem {
                title: "首页"
                icon: FluentIcons.Home
                url: "qrc:/pages/Home.qml"
                onTap: navigationView.push(url)
            }
        }
        
        footerItems: FluObject {
            FluPaneItem {
                title: "设置"
                icon: FluentIcons.Settings
                url: "qrc:/pages/Settings.qml"
                onTap: navigationView.push(url)
            }
        }
    }
    
    // 消息提示示例
    Component.onCompleted: {
        showInfo("欢迎使用 FluentUI！")
    }
}
```

## 多窗口管理

使用 `FluRouter` 管理多窗口：

```qml
// 注册路由
Component.onCompleted: {
    FluRouter.routes = {
        "/": "qrc:/MainWindow.qml",
        "/settings": "qrc:/SettingsWindow.qml"
    }
}

// 导航到新窗口
FluButton {
    text: "打开设置"
    onClicked: {
        FluRouter.navigate("/settings", {theme: "dark"})
    }
}
```

## 下一步

- [页面 FluPage](./page.md)
- [导航视图 NavigationView](./navigationview.md)

