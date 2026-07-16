# 时间选择器 TimePicker

`FluTimePicker` 是一个滚轮式时间选择组件。

## 基本用法

```qml
FluTimePicker {
    onAccepted: {
        console.log("选择的时间:", current)
    }
}
```

## 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| current | date | 当前选择的时间 |
| hourText | string | 小时显示文本 |
| minuteText | string | 分钟显示文本 |

## 设置初始时间

```qml
FluTimePicker {
    // 设置为上午 9:30
    current: {
        var d = new Date()
        d.setHours(9)
        d.setMinutes(30)
        return d
    }
}
```

## 获取选择的时间

```qml
FluTimePicker {
    id: timePicker
    onAccepted: {
        var time = current
        console.log("小时:", time.getHours())
        console.log("分钟:", time.getMinutes())
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("时间选择器")
    
    property var selectedTime: new Date()
    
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
                
                FluText {
                    text: "选择的时间: " + Qt.formatTime(selectedTime, "hh:mm")
                    color: FluTheme.fontSecondaryColor
                }
                
                FluTimePicker {
                    current: selectedTime
                    onAccepted: {
                        selectedTime = current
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
                    text: "实际应用：设置闹钟"
                    font: FluTextStyle.Subtitle
                }
                
                RowLayout {
                    spacing: 15
                    
                    FluText {
                        text: "闹钟时间："
                        Layout.alignment: Qt.AlignVCenter
                    }
                    
                    FluTimePicker {
                        id: alarmPicker
                    }
                }
                
                FluFilledButton {
                    text: "设置闹钟"
                    onClicked: {
                        showSuccess("闹钟已设置：" + 
                            Qt.formatTime(alarmPicker.current, "hh:mm"))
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
                    text: "日期和时间组合"
                    font: FluTextStyle.Subtitle
                }
                
                RowLayout {
                    spacing: 20
                    
                    ColumnLayout {
                        spacing: 5
                        FluText { text: "日期" }
                        FluCalendarPicker {
                            id: datePicker
                        }
                    }
                    
                    ColumnLayout {
                        spacing: 5
                        FluText { text: "时间" }
                        FluTimePicker {
                            id: timePicker2
                        }
                    }
                }
                
                FluFilledButton {
                    text: "确认"
                    onClicked: {
                        var dateStr = Qt.formatDate(datePicker.current, "yyyy-MM-dd")
                        var timeStr = Qt.formatTime(timePicker2.current, "hh:mm")
                        showSuccess("选择的日期时间：" + dateStr + " " + timeStr)
                    }
                }
            }
        }
    }
}
```

## 下一步

- [颜色选择器 ColorPicker](./colorpicker.md)
- [日期选择器 DatePicker](./datepicker.md)

