# 树视图 TreeView

`FluTreeView` 是一个树形结构展示组件，用于显示层级数据。

## 基本用法

```qml
FluTreeView {
    id: treeView
    width: 300
    height: 400
    
    Component.onCompleted: {
        var data = [
            {
                title: "文件夹 1",
                children: [
                    {title: "文件 1.1"},
                    {title: "文件 1.2"}
                ]
            },
            {
                title: "文件夹 2",
                children: [
                    {title: "文件 2.1"}
                ]
            }
        ]
        treeView.updateData(createItems(data))
    }
    
    function createItems(data) {
        var items = []
        for (var i = 0; i < data.length; i++) {
            var item = createItem(data[i])
            items.push(item)
        }
        return items
    }
    
    function createItem(data) {
        var item = treeView.createItem(data.title)
        if (data.children) {
            for (var i = 0; i < data.children.length; i++) {
                item.children.push(createItem(data.children[i]))
            }
        }
        return item
    }
}
```

## 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| selectionMode | int | 选择模式 |
| showCheckBox | bool | 是否显示复选框 |

## 选择模式

```qml
FluTreeView {
    // 单选模式
    selectionMode: FluTreeViewType.Single
    
    // 多选模式
    selectionMode: FluTreeViewType.Multiple
    
    // 无选择
    selectionMode: FluTreeViewType.None
}
```

## 带复选框

```qml
FluTreeView {
    showCheckBox: true
    
    onItemChecked: function(item) {
        console.log("选中:", item.title)
    }
}
```

## 事件处理

```qml
FluTreeView {
    onItemClicked: function(item) {
        console.log("点击:", item.title)
    }
    
    onItemDoubleClicked: function(item) {
        console.log("双击:", item.title)
    }
    
    onItemRightClicked: function(item) {
        console.log("右键:", item.title)
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("树视图")
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        FluFrame {
            Layout.fillWidth: true
            Layout.preferredHeight: 400
            padding: 10
            
            ColumnLayout {
                anchors.fill: parent
                spacing: 10
                
                FluText {
                    text: "文件浏览器"
                    font: FluTextStyle.Subtitle
                }
                
                FluTreeView {
                    id: treeView
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    
                    Component.onCompleted: {
                        var data = [
                            {
                                title: "项目",
                                children: [
                                    {
                                        title: "src",
                                        children: [
                                            {title: "main.py"},
                                            {title: "utils.py"}
                                        ]
                                    },
                                    {
                                        title: "docs",
                                        children: [
                                            {title: "README.md"},
                                            {title: "API.md"}
                                        ]
                                    },
                                    {title: "requirements.txt"}
                                ]
                            }
                        ]
                        updateData(createItems(data))
                    }
                    
                    function createItems(data) {
                        var items = []
                        for (var i = 0; i < data.length; i++) {
                            items.push(createItem(data[i]))
                        }
                        return items
                    }
                    
                    function createItem(data) {
                        var item = createItem(data.title)
                        if (data.children) {
                            for (var j = 0; j < data.children.length; j++) {
                                item.children.push(createItem(data.children[j]))
                            }
                        }
                        return item
                    }
                    
                    onItemClicked: function(item) {
                        showInfo("选中: " + item.title)
                    }
                }
            }
        }
    }
}
```

## 下一步

- [面包屑 BreadcrumbBar](./breadcrumbbar.md)
- [标签视图 TabView](./tabview.md)

