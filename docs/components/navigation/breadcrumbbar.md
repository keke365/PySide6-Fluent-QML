# 面包屑 BreadcrumbBar

`FluBreadcrumbBar` 是一个面包屑导航组件，用于显示当前页面在层级结构中的位置。

## 基本用法

```qml
FluBreadcrumbBar {
    id: breadcrumb
    
    Component.onCompleted: {
        breadcrumb.items = [
            {title: "首页"},
            {title: "文档"},
            {title: "组件"}
        ]
    }
    
    onItemClicked: function(item) {
        console.log("点击:", item.title)
    }
}
```

## 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| items | array | 面包屑项数组 |
| separator | string | 分隔符 |

## 设置分隔符

```qml
FluBreadcrumbBar {
    separator: "/"  // 默认
}

FluBreadcrumbBar {
    separator: ">"
}

FluBreadcrumbBar {
    separator: "→"
}
```

## 动态更新

```qml
FluBreadcrumbBar {
    id: breadcrumb
}

// 添加项
function navigateTo(title) {
    var items = breadcrumb.items
    items.push({title: title})
    breadcrumb.items = items
}

// 返回到指定层级
function navigateBack(index) {
    var items = breadcrumb.items.slice(0, index + 1)
    breadcrumb.items = items
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("面包屑导航")
    
    property var currentPath: ["首页"]
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        FluFrame {
            Layout.fillWidth: true
            padding: 20
            
            ColumnLayout {
                spacing: 15
                anchors.fill: parent
                
                FluText {
                    text: "基本用法"
                    font: FluTextStyle.Subtitle
                }
                
                FluBreadcrumbBar {
                    id: breadcrumb
                    
                    Component.onCompleted: {
                        items = [
                            {title: "首页"},
                            {title: "文档"},
                            {title: "组件"},
                            {title: "面包屑"}
                        ]
                    }
                    
                    onItemClicked: function(item) {
                        showInfo("导航到: " + item.title)
                    }
                }
            }
        }
        
        FluFrame {
            Layout.fillWidth: true
            padding: 20
            
            ColumnLayout {
                spacing: 15
                anchors.fill: parent
                
                FluText {
                    text: "动态面包屑"
                    font: FluTextStyle.Subtitle
                }
                
                FluBreadcrumbBar {
                    id: dynamicBreadcrumb
                    
                    Component.onCompleted: {
                        items = currentPath.map(function(title) {
                            return {title: title}
                        })
                    }
                    
                    onItemClicked: function(item) {
                        // 返回到点击的层级
                        var index = -1
                        for (var i = 0; i < items.length; i++) {
                            if (items[i].title === item.title) {
                                index = i
                                break
                            }
                        }
                        if (index >= 0) {
                            currentPath = currentPath.slice(0, index + 1)
                            items = currentPath.map(function(title) {
                                return {title: title}
                            })
                        }
                    }
                }
                
                RowLayout {
                    spacing: 10
                    
                    FluButton {
                        text: "进入文档"
                        onClicked: {
                            currentPath.push("文档")
                            dynamicBreadcrumb.items = currentPath.map(function(title) {
                                return {title: title}
                            })
                        }
                    }
                    
                    FluButton {
                        text: "进入组件"
                        onClicked: {
                            currentPath.push("组件")
                            dynamicBreadcrumb.items = currentPath.map(function(title) {
                                return {title: title}
                            })
                        }
                    }
                    
                    FluButton {
                        text: "返回首页"
                        onClicked: {
                            currentPath = ["首页"]
                            dynamicBreadcrumb.items = [{title: "首页"}]
                        }
                    }
                }
            }
        }
    }
}
```

## 下一步

- [标签视图 TabView](./tabview.md)
- [树视图 TreeView](./treeview.md)

