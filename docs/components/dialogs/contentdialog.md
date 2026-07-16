# 内容对话框 ContentDialog

`FluContentDialog` 是一个模态对话框组件，用于显示重要信息或请求用户确认。

## 基本用法

```qml
FluContentDialog {
    id: dialog
    title: "提示"
    message: "确定要执行此操作吗？"
    positiveText: "确定"
    negativeText: "取消"
    onPositiveClicked: {
        console.log("点击了确定")
    }
    onNegativeClicked: {
        console.log("点击了取消")
    }
}

// 显示对话框
FluButton {
    text: "打开对话框"
    onClicked: dialog.open()
}
```

## 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| title | string | 对话框标题 |
| message | string | 对话框消息内容 |
| positiveText | string | 确定按钮文本 |
| negativeText | string | 取消按钮文本 |
| neutralText | string | 中性按钮文本 |
| buttonFlags | int | 按钮标志 |
| contentDelegate | Component | 自定义内容组件 |

## 按钮配置

使用 `buttonFlags` 配置显示的按钮：

```qml
// 只显示确定按钮
FluContentDialog {
    buttonFlags: FluContentDialogType.PositiveButton
    positiveText: "确定"
}

// 显示确定和取消按钮
FluContentDialog {
    buttonFlags: FluContentDialogType.PositiveButton | 
                 FluContentDialogType.NegativeButton
    positiveText: "确定"
    negativeText: "取消"
}

// 显示三个按钮
FluContentDialog {
    buttonFlags: FluContentDialogType.PositiveButton | 
                 FluContentDialogType.NegativeButton |
                 FluContentDialogType.NeutralButton
    positiveText: "保存"
    negativeText: "不保存"
    neutralText: "取消"
}
```

## 自定义内容

使用 `contentDelegate` 添加自定义内容：

```qml
FluContentDialog {
    id: customDialog
    title: "加载中"
    message: "请稍候..."
    
    contentDelegate: Component {
        Item {
            implicitWidth: parent.width
            implicitHeight: 80
            
            FluProgressRing {
                anchors.centerIn: parent
            }
        }
    }
    
    buttonFlags: FluContentDialogType.NegativeButton
    negativeText: "取消"
}
```

## 事件处理

```qml
FluContentDialog {
    title: "确认删除"
    message: "删除后无法恢复，确定要删除吗？"
    
    buttonFlags: FluContentDialogType.PositiveButton | 
                 FluContentDialogType.NegativeButton
    
    positiveText: "删除"
    onPositiveClicked: {
        // 执行删除操作
        deleteItem()
        showSuccess("删除成功")
    }
    
    negativeText: "取消"
    onNegativeClicked: {
        showInfo("已取消")
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("对话框")
    
    // 双按钮对话框
    FluContentDialog {
        id: confirmDialog
        title: qsTr("确认")
        message: qsTr("确定要执行此操作吗？")
        buttonFlags: FluContentDialogType.PositiveButton | 
                     FluContentDialogType.NegativeButton
        positiveText: qsTr("确定")
        negativeText: qsTr("取消")
        onPositiveClicked: showSuccess(qsTr("已确认"))
        onNegativeClicked: showInfo(qsTr("已取消"))
    }
    
    // 三按钮对话框
    FluContentDialog {
        id: saveDialog
        title: qsTr("保存更改")
        message: qsTr("是否保存对文档的更改？")
        buttonFlags: FluContentDialogType.PositiveButton | 
                     FluContentDialogType.NegativeButton |
                     FluContentDialogType.NeutralButton
        positiveText: qsTr("保存")
        negativeText: qsTr("不保存")
        neutralText: qsTr("取消")
        onPositiveClicked: showSuccess(qsTr("已保存"))
        onNegativeClicked: showWarning(qsTr("未保存"))
        onNeutralClicked: showInfo(qsTr("已取消"))
    }
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        FluFrame {
            Layout.fillWidth: true
            padding: 20
            
            ColumnLayout {
                spacing: 15
                
                FluText {
                    text: "对话框示例"
                    font: FluTextStyle.Subtitle
                }
                
                FluButton {
                    text: "确认对话框"
                    onClicked: confirmDialog.open()
                }
                
                FluButton {
                    text: "保存对话框"
                    onClicked: saveDialog.open()
                }
            }
        }
    }
}
```

## 下一步

- [菜单 Menu](./menu.md)
- [提示 InfoBar](./infobar.md)

