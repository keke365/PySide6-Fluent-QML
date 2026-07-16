# 提示 InfoBar

FluentUI 提供了多种消息提示方式。

## 窗口级消息提示

在 `FluWindow` 或 `FluPage` 中可以直接调用消息提示方法：

### showSuccess - 成功提示

```qml
showSuccess("操作成功！")
```

### showInfo - 信息提示

```qml
showInfo("这是一条信息")
```

### showWarning - 警告提示

```qml
showWarning("请注意！")
```

### showError - 错误提示

```qml
showError("操作失败！")
```

### showLoading - 加载提示

```qml
// 显示加载
showLoading("加载中...")

// 隐藏加载
hideLoading()
```

## FluInfoBar 组件

独立的信息栏组件。

### 基本用法

```qml
FluInfoBar {
    id: infoBar
    title: "提示"
    message: "这是一条信息"
    severity: FluInfoBarType.Info
}
```

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| title | string | 标题 |
| message | string | 消息内容 |
| severity | int | 严重程度 |
| duration | int | 显示时长（毫秒） |

### 严重程度

| 类型 | 值 | 说明 |
|------|-----|------|
| Info | 0 | 信息 |
| Success | 1 | 成功 |
| Warning | 2 | 警告 |
| Error | 3 | 错误 |

```qml
FluInfoBar {
    severity: FluInfoBarType.Success
    message: "保存成功"
}

FluInfoBar {
    severity: FluInfoBarType.Warning
    message: "请检查输入"
}

FluInfoBar {
    severity: FluInfoBarType.Error
    message: "操作失败"
}
```

## FluTooltip

工具提示组件，鼠标悬停时显示。

```qml
FluButton {
    text: "悬停查看提示"
    
    FluTooltip {
        visible: parent.hovered
        text: "这是一个工具提示"
    }
}
```

### 简化用法

```qml
FluButton {
    text: "按钮"
    FluTooltip {
        text: "点击执行操作"
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("消息提示")
    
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
                    text: "消息提示"
                    font: FluTextStyle.Subtitle
                }
                
                RowLayout {
                    spacing: 10
                    
                    FluButton {
                        text: "成功"
                        onClicked: showSuccess("操作成功！")
                    }
                    
                    FluButton {
                        text: "信息"
                        onClicked: showInfo("这是一条信息")
                    }
                    
                    FluButton {
                        text: "警告"
                        onClicked: showWarning("请注意！")
                    }
                    
                    FluButton {
                        text: "错误"
                        onClicked: showError("操作失败！")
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
                    text: "加载提示"
                    font: FluTextStyle.Subtitle
                }
                
                RowLayout {
                    spacing: 10
                    
                    FluButton {
                        text: "显示加载"
                        onClicked: {
                            showLoading("加载中...")
                            // 模拟异步操作
                            timer.start()
                        }
                    }
                    
                    Timer {
                        id: timer
                        interval: 2000
                        onTriggered: {
                            hideLoading()
                            showSuccess("加载完成！")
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
                    text: "工具提示"
                    font: FluTextStyle.Subtitle
                }
                
                RowLayout {
                    spacing: 10
                    
                    FluButton {
                        text: "悬停查看"
                        FluTooltip {
                            text: "这是一个工具提示"
                        }
                    }
                    
                    FluIconButton {
                        iconSource: FluentIcons.Info
                        FluTooltip {
                            text: "帮助信息"
                        }
                    }
                }
            }
        }
    }
}
```

## 下一步

- [内容对话框 ContentDialog](./contentdialog.md)
- [菜单 Menu](./menu.md)

