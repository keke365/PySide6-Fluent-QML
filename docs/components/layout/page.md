# 页面 FluPage

FluentUI 提供了多种页面容器组件。

## FluPage

基础页面容器，用于承载页面内容。

### 基本用法

```qml
FluPage {
    title: "页面标题"
    
    // 页面内容
    FluText {
        text: "这是页面内容"
    }
}
```

### 属性

| 属性 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| title | string | "" | 页面标题 |
| launchMode | int | Standard | 页面启动模式 |

### 启动模式

与窗口类似，页面也支持启动模式：

```qml
FluPage {
    title: "设置"
    launchMode: FluPageType.SingleTask
}
```

## FluScrollablePage

可滚动的页面容器，适用于内容较多的页面。

### 基本用法

```qml
FluScrollablePage {
    title: "可滚动页面"
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        FluText { text: "内容 1" }
        FluText { text: "内容 2" }
        FluText { text: "内容 3" }
        // 更多内容...
    }
}
```

### 属性

| 属性 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| title | string | "" | 页面标题 |
| leftPadding | int | 10 | 左边距 |
| rightPadding | int | 10 | 右边距 |
| topPadding | int | 0 | 上边距 |
| bottomPadding | int | 0 | 下边距 |

### 自定义边距

```qml
FluScrollablePage {
    title: "自定义边距"
    leftPadding: 20
    rightPadding: 20
    topPadding: 10
    bottomPadding: 10
    
    // 内容
}
```

## FluContentPage

带有标题区域的内容页面。

```qml
FluContentPage {
    title: "内容页面"
    
    // 页面内容
}
```

## 页面导航

### 在 NavigationView 中使用

```qml
FluNavigationView {
    id: nav
    
    items: FluObject {
        FluPaneItem {
            title: "首页"
            url: "qrc:/pages/Home.qml"
            onTap: nav.push(url)
        }
    }
}
```

### 页面间传递参数

```qml
// 导航时传递参数
nav.push("qrc:/pages/Detail.qml", {id: 123, name: "测试"})

// 在目标页面接收参数
FluScrollablePage {
    property var argument: ({})
    
    Component.onCompleted: {
        console.log("ID:", argument.id)
        console.log("Name:", argument.name)
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    id: page
    title: qsTr("示例页面")
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        // 页面标题
        FluText {
            text: page.title
            font: FluTextStyle.Title
        }
        
        // 内容区域
        FluFrame {
            Layout.fillWidth: true
            padding: 20
            
            ColumnLayout {
                spacing: 15
                
                FluText {
                    text: "这是一个可滚动页面示例"
                    font: FluTextStyle.Body
                }
                
                FluButton {
                    text: "点击按钮"
                    onClicked: {
                        showSuccess("按钮被点击了！")
                    }
                }
            }
        }
        
        // 更多内容
        Repeater {
            model: 10
            
            FluFrame {
                Layout.fillWidth: true
                padding: 20
                
                FluText {
                    text: "内容块 " + (index + 1)
                }
            }
        }
    }
}
```

## 下一步

- [导航视图 NavigationView](./navigationview.md)
- [窗口 FluWindow](./window.md)

