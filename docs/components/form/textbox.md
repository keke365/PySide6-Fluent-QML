# 文本框 TextBox

FluentUI 提供了多种文本输入组件。

## FluTextBox

单行文本输入框。

### 基本用法

```qml
FluTextBox {
    placeholderText: "请输入内容"
    onTextChanged: {
        console.log("输入内容:", text)
    }
}
```

### 属性

| 属性 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| text | string | "" | 输入的文本 |
| placeholderText | string | "" | 占位符文本 |
| disabled | bool | false | 是否禁用 |
| readOnly | bool | false | 是否只读 |

### 带图标的文本框

```qml
FluTextBox {
    placeholderText: "搜索"
    iconSource: FluentIcons.Search
}
```

### 禁用和只读

```qml
// 禁用状态
FluTextBox {
    text: "禁用的文本框"
    disabled: true
}

// 只读状态
FluTextBox {
    text: "只读的文本框"
    readOnly: true
}
```

## FluPasswordBox

密码输入框，自动隐藏输入内容。

```qml
FluPasswordBox {
    placeholderText: "请输入密码"
    onTextChanged: {
        console.log("密码长度:", text.length)
    }
}
```

## FluMultilineTextBox

多行文本输入框。

```qml
FluMultilineTextBox {
    placeholderText: "请输入详细描述..."
    Layout.fillWidth: true
    Layout.preferredHeight: 150
}
```

## FluAutoSuggestBox

带自动建议的文本框。

```qml
FluAutoSuggestBox {
    placeholderText: "搜索..."
    items: ["苹果", "香蕉", "橙子", "葡萄", "西瓜"]
    onItemClicked: function(item) {
        console.log("选择了:", item)
    }
}
```

## FluSpinBox

数字输入框。

```qml
FluSpinBox {
    from: 0
    to: 100
    value: 50
    stepSize: 5
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("文本框")
    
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
                    text: "单行文本框"
                    font: FluTextStyle.Subtitle
                }
                
                FluTextBox {
                    Layout.fillWidth: true
                    placeholderText: "请输入用户名"
                }
                
                FluTextBox {
                    Layout.fillWidth: true
                    placeholderText: "搜索"
                    iconSource: FluentIcons.Search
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
                    text: "密码输入框"
                    font: FluTextStyle.Subtitle
                }
                
                FluPasswordBox {
                    Layout.fillWidth: true
                    placeholderText: "请输入密码"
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
                    text: "多行文本框"
                    font: FluTextStyle.Subtitle
                }
                
                FluMultilineTextBox {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 100
                    placeholderText: "请输入详细描述..."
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
                    text: "数字输入框"
                    font: FluTextStyle.Subtitle
                }
                
                FluSpinBox {
                    from: 0
                    to: 100
                    value: 25
                }
            }
        }
    }
}
```

## 下一步

- [日期选择器 DatePicker](./datepicker.md)
- [时间选择器 TimePicker](./timepicker.md)

