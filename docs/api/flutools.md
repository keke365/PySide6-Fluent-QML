# FluTools 工具类

`FluTools` 是一个全局单例，提供各种实用工具方法。

## 剪贴板操作

### clipText

复制文本到剪贴板。

```qml
FluTools.clipText("要复制的文本")
```

## 系统信息

### 平台检测

```qml
// 检测操作系统
if (FluTools.isWin()) {
    console.log("Windows 系统")
}

if (FluTools.isMacos()) {
    console.log("macOS 系统")
}

if (FluTools.isLinux()) {
    console.log("Linux 系统")
}
```

### Windows 版本检测

```qml
if (FluTools.isWindows11OrGreater()) {
    console.log("Windows 11 或更高版本")
}

if (FluTools.isWindows10OrGreater()) {
    console.log("Windows 10 或更高版本")
}
```

### Qt 版本

```qml
var major = FluTools.qtMajor()  // Qt 主版本号
var minor = FluTools.qtMinor()  // Qt 次版本号
```

## 文件操作

### toLocalPath

将 URL 转换为本地路径。

```qml
var path = FluTools.toLocalPath(fileUrl)
```

### getFileNameByUrl

从 URL 获取文件名。

```qml
var fileName = FluTools.getFileNameByUrl(fileUrl)
```

### showFileInFolder

在文件管理器中显示文件。

```qml
FluTools.showFileInFolder("/path/to/file.txt")
```

### removeFile

删除文件。

```qml
var success = FluTools.removeFile("/path/to/file.txt")
```

### removeDir

删除目录。

```qml
var success = FluTools.removeDir("/path/to/directory")
```

## 加密哈希

### md5

计算 MD5 哈希。

```qml
var hash = FluTools.md5("要计算的字符串")
```

### sha256

计算 SHA256 哈希。

```qml
var hash = FluTools.sha256("要计算的字符串")
```

## Base64 编码

```qml
// 编码
var encoded = FluTools.toBase64("Hello World")

// 解码
var decoded = FluTools.fromBase64(encoded)
```

## 颜色操作

### withOpacity

为颜色添加透明度。

```qml
var transparentColor = FluTools.withOpacity(FluTheme.primaryColor, 0.5)
```

## 其他工具

### uuid

生成 UUID。

```qml
var id = FluTools.uuid()
```

### html2PlantText

将 HTML 转换为纯文本。

```qml
var text = FluTools.html2PlantText("<p>Hello <b>World</b></p>")
// 结果: "Hello World"
```

### getVirtualGeometry

获取虚拟屏幕几何信息。

```qml
var geometry = FluTools.getVirtualGeometry()
console.log("屏幕宽度:", geometry.width)
console.log("屏幕高度:", geometry.height)
```

### cursorPos

获取当前鼠标位置。

```qml
var pos = FluTools.cursorPos()
console.log("X:", pos.x, "Y:", pos.y)
```

### getApplicationDirPath

获取应用程序目录路径。

```qml
var appDir = FluTools.getApplicationDirPath()
```

## 完整示例

```qml
import QtQuick 2.15
import QtQuick.Layouts 1.15
import FluentUI 1.0

FluScrollablePage {
    title: qsTr("工具类")
    
    ColumnLayout {
        spacing: 20
        Layout.fillWidth: true
        
        FluFrame {
            Layout.fillWidth: true
            padding: 20
            
            ColumnLayout {
                spacing: 15
                
                FluText {
                    text: "系统信息"
                    font: FluTextStyle.Subtitle
                }
                
                FluText {
                    text: "操作系统: " + (FluTools.isWin() ? "Windows" : 
                          FluTools.isMacos() ? "macOS" : "Linux")
                }
                
                FluText {
                    text: "Qt 版本: " + FluTools.qtMajor() + "." + FluTools.qtMinor()
                }
            }
        }
        
        FluFrame {
            Layout.fillWidth: true
            padding: 20
            
            ColumnLayout {
                spacing: 15
                
                FluText {
                    text: "剪贴板"
                    font: FluTextStyle.Subtitle
                }
                
                FluButton {
                    text: "复制文本"
                    onClicked: {
                        FluTools.clipText("Hello FluentUI!")
                        showSuccess("已复制到剪贴板")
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
                    text: "UUID 生成"
                    font: FluTextStyle.Subtitle
                }
                
                FluText {
                    id: uuidText
                    text: "点击生成 UUID"
                }
                
                FluButton {
                    text: "生成 UUID"
                    onClicked: {
                        uuidText.text = FluTools.uuid()
                    }
                }
            }
        }
    }
}
```

## 下一步

- [FluRouter 路由](./flurouter.md)
- [FluEventBus 事件总线](./flueventbus.md)

