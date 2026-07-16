# 按钮 Button

FluentUI 提供了多种按钮组件，满足不同的交互需求。

## 按钮类型

### FluButton - 标准按钮

最常用的按钮类型，带有边框和背景。

```qml
FluButton {
    text: "标准按钮"
    onClicked: {
        console.log("按钮被点击")
    }
}
```

### FluFilledButton - 填充按钮

使用主题色填充的强调按钮，用于主要操作。

```qml
FluFilledButton {
    text: "主要操作"
    onClicked: {
        // 执行主要操作
    }
}
```

### FluTextButton - 文本按钮

无边框的文本按钮，用于次要操作。

```qml
FluTextButton {
    text: "了解更多"
    onClicked: {
        // 打开链接
    }
}
```

### FluIconButton - 图标按钮

只显示图标的按钮。

```qml
FluIconButton {
    iconSource: FluentIcons.Settings
    iconSize: 20
    onClicked: {
        // 打开设置
    }
}
```

### FluToggleButton - 切换按钮

可切换状态的按钮。

```qml
FluToggleButton {
    text: "切换"
    checked: false
    onClicked: {
        console.log("当前状态:", checked)
    }
}
```

### FluDropDownButton - 下拉按钮

带下拉菜单的按钮。

```qml
FluDropDownButton {
    text: "选择操作"
    items: [
        FluMenuItem { text: "选项 1" },
        FluMenuItem { text: "选项 2" },
        FluMenuItem { text: "选项 3" }
    ]
}
```

### FluProgressButton - 进度按钮

显示进度的按钮。

```qml
FluProgressButton {
    text: "下载"
    progress: 0.5  // 0.0 - 1.0
    onClicked: {
        // 开始下载
    }
}
```

### FluLoadingButton - 加载按钮

带加载状态的按钮。

```qml
FluLoadingButton {
    text: "提交"
    loading: false
    onClicked: {
        loading = true
        // 执行异步操作
    }
}
```

## 通用属性

所有按钮都支持以下属性：

| 属性 | 类型 | 说明 |
|------|------|------|
| text | string | 按钮文本 |
| disabled | bool | 是否禁用 |
| iconSource | int | 图标（FluentIcons 枚举值） |
| iconSize | int | 图标大小 |

## 禁用状态

```qml
FluButton {
    text: "禁用按钮"
    disabled: true
}
```

## 带图标的按钮

```qml
FluButton {
    text: "保存"
    iconSource: FluentIcons.Save
}

FluFilledButton {
    text: "添加"
    iconSource: FluentIcons.Add
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("按钮")
    
    ColumnLayout {
        spacing: 20
        
        RowLayout {
            spacing: 10
            FluButton { text: "标准按钮" }
            FluFilledButton { text: "填充按钮" }
            FluTextButton { text: "文本按钮" }
        }
        
        RowLayout {
            spacing: 10
            FluIconButton { iconSource: FluentIcons.Home }
            FluIconButton { iconSource: FluentIcons.Settings }
            FluIconButton { iconSource: FluentIcons.Search }
        }
        
        RowLayout {
            spacing: 10
            FluToggleButton { text: "切换" }
            FluLoadingButton { text: "加载"; loading: true }
        }
        
        FluDropDownButton {
            text: "下拉菜单"
            items: [
                FluMenuItem { text: "选项 1" },
                FluMenuItem { text: "选项 2" }
            ]
        }
    }
}
```

## 下一步

- [复选框 CheckBox](./checkbox.md)
- [单选按钮 RadioButton](./radiobutton.md)

