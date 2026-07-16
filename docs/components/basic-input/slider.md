# 滑块 Slider

FluentUI 提供了 `FluSlider` 和 `FluRangeSlider` 两种滑块组件。

## FluSlider

单值滑块，用于在一个范围内选择单个值。

### 基本用法

```qml
FluSlider {
    value: 50
    onValueChanged: {
        console.log("当前值:", value)
    }
}
```

### 属性

| 属性 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| value | real | 0 | 当前值 |
| from | real | 0 | 最小值 |
| to | real | 100 | 最大值 |
| stepSize | real | 1 | 步长 |
| orientation | int | Qt.Horizontal | 方向 |

### 设置范围

```qml
FluSlider {
    from: 0
    to: 100
    value: 30
    stepSize: 5
}
```

### 垂直滑块

```qml
FluSlider {
    orientation: Qt.Vertical
    height: 200
    value: 50
}
```

### 显示当前值

```qml
RowLayout {
    spacing: 10
    
    FluSlider {
        id: slider
        Layout.fillWidth: true
        value: 50
    }
    
    FluText {
        text: Math.round(slider.value).toString()
        Layout.preferredWidth: 40
    }
}
```

## FluRangeSlider

范围滑块，用于选择一个值范围。

### 基本用法

```qml
FluRangeSlider {
    first.value: 20
    second.value: 80
    onFirstValueChanged: {
        console.log("最小值:", first.value)
    }
    onSecondValueChanged: {
        console.log("最大值:", second.value)
    }
}
```

### 属性

| 属性 | 类型 | 说明 |
|------|------|------|
| first.value | real | 第一个滑块的值（较小值） |
| second.value | real | 第二个滑块的值（较大值） |
| from | real | 最小值 |
| to | real | 最大值 |
| stepSize | real | 步长 |

### 价格范围选择

```qml
ColumnLayout {
    spacing: 10
    
    FluText {
        text: "价格范围: ¥" + Math.round(rangeSlider.first.value) + 
              " - ¥" + Math.round(rangeSlider.second.value)
    }
    
    FluRangeSlider {
        id: rangeSlider
        Layout.fillWidth: true
        from: 0
        to: 1000
        first.value: 200
        second.value: 800
        stepSize: 50
    }
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("滑块")
    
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
                    text: "基本滑块"
                    font: FluTextStyle.Subtitle
                }
                
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 15
                    
                    FluSlider {
                        id: basicSlider
                        Layout.fillWidth: true
                        value: 50
                    }
                    
                    FluText {
                        text: Math.round(basicSlider.value).toString()
                        Layout.preferredWidth: 30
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
                    text: "带步长的滑块"
                    font: FluTextStyle.Subtitle
                }
                
                RowLayout {
                    Layout.fillWidth: true
                    spacing: 15
                    
                    FluSlider {
                        id: stepSlider
                        Layout.fillWidth: true
                        from: 0
                        to: 100
                        stepSize: 10
                        value: 50
                    }
                    
                    FluText {
                        text: Math.round(stepSlider.value).toString()
                        Layout.preferredWidth: 30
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
                    text: "范围滑块"
                    font: FluTextStyle.Subtitle
                }
                
                FluText {
                    text: "范围: " + Math.round(rangeSlider.first.value) + 
                          " - " + Math.round(rangeSlider.second.value)
                }
                
                FluRangeSlider {
                    id: rangeSlider
                    Layout.fillWidth: true
                    from: 0
                    to: 100
                    first.value: 25
                    second.value: 75
                }
            }
        }
    }
}
```

## 下一步

- [按钮 Button](./buttons.md)
- [复选框 CheckBox](./checkbox.md)

