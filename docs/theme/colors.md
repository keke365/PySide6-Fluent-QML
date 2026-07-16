# 颜色系统

FluentUI 提供了完整的颜色系统，包括预设颜色、主题色和动态颜色。

## FluColors 单例

`FluColors` 是一个全局单例，提供所有预设颜色。

### 预设主题色

```qml
FluColors.Yellow   // 黄色系
FluColors.Orange   // 橙色系
FluColors.Red      // 红色系
FluColors.Magenta  // 品红系
FluColors.Purple   // 紫色系
FluColors.Blue     // 蓝色系
FluColors.Teal     // 青色系
FluColors.Green    // 绿色系
```

### 颜色梯度

每个预设颜色都包含完整的颜色梯度：

```qml
FluColors.Blue.darkest   // #004578 最深
FluColors.Blue.darker    // #005a9e 较深
FluColors.Blue.dark      // #106ebe 深色
FluColors.Blue.normal    // #0078d4 标准（主色）
FluColors.Blue.light     // #2899f5 浅色
FluColors.Blue.lighter   // #6cb8f6 较浅
FluColors.Blue.lightest  // #c7e0f4 最浅
```

### 创建自定义主题色

```qml
// 从十六进制颜色创建主题色
var customColor = FluColors.createAccentColor("#FF5722")

// 应用自定义主题色
FluTheme.accentColor = customColor
```

## 基础颜色

### 灰度颜色

```qml
FluColors.Grey10   // #faf9f8
FluColors.Grey20   // #f3f2f1
FluColors.Grey30   // #edebe9
FluColors.Grey40   // #e1dfdd
FluColors.Grey50   // #d2d0ce
FluColors.Grey60   // #c8c6c4
FluColors.Grey70   // #a19f9d
FluColors.Grey80   // #8a8886
FluColors.Grey90   // #605e5c
FluColors.Grey100  // #323130
FluColors.Grey110  // #201f1e
FluColors.Grey120  // #11100f
FluColors.Grey130  // #000000
```

### 透明色

```qml
FluColors.Transparent  // 完全透明
```

## 主题动态颜色

这些颜色会根据当前主题（深色/浅色）自动调整：

### 背景颜色

```qml
FluTheme.backgroundColor          // 页面背景色
FluTheme.windowBackgroundColor    // 窗口背景色
FluTheme.windowActiveBackgroundColor  // 活动窗口背景色
```

### 文字颜色

```qml
FluTheme.fontPrimaryColor    // 主要文字（最高对比度）
FluTheme.fontSecondaryColor  // 次要文字
FluTheme.fontTertiaryColor   // 第三级文字（最低对比度）
```

### 交互颜色

```qml
FluTheme.itemNormalColor   // 项目正常状态
FluTheme.itemHoverColor    // 项目悬停状态
FluTheme.itemPressColor    // 项目按下状态
FluTheme.itemCheckColor    // 项目选中状态
```

### 其他颜色

```qml
FluTheme.primaryColor    // 主色（等于 accentColor.normal）
FluTheme.dividerColor    // 分隔线颜色
```

## 使用示例

### 在组件中使用颜色

```qml
Rectangle {
    color: FluTheme.backgroundColor
    border.color: FluTheme.dividerColor
    
    FluText {
        color: FluTheme.fontPrimaryColor
        text: "Hello"
    }
}
```

### 根据主题切换颜色

```qml
Rectangle {
    color: FluTheme.dark ? "#1a1a1a" : "#ffffff"
}
```

### 使用主题色

```qml
Rectangle {
    // 使用当前主题色
    color: FluTheme.primaryColor
    
    // 使用主题色的不同深度
    border.color: FluTheme.accentColor.dark
}
```

### 带透明度的颜色

```qml
Rectangle {
    // 使用 FluTools 添加透明度
    color: FluTools.withOpacity(FluTheme.primaryColor, 0.5)
}
```

## 颜色选择器

FluentUI 提供了 `FluColorPicker` 组件用于用户选择颜色：

```qml
FluColorPicker {
    current: FluTheme.accentColor.normal
    onAccepted: {
        FluTheme.accentColor = FluColors.createAccentColor(current)
    }
}
```

## 下一步

- [字体样式](./typography.md) - 了解文本样式系统
- [主题配置](./theme.md) - 返回主题配置

