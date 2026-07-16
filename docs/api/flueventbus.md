# FluEventBus 事件总线

`FluEventBus` 是一个全局事件总线，用于组件之间的解耦通信。

## 基本概念

事件总线允许：
- 发布事件到全局
- 订阅特定事件
- 跨组件通信
- 解耦组件依赖

## FluEvent 组件

`FluEvent` 用于订阅事件。

### 基本用法

```qml
FluEvent {
    name: "themeChanged"
    onTriggered: function(data) {
        console.log("主题已更改:", data.theme)
    }
}
```

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| name | string | 事件名称 |
| enabled | bool | 是否启用 |

## 发布事件

使用 `FluEventBus.post()` 发布事件：

```qml
FluButton {
    text: "切换主题"
    onClicked: {
        FluTheme.darkMode = FluTheme.dark ? 
            FluThemeType.Light : FluThemeType.Dark
        
        // 发布事件
        FluEventBus.post("themeChanged", {
            theme: FluTheme.dark ? "dark" : "light"
        })
    }
}
```

## 订阅事件

在需要响应事件的组件中添加 `FluEvent`：

```qml
FluPage {
    FluEvent {
        name: "themeChanged"
        onTriggered: function(data) {
            showInfo("主题已切换为: " + data.theme)
        }
    }
}
```

## 禁用事件监听

```qml
FluEvent {
    name: "notification"
    enabled: false  // 暂时禁用
    onTriggered: function(data) {
        // 不会被触发
    }
}
```

## 完整示例

### 发布者组件

```qml
// Publisher.qml
import QtQuick 2.15
import FluentUI 1.0

FluFrame {
    padding: 20
    
    Column {
        spacing: 15
        
        FluText {
            text: "事件发布者"
            font: FluTextStyle.Subtitle
        }
        
        FluButton {
            text: "发送通知"
            onClicked: {
                FluEventBus.post("notification", {
                    title: "新消息",
                    message: "您有一条新消息",
                    time: new Date().toLocaleTimeString()
                })
            }
        }
        
        FluButton {
            text: "发送数据更新"
            onClicked: {
                FluEventBus.post("dataUpdated", {
                    count: Math.floor(Math.random() * 100)
                })
            }
        }
    }
}
```

### 订阅者组件

```qml
// Subscriber.qml
import QtQuick 2.15
import FluentUI 1.0

FluFrame {
    padding: 20
    
    property string lastNotification: ""
    property int dataCount: 0
    
    // 订阅通知事件
    FluEvent {
        name: "notification"
        onTriggered: function(data) {
            lastNotification = data.title + ": " + data.message
            showInfo(lastNotification)
        }
    }
    
    // 订阅数据更新事件
    FluEvent {
        name: "dataUpdated"
        onTriggered: function(data) {
            dataCount = data.count
        }
    }
    
    Column {
        spacing: 15
        
        FluText {
            text: "事件订阅者"
            font: FluTextStyle.Subtitle
        }
        
        FluText {
            text: "最后通知: " + (lastNotification || "无")
        }
        
        FluText {
            text: "数据计数: " + dataCount
        }
    }
}
```

### 主页面

```qml
// EventBusDemo.qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("事件总线")
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        Publisher {
            Layout.fillWidth: true
        }
        
        Subscriber {
            Layout.fillWidth: true
        }
        
        Subscriber {
            Layout.fillWidth: true
        }
    }
}
```

## 使用场景

1. **主题切换通知** - 当主题改变时通知所有组件
2. **用户登录/登出** - 通知需要更新状态的组件
3. **数据刷新** - 通知列表组件刷新数据
4. **全局消息** - 显示全局通知或警告

## 注意事项

- 事件名称应该是唯一且有意义的
- 避免过度使用事件总线，简单的父子通信使用属性绑定
- 组件销毁时 FluEvent 会自动取消订阅

## 下一步

- [FluTools 工具类](./flutools.md)
- [FluRouter 路由](./flurouter.md)

