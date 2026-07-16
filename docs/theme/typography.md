# 字体样式

FluentUI 提供了一套完整的字体样式系统，遵循 Fluent Design 的排版规范。

## FluTextStyle 单例

`FluTextStyle` 是一个全局单例，提供预定义的字体样式。

### 预设字体样式

| 样式名 | 大小 | 粗细 | 用途 |
|--------|------|------|------|
| Caption | 12px | Normal | 辅助说明文字 |
| Body | 14px | Normal | 正文内容 |
| BodyStrong | 14px | Bold | 强调正文 |
| Subtitle | 20px | SemiBold | 副标题 |
| Title | 28px | SemiBold | 标题 |
| TitleLarge | 40px | SemiBold | 大标题 |
| Display | 68px | SemiBold | 展示文字 |

### 使用字体样式

```qml
import FluentUI 1.0

FluText {
    text: "这是标题"
    font: FluTextStyle.Title
}

FluText {
    text: "这是正文内容"
    font: FluTextStyle.Body
}

FluText {
    text: "这是辅助说明"
    font: FluTextStyle.Caption
}
```

## FluText 组件

`FluText` 是 FluentUI 的文本组件，自动适配主题颜色。

### 基本用法

```qml
FluText {
    text: "Hello FluentUI"
}
```

### 设置字体样式

```qml
FluText {
    text: "大标题"
    font: FluTextStyle.TitleLarge
}
```

### 自定义字体

```qml
FluText {
    text: "自定义文字"
    font.pixelSize: 18
    font.bold: true
}
```

### 文字颜色

```qml
// 使用主题颜色（默认）
FluText {
    text: "主要文字"
    color: FluTheme.fontPrimaryColor
}

// 次要文字
FluText {
    text: "次要文字"
    color: FluTheme.fontSecondaryColor
}

// 自定义颜色
FluText {
    text: "彩色文字"
    color: FluTheme.primaryColor
}
```

## FluCopyableText 组件

可复制的文本组件，用户可以选择和复制文本内容。

```qml
FluCopyableText {
    text: "这段文字可以被复制"
    font: FluTextStyle.Body
}
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("字体样式")
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        FluText {
            text: "Display 展示文字"
            font: FluTextStyle.Display
        }
        
        FluText {
            text: "TitleLarge 大标题"
            font: FluTextStyle.TitleLarge
        }
        
        FluText {
            text: "Title 标题"
            font: FluTextStyle.Title
        }
        
        FluText {
            text: "Subtitle 副标题"
            font: FluTextStyle.Subtitle
        }
        
        FluText {
            text: "BodyStrong 强调正文"
            font: FluTextStyle.BodyStrong
        }
        
        FluText {
            text: "Body 正文内容"
            font: FluTextStyle.Body
        }
        
        FluText {
            text: "Caption 辅助说明"
            font: FluTextStyle.Caption
        }
    }
}
```

## 原生文本渲染

FluentUI 支持切换到原生文本渲染模式：

```qml
// 启用原生文本渲染
FluTheme.nativeText = true
```

原生文本渲染可能在某些平台上提供更好的文字显示效果。

## 下一步

- [主题配置](./theme.md) - 返回主题配置
- [颜色系统](./colors.md) - 了解颜色系统

