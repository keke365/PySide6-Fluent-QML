# 开关 ToggleSwitch

`FluToggleSwitch` 是一个用于切换两种状态的开关控件。

## 基本用法

```qml
FluToggleSwitch {
    text: "启用通知"
    onClicked: {
        console.log("开关状态:", checked)
    }
}
```

## 属性

| 属性 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| text | string | "" | 开关文本 |
| checked | bool | false | 是否开启 |
| disabled | bool | false | 是否禁用 |

## 开启状态

```qml
// 默认开启
FluToggleSwitch {
    text: "已开启"
    checked: true
}

// 默认关闭
FluToggleSwitch {
    text: "已关闭"
    checked: false
}
```

## 禁用状态

```qml
FluToggleSwitch {
    text: "禁用（关闭）"
    disabled: true
}

FluToggleSwitch {
    text: "禁用（开启）"
    checked: true
    disabled: true
}
```

## 数据绑定

```qml
property bool darkMode: FluTheme.dark

FluToggleSwitch {
    text: "深色模式"
    checked: darkMode
    onClicked: {
        if (checked) {
            FluTheme.darkMode = FluThemeType.Dark
        } else {
            FluTheme.darkMode = FluThemeType.Light
        }
    }
}
```

## 设置列表

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

ColumnLayout {
    spacing: 0
    Layout.fillWidth: true
    
    FluFrame {
        Layout.fillWidth: true
        padding: 15
        
        RowLayout {
            anchors.fill: parent
            
            ColumnLayout {
                spacing: 2
                FluText {
                    text: "深色模式"
                    font: FluTextStyle.Body
                }
                FluText {
                    text: "切换应用的深色/浅色主题"
                    font: FluTextStyle.Caption
                    color: FluTheme.fontSecondaryColor
                }
            }
            
            Item { Layout.fillWidth: true }
            
            FluToggleSwitch {
                checked: FluTheme.dark
                onClicked: {
                    FluTheme.darkMode = checked ? 
                        FluThemeType.Dark : FluThemeType.Light
                }
            }
        }
    }
    
    FluDivider { Layout.fillWidth: true }
    
    FluFrame {
        Layout.fillWidth: true
        padding: 15
        
        RowLayout {
            anchors.fill: parent
            
            ColumnLayout {
                spacing: 2
                FluText {
                    text: "启用动画"
                    font: FluTextStyle.Body
                }
                FluText {
                    text: "控制界面动画效果"
                    font: FluTextStyle.Caption
                    color: FluTheme.fontSecondaryColor
                }
            }
            
            Item { Layout.fillWidth: true }
            
            FluToggleSwitch {
                checked: FluTheme.animationEnabled
                onClicked: {
                    FluTheme.animationEnabled = checked
                }
            }
        }
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("开关")
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        FluFrame {
            Layout.fillWidth: true
            padding: 20
            
            ColumnLayout {
                spacing: 15
                
                FluText {
                    text: "基本用法"
                    font: FluTextStyle.Subtitle
                }
                
                FluToggleSwitch {
                    text: "开关 1"
                }
                
                FluToggleSwitch {
                    text: "开关 2（默认开启）"
                    checked: true
                }
                
                FluToggleSwitch {
                    text: "开关 3（禁用）"
                    disabled: true
                }
            }
        }
        
        FluFrame {
            Layout.fillWidth: true
            padding: 20
            
            ColumnLayout {
                spacing: 15
                
                FluText {
                    text: "主题设置"
                    font: FluTextStyle.Subtitle
                }
                
                FluToggleSwitch {
                    text: "深色模式"
                    checked: FluTheme.dark
                    onClicked: {
                        FluTheme.darkMode = checked ? 
                            FluThemeType.Dark : FluThemeType.Light
                    }
                }
                
                FluToggleSwitch {
                    text: "启用动画"
                    checked: FluTheme.animationEnabled
                    onClicked: {
                        FluTheme.animationEnabled = checked
                    }
                }
            }
        }
    }
}
```

## 下一步

- [滑块 Slider](./slider.md)
- [按钮 Button](./buttons.md)

