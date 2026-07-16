# 标签视图 TabView

`FluTabView` 是一个标签页组件，用于在多个页面之间切换。

## 基本用法

```qml
FluTabView {
    id: tabView
    
    Component.onCompleted: {
        tabView.appendTab("qrc:/pages/Tab1.qml", {title: "标签 1"})
        tabView.appendTab("qrc:/pages/Tab2.qml", {title: "标签 2"})
        tabView.appendTab("qrc:/pages/Tab3.qml", {title: "标签 3"})
    }
}
```

## 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| currentIndex | int | 当前选中的标签索引 |
| count | int | 标签数量 |
| closable | bool | 标签是否可关闭 |

## 方法

### appendTab

添加新标签页。

```qml
tabView.appendTab(url, options)
```

参数：
- `url`: 页面 QML 文件路径
- `options`: 选项对象，包含 `title`（标题）等

### insertTab

在指定位置插入标签页。

```qml
tabView.insertTab(index, url, options)
```

### removeTab

移除指定索引的标签页。

```qml
tabView.removeTab(index)
```

### setTabTitle

设置标签标题。

```qml
tabView.setTabTitle(index, "新标题")
```

## 可关闭标签

```qml
FluTabView {
    closable: true
    
    onTabClosed: function(index) {
        console.log("关闭了标签:", index)
    }
}
```

## 动态添加标签

```qml
FluTabView {
    id: tabView
}

FluButton {
    text: "添加标签"
    onClicked: {
        var count = tabView.count + 1
        tabView.appendTab("qrc:/pages/NewTab.qml", {
            title: "标签 " + count
        })
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("标签视图")
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        FluFrame {
            Layout.fillWidth: true
            Layout.preferredHeight: 400
            padding: 0
            
            ColumnLayout {
                anchors.fill: parent
                spacing: 0
                
                RowLayout {
                    Layout.fillWidth: true
                    Layout.margins: 10
                    
                    FluButton {
                        text: "添加标签"
                        onClicked: {
                            var count = tabView.count + 1
                            tabView.appendTab(
                                "qrc:/pages/TabContent.qml",
                                {title: "标签 " + count}
                            )
                        }
                    }
                }
                
                FluTabView {
                    id: tabView
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    closable: true
                    
                    Component.onCompleted: {
                        appendTab("qrc:/pages/Tab1.qml", {title: "首页"})
                        appendTab("qrc:/pages/Tab2.qml", {title: "文档"})
                        appendTab("qrc:/pages/Tab3.qml", {title: "设置"})
                    }
                    
                    onTabClosed: function(index) {
                        showInfo("关闭了标签 " + (index + 1))
                    }
                }
            }
        }
    }
}
```

## 标签页内容

标签页内容可以是任意 QML 组件：

```qml
// TabContent.qml
import QtQuick 2.15
import FluentUI 1.0

FluPage {
    property var argument: ({})
    
    FluText {
        anchors.centerIn: parent
        text: argument.title || "标签内容"
        font: FluTextStyle.Title
    }
}
```

## 下一步

- [树视图 TreeView](./treeview.md)
- [面包屑 BreadcrumbBar](./breadcrumbbar.md)

