# 复选框 CheckBox

`FluCheckBox` 是一个允许用户选择或取消选择选项的控件。

## 基本用法

```qml
FluCheckBox {
    text: "同意用户协议"
    onClicked: {
        console.log("选中状态:", checked)
    }
}
```

## 属性

| 属性 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| text | string | "" | 复选框文本 |
| checked | bool | false | 是否选中 |
| disabled | bool | false | 是否禁用 |

## 选中状态

```qml
// 默认选中
FluCheckBox {
    text: "默认选中"
    checked: true
}

// 未选中
FluCheckBox {
    text: "未选中"
    checked: false
}
```

## 禁用状态

```qml
FluCheckBox {
    text: "禁用的复选框"
    disabled: true
}

FluCheckBox {
    text: "禁用且选中"
    checked: true
    disabled: true
}
```

## 事件处理

```qml
FluCheckBox {
    text: "接收通知"
    onClicked: {
        if (checked) {
            console.log("已开启通知")
        } else {
            console.log("已关闭通知")
        }
    }
}
```

## 数据绑定

```qml
property bool agreeTerms: false

FluCheckBox {
    text: "我同意服务条款"
    checked: agreeTerms
    onClicked: {
        agreeTerms = checked
    }
}

FluFilledButton {
    text: "继续"
    disabled: !agreeTerms
}
```

## 复选框组

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

ColumnLayout {
    spacing: 10
    
    FluText {
        text: "选择您感兴趣的内容："
        font: FluTextStyle.BodyStrong
    }
    
    FluCheckBox {
        text: "技术文章"
        checked: true
    }
    
    FluCheckBox {
        text: "产品更新"
    }
    
    FluCheckBox {
        text: "活动通知"
    }
    
    FluCheckBox {
        text: "促销信息"
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("复选框")
    
    property var selectedItems: []
    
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
                
                FluCheckBox {
                    text: "选项 1"
                }
                
                FluCheckBox {
                    text: "选项 2（默认选中）"
                    checked: true
                }
                
                FluCheckBox {
                    text: "选项 3（禁用）"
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
                    text: "实际应用"
                    font: FluTextStyle.Subtitle
                }
                
                FluCheckBox {
                    id: checkAll
                    text: "全选"
                    onClicked: {
                        check1.checked = checked
                        check2.checked = checked
                        check3.checked = checked
                    }
                }
                
                FluCheckBox {
                    id: check1
                    text: "苹果"
                }
                
                FluCheckBox {
                    id: check2
                    text: "香蕉"
                }
                
                FluCheckBox {
                    id: check3
                    text: "橙子"
                }
            }
        }
    }
}
```

## 下一步

- [单选按钮 RadioButton](./radiobutton.md)
- [开关 ToggleSwitch](./toggleswitch.md)

