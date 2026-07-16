# 颜色选择器 ColorPicker

`FluColorPicker` 是一个颜色选择组件，支持自定义颜色选择。

## 基本用法

```qml
FluColorPicker {
    onAccepted: {
        console.log("选择的颜色:", current)
    }
}
```

## 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| current | color | 当前选择的颜色 |

## 设置初始颜色

```qml
FluColorPicker {
    current: "#FF5722"  // 橙色
}

FluColorPicker {
    current: FluTheme.primaryColor  // 使用主题色
}
```

## 获取选择的颜色

```qml
FluColorPicker {
    id: colorPicker
    onAccepted: {
        console.log("选择的颜色:", current)
        // current 是一个 QML color 类型
        // 可以直接用于其他组件的颜色属性
    }
}

Rectangle {
    color: colorPicker.current
    width: 100
    height: 100
}
```

## 用于主题色选择

```qml
FluColorPicker {
    current: FluTheme.accentColor.normal
    onAccepted: {
        // 创建自定义主题色并应用
        FluTheme.accentColor = FluColors.createAccentColor(current)
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("颜色选择器")
    
    property color selectedColor: "#0078D4"
    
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
                
                RowLayout {
                    spacing: 15
                    
                    FluColorPicker {
                        current: selectedColor
                        onAccepted: {
                            selectedColor = current
                        }
                    }
                    
                    Rectangle {
                        width: 40
                        height: 40
                        radius: 4
                        color: selectedColor
                        border.color: FluTheme.dividerColor
                    }
                    
                    FluText {
                        text: selectedColor.toString().toUpperCase()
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
                    text: "自定义主题色"
                    font: FluTextStyle.Subtitle
                }
                
                FluText {
                    text: "选择一个颜色作为应用的主题色"
                    color: FluTheme.fontSecondaryColor
                }
                
                RowLayout {
                    spacing: 15
                    
                    FluColorPicker {
                        id: themeColorPicker
                        current: FluTheme.accentColor.normal
                    }
                    
                    FluFilledButton {
                        text: "应用主题色"
                        onClicked: {
                            FluTheme.accentColor = FluColors.createAccentColor(
                                themeColorPicker.current)
                            showSuccess("主题色已更新")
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
                anchors.fill: parent
                
                FluText {
                    text: "颜色预览"
                    font: FluTextStyle.Subtitle
                }
                
                RowLayout {
                    spacing: 10
                    
                    FluColorPicker {
                        id: previewPicker
                        current: "#4CAF50"
                    }
                    
                    Rectangle {
                        Layout.fillWidth: true
                        height: 60
                        radius: 8
                        color: previewPicker.current
                        
                        FluText {
                            anchors.centerIn: parent
                            text: "预览效果"
                            color: "white"
                            font: FluTextStyle.BodyStrong
                        }
                    }
                }
            }
        }
    }
}
```

## 下一步

- [文本框 TextBox](./textbox.md)
- [日期选择器 DatePicker](./datepicker.md)

