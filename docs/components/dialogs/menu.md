# 菜单 Menu

FluentUI 提供了多种菜单组件。

## FluMenu

上下文菜单组件。

### 基本用法

```qml
FluMenu {
    id: menu
    
    FluMenuItem {
        text: "剪切"
        iconSource: FluentIcons.Cut
        onClicked: console.log("剪切")
    }
    
    FluMenuItem {
        text: "复制"
        iconSource: FluentIcons.Copy
        onClicked: console.log("复制")
    }
    
    FluMenuItem {
        text: "粘贴"
        iconSource: FluentIcons.Paste
        onClicked: console.log("粘贴")
    }
}

// 右键显示菜单
MouseArea {
    anchors.fill: parent
    acceptedButtons: Qt.RightButton
    onClicked: {
        menu.popup()
    }
}
```

## FluMenuItem

菜单项组件。

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| text | string | 菜单项文本 |
| iconSource | int | 图标 |
| disabled | bool | 是否禁用 |

### 带图标的菜单项

```qml
FluMenuItem {
    text: "新建"
    iconSource: FluentIcons.Add
    onClicked: createNew()
}
```

### 禁用的菜单项

```qml
FluMenuItem {
    text: "撤销"
    iconSource: FluentIcons.Undo
    disabled: !canUndo
}
```

## FluMenuSeparator

菜单分隔线。

```qml
FluMenu {
    FluMenuItem { text: "剪切" }
    FluMenuItem { text: "复制" }
    FluMenuItem { text: "粘贴" }
    
    FluMenuSeparator {}
    
    FluMenuItem { text: "全选" }
}
```

## FluMenuBar

菜单栏组件。

```qml
FluMenuBar {
    FluMenuBarItem {
        title: "文件"
        
        FluMenuItem {
            text: "新建"
            onClicked: createNew()
        }
        
        FluMenuItem {
            text: "打开"
            onClicked: openFile()
        }
        
        FluMenuSeparator {}
        
        FluMenuItem {
            text: "退出"
            onClicked: Qt.quit()
        }
    }
    
    FluMenuBarItem {
        title: "编辑"
        
        FluMenuItem { text: "撤销" }
        FluMenuItem { text: "重做" }
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("菜单")
    
    FluMenu {
        id: contextMenu
        
        FluMenuItem {
            text: qsTr("剪切")
            iconSource: FluentIcons.Cut
            onClicked: showInfo("剪切")
        }
        
        FluMenuItem {
            text: qsTr("复制")
            iconSource: FluentIcons.Copy
            onClicked: showInfo("复制")
        }
        
        FluMenuItem {
            text: qsTr("粘贴")
            iconSource: FluentIcons.Paste
            onClicked: showInfo("粘贴")
        }
        
        FluMenuSeparator {}
        
        FluMenuItem {
            text: qsTr("删除")
            iconSource: FluentIcons.Delete
            onClicked: showWarning("删除")
        }
    }
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        FluFrame {
            Layout.fillWidth: true
            Layout.preferredHeight: 200
            padding: 20
            
            ColumnLayout {
                anchors.fill: parent
                spacing: 15
                
                FluText {
                    text: "右键菜单"
                    font: FluTextStyle.Subtitle
                }
                
                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    color: FluTheme.dark ? "#2d2d2d" : "#f5f5f5"
                    radius: 4
                    
                    FluText {
                        anchors.centerIn: parent
                        text: "在此区域右键点击"
                        color: FluTheme.fontSecondaryColor
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        acceptedButtons: Qt.RightButton
                        onClicked: contextMenu.popup()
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
                    text: "下拉按钮菜单"
                    font: FluTextStyle.Subtitle
                }
                
                FluDropDownButton {
                    text: "选择操作"
                    items: [
                        FluMenuItem { text: "选项 1" },
                        FluMenuItem { text: "选项 2" },
                        FluMenuItem { text: "选项 3" }
                    ]
                }
            }
        }
    }
}
```

## 下一步

- [提示 InfoBar](./infobar.md)
- [内容对话框 ContentDialog](./contentdialog.md)

