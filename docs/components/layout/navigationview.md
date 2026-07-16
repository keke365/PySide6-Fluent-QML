# 导航视图 NavigationView

`FluNavigationView` 是 FluentUI 的核心导航组件，提供侧边栏导航功能。

## 基本用法

```qml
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
}
```

## 属性

| 属性 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| title | string | "" | 导航栏标题 |
| logo | url | "" | Logo 图片路径 |
| displayMode | int | Auto | 显示模式 |
| pageMode | int | Stack | 页面模式 |
| items | FluObject | null | 导航项列表 |
| footerItems | FluObject | null | 底部导航项 |
| autoSuggestBox | Component | null | 搜索框组件 |
| topNavHeight | int | 40 | 顶部导航栏高度(Top 模式) |

## 显示模式

`FluNavigationViewType` 提供五种显示模式：

| 模式 | 值 | 说明 |
|------|-----|------|
| Auto | 0 | 自动模式，根据窗口宽度自动切换 |
| Open | 1 | 展开模式，始终显示完整导航栏 |
| Compact | 2 | 紧凑模式，只显示图标 |
| Minimal | 3 | 最小模式，隐藏导航栏 |
| Top | 4 | 顶部导航模式，导航项显示在顶部 |

```qml
FluNavigationView {
    displayMode: FluNavigationViewType.Open
}

// 顶部导航模式
FluNavigationView {
    displayMode: FluNavigationViewType.Top
    topNavHeight: 40  // 可选，设置顶部导航栏高度
}
```

## 页面模式

| 模式 | 值 | 说明 |
|------|-----|------|
| Stack | 0 | 堆栈模式，支持页面返回 |
| NoStack | 1 | 无堆栈模式，直接替换页面 |

```qml
FluNavigationView {
    pageMode: FluNavigationViewType.Stack
}
```

## 导航项类型

### FluPaneItem - 普通导航项

```qml
FluPaneItem {
    title: "首页"
    icon: FluentIcons.Home
    url: "qrc:/pages/Home.qml"
    onTap: navigationView.push(url)
}
```

### FluPaneItemExpander - 可展开导航项

```qml
FluPaneItemExpander {
    title: "设置"
    icon: FluentIcons.Settings
    
    FluPaneItem {
        title: "主题"
        url: "qrc:/pages/Theme.qml"
        onTap: navigationView.push(url)
    }
    
    FluPaneItem {
        title: "关于"
        url: "qrc:/pages/About.qml"
        onTap: navigationView.push(url)
    }
}
```

### FluPaneItemHeader - 分组标题

```qml
FluPaneItemHeader {
    title: "基础组件"
}
```

### FluPaneItemSeparator - 分隔线

```qml
FluPaneItemSeparator {
    spacing: 10
    size: 1
}
```

## 徽章显示

```qml
FluPaneItem {
    id: homeItem
    title: "首页"
    icon: FluentIcons.Home
    count: 5  // 未读数量
    infoBadge: FluBadge {
        count: homeItem.count
    }
    onTap: {
        homeItem.count = 0  // 清除徽章
        navigationView.push(url)
    }
}
```

## 搜索功能

```qml
FluNavigationView {
    autoSuggestBox: FluAutoSuggestBox {
        placeholderText: "搜索"
        items: getSearchData()
        onItemClicked: function(item) {
            navigationView.startPageByItem(item)
        }
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import FluentUI 1.0

FluWindow {
    width: 1000
    height: 680
    
    FluNavigationView {
        id: nav
        anchors.fill: parent
        title: "FluentUI 示例"
        logo: "qrc:/images/logo.png"
        displayMode: FluNavigationViewType.Auto
        pageMode: FluNavigationViewType.Stack
        
        items: FluObject {
            FluPaneItem {
                title: qsTr("首页")
                icon: FluentIcons.Home
                url: "qrc:/pages/Home.qml"
                onTap: nav.push(url)
            }
            
            FluPaneItemExpander {
                title: qsTr("组件")
                icon: FluentIcons.AllApps
                
                FluPaneItem {
                    title: qsTr("按钮")
                    url: "qrc:/pages/Buttons.qml"
                    onTap: nav.push(url)
                }
                
                FluPaneItem {
                    title: qsTr("输入框")
                    url: "qrc:/pages/TextBox.qml"
                    onTap: nav.push(url)
                }
            }
            
            FluPaneItemSeparator {}
            
            FluPaneItemHeader { title: qsTr("其他") }
        }
        
        footerItems: FluObject {
            FluPaneItem {
                title: qsTr("设置")
                icon: FluentIcons.Settings
                url: "qrc:/pages/Settings.qml"
                onTap: nav.push(url)
            }
        }
    }
}
```

## 下一步

- [窗口 FluWindow](./window.md)
- [页面 FluPage](./page.md)

