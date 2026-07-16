# 单选按钮 RadioButton

`FluRadioButton` 和 `FluRadioButtons` 用于在一组互斥选项中选择一个。

## FluRadioButton

单个单选按钮组件。

### 基本用法

```qml
FluRadioButton {
    text: "选项 A"
    checked: true
    onClicked: {
        console.log("选中了选项 A")
    }
}
```

### 属性

| 属性 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| text | string | "" | 单选按钮文本 |
| checked | bool | false | 是否选中 |
| disabled | bool | false | 是否禁用 |

## FluRadioButtons

单选按钮组，自动管理互斥选择。

### 基本用法

```qml
FluRadioButtons {
    spacing: 10
    
    FluRadioButton {
        text: "选项 1"
    }
    FluRadioButton {
        text: "选项 2"
    }
    FluRadioButton {
        text: "选项 3"
    }
}
```

### 获取选中值

```qml
FluRadioButtons {
    id: radioGroup
    
    FluRadioButton {
        text: "小"
        property string value: "small"
    }
    FluRadioButton {
        text: "中"
        property string value: "medium"
        checked: true
    }
    FluRadioButton {
        text: "大"
        property string value: "large"
    }
}

FluButton {
    text: "获取选中值"
    onClicked: {
        var current = radioGroup.current
        if (current) {
            console.log("选中:", current.value)
        }
    }
}
```

## 禁用状态

```qml
FluRadioButton {
    text: "禁用的选项"
    disabled: true
}

FluRadioButton {
    text: "禁用且选中"
    checked: true
    disabled: true
}
```

## 水平布局

```qml
Row {
    spacing: 20
    
    FluRadioButtons {
        FluRadioButton { text: "是" }
        FluRadioButton { text: "否" }
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("单选按钮")
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        FluFrame {
            Layout.fillWidth: true
            padding: 20
            
            ColumnLayout {
                spacing: 15
                
                FluText {
                    text: "选择主题模式"
                    font: FluTextStyle.Subtitle
                }
                
                FluRadioButtons {
                    id: themeGroup
                    spacing: 10
                    
                    FluRadioButton {
                        text: "浅色模式"
                        property int mode: FluThemeType.Light
                    }
                    FluRadioButton {
                        text: "深色模式"
                        property int mode: FluThemeType.Dark
                    }
                    FluRadioButton {
                        text: "跟随系统"
                        property int mode: FluThemeType.System
                        checked: true
                    }
                }
                
                FluFilledButton {
                    text: "应用"
                    onClicked: {
                        if (themeGroup.current) {
                            FluTheme.darkMode = themeGroup.current.mode
                        }
                    }
                }
            }
        }
        
        FluFrame {
            Layout.fillWidth: true
            padding: 20
            
            ColumnLayout {
                spacing: 15
                
                FluText {
                    text: "选择尺寸"
                    font: FluTextStyle.Subtitle
                }
                
                Row {
                    spacing: 20
                    
                    FluRadioButtons {
                        FluRadioButton { text: "S" }
                        FluRadioButton { text: "M"; checked: true }
                        FluRadioButton { text: "L" }
                        FluRadioButton { text: "XL" }
                    }
                }
            }
        }
    }
}
```

## 下一步

- [开关 ToggleSwitch](./toggleswitch.md)
- [滑块 Slider](./slider.md)

