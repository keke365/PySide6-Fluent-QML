# 日期选择器 DatePicker

FluentUI 提供了 `FluDatePicker` 和 `FluCalendarPicker` 两种日期选择组件。

## FluDatePicker

滚轮式日期选择器。

### 基本用法

```qml
FluDatePicker {
    onAccepted: {
        console.log("选择的日期:", current)
    }
}
```

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| current | date | 当前选择的日期 |
| yearText | string | 年份显示文本 |
| monthText | string | 月份显示文本 |
| dayText | string | 日期显示文本 |

### 设置初始日期

```qml
FluDatePicker {
    current: new Date(2024, 0, 1)  // 2024年1月1日
}
```

### 获取选择的日期

```qml
FluDatePicker {
    id: datePicker
    onAccepted: {
        var date = current
        console.log("年:", date.getFullYear())
        console.log("月:", date.getMonth() + 1)
        console.log("日:", date.getDate())
    }
}
```

## FluCalendarPicker

日历式日期选择器。

### 基本用法

```qml
FluCalendarPicker {
    onAccepted: {
        console.log("选择的日期:", current)
    }
}
```

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| current | date | 当前选择的日期 |

### 设置初始日期

```qml
FluCalendarPicker {
    current: new Date()  // 当前日期
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("日期选择器")
    
    property var selectedDate1: new Date()
    property var selectedDate2: new Date()
    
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
                    text: "滚轮式日期选择器"
                    font: FluTextStyle.Subtitle
                }
                
                FluText {
                    text: "选择的日期: " + Qt.formatDate(selectedDate1, "yyyy-MM-dd")
                    color: FluTheme.fontSecondaryColor
                }
                
                FluDatePicker {
                    current: selectedDate1
                    onAccepted: {
                        selectedDate1 = current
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
                    text: "日历式日期选择器"
                    font: FluTextStyle.Subtitle
                }
                
                FluText {
                    text: "选择的日期: " + Qt.formatDate(selectedDate2, "yyyy-MM-dd")
                    color: FluTheme.fontSecondaryColor
                }
                
                FluCalendarPicker {
                    current: selectedDate2
                    onAccepted: {
                        selectedDate2 = current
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
                    text: "实际应用：预约日期"
                    font: FluTextStyle.Subtitle
                }
                
                RowLayout {
                    spacing: 15
                    
                    FluText {
                        text: "预约日期："
                        Layout.alignment: Qt.AlignVCenter
                    }
                    
                    FluCalendarPicker {
                        id: appointmentPicker
                        current: new Date()
                    }
                }
                
                FluFilledButton {
                    text: "确认预约"
                    onClicked: {
                        showSuccess("预约成功！日期：" + 
                            Qt.formatDate(appointmentPicker.current, "yyyy年MM月dd日"))
                    }
                }
            }
        }
    }
}
```

## 下一步

- [时间选择器 TimePicker](./timepicker.md)
- [颜色选择器 ColorPicker](./colorpicker.md)

