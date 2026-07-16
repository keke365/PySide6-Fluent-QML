# 主题配置

FluentUI 提供了完整的主题系统，支持深色/浅色模式切换、自定义主题色等功能。

## FluTheme 单例

`FluTheme` 是一个全局单例对象，管理应用程序的所有主题设置。

### 主题模式

FluentUI 支持三种主题模式：

| 模式 | 值 | 说明 |
|------|-----|------|
| Light | `FluThemeType.Light` | 浅色模式 |
| Dark | `FluThemeType.Dark` | 深色模式 |
| System | `FluThemeType.System` | 跟随系统设置 |

### 切换主题

```qml
import FluentUI 1.0

// 切换到深色模式
FluTheme.darkMode = FluThemeType.Dark

// 切换到浅色模式
FluTheme.darkMode = FluThemeType.Light

// 跟随系统
FluTheme.darkMode = FluThemeType.System
```

### 检查当前主题

```qml
// 检查是否为深色模式
if (FluTheme.dark) {
    console.log("当前是深色模式")
} else {
    console.log("当前是浅色模式")
}
```

## 主题色

### 预设主题色

FluentUI 提供了 8 种预设主题色：

```qml
FluColors.Yellow   // 黄色
FluColors.Orange   // 橙色
FluColors.Red      // 红色
FluColors.Magenta  // 品红
FluColors.Purple   // 紫色
FluColors.Blue     // 蓝色（默认）
FluColors.Teal     // 青色
FluColors.Green    // 绿色
```

### 设置主题色

```qml
// 使用预设颜色
FluTheme.accentColor = FluColors.Orange

// 自定义颜色
FluTheme.accentColor = FluColors.createAccentColor("#FF5722")
```

### 主题色属性

每个主题色对象包含以下属性：

```qml
FluTheme.accentColor.darkest   // 最深色
FluTheme.accentColor.darker    // 较深色
FluTheme.accentColor.dark      // 深色
FluTheme.accentColor.normal    // 标准色
FluTheme.accentColor.light     // 浅色
FluTheme.accentColor.lighter   // 较浅色
FluTheme.accentColor.lightest  // 最浅色
```

## 其他主题设置

### 动画效果

```qml
// 启用/禁用动画
FluTheme.animationEnabled = true  // 默认启用
```

### 窗口模糊效果

```qml
// 启用窗口背景模糊（亚克力效果）
FluTheme.blurBehindWindowEnabled = true
```

### 原生文本渲染

```qml
// 使用原生文本渲染
FluTheme.nativeText = true
```

## 主题颜色属性

FluTheme 提供了一系列颜色属性，会根据当前主题自动调整：

```qml
FluTheme.primaryColor        // 主色
FluTheme.backgroundColor     // 背景色
FluTheme.dividerColor        // 分隔线颜色
FluTheme.windowBackgroundColor  // 窗口背景色
FluTheme.windowActiveBackgroundColor  // 活动窗口背景色
FluTheme.fontPrimaryColor    // 主要文字颜色
FluTheme.fontSecondaryColor  // 次要文字颜色
FluTheme.fontTertiaryColor   // 第三级文字颜色
FluTheme.itemNormalColor     // 项目正常颜色
FluTheme.itemHoverColor      // 项目悬停颜色
FluTheme.itemPressColor      // 项目按下颜色
FluTheme.itemCheckColor      // 项目选中颜色
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("主题设置")
    
    ColumnLayout {
        spacing: 20
        
        // 主题色选择
        FluText { text: qsTr("主题色") }
        Row {
            spacing: 10
            Repeater {
                model: [FluColors.Yellow, FluColors.Orange, FluColors.Red, 
                        FluColors.Magenta, FluColors.Purple, FluColors.Blue]
                Rectangle {
                    width: 40; height: 40
                    radius: 4
                    color: modelData.normal
                    MouseArea {
                        anchors.fill: parent
                        onClicked: FluTheme.accentColor = modelData
                    }
                }
            }
        }
        
        // 深色模式切换
        FluText { text: qsTr("深色模式") }
        FluToggleSwitch {
            checked: FluTheme.dark
            onClicked: {
                FluTheme.darkMode = FluTheme.dark ? 
                    FluThemeType.Light : FluThemeType.Dark
            }
        }
        
        // 动画开关
        FluText { text: qsTr("启用动画") }
        FluToggleSwitch {
            checked: FluTheme.animationEnabled
            onClicked: FluTheme.animationEnabled = !FluTheme.animationEnabled
        }
    }
}
```

## 下一步

- [颜色系统](./colors.md) - 了解完整的颜色系统
- [字体样式](./typography.md) - 了解文本样式系统

