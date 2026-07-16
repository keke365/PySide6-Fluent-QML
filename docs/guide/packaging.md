# 打包与部署

本文档介绍如何将 FluentUI 应用打包为可分发的程序。

## 准备工作

### 项目结构

确保项目结构清晰：

```
my_project/
├── main.py                 # 入口文件
├── resources.qrc           # 资源文件
├── resources_rc.py         # 编译后的资源
├── FluentUI/               # FluentUI 库（如果源码集成）
├── imports/
│   └── my_app/
│       ├── qmldir
│       └── qml/
└── resources/
    ├── images/
    └── translations/
```

### 编译资源文件

```bash
pyside6-rcc resources.qrc -o resources_rc.py
```

## 使用 PyInstaller 打包

### 安装 PyInstaller

```bash
pip install pyinstaller
```

### 基本打包命令

```bash
pyinstaller --windowed --name "MyApp" main.py
```

### 完整打包配置

创建 `build.spec` 文件：

```python
# build.spec
# -*- mode: python ; coding: utf-8 -*-

block_cipher = None

a = Analysis(
    ['main.py'],
    pathex=[],
    binaries=[],
    datas=[
        ('FluentUI/imports', 'FluentUI/imports'),
        ('imports', 'imports'),
        ('resources', 'resources'),
    ],
    hiddenimports=[
        'PySide6.QtQml',
        'PySide6.QtQuick',
        'PySide6.QtQuickControls2',
    ],
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    excludes=[],
    win_no_prefer_redirects=False,
    win_private_assemblies=False,
    cipher=block_cipher,
    noarchive=False,
)

pyz = PYZ(a.pure, a.zipped_data, cipher=block_cipher)

exe = EXE(
    pyz,
    a.scripts,
    [],
    exclude_binaries=True,
    name='MyApp',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=True,
    console=False,
    disable_windowed_traceback=False,
    argv_emulation=False,
    target_arch=None,
    codesign_identity=None,
    entitlements_file=None,
    icon='resources/images/app.ico',
)

coll = COLLECT(
    exe,
    a.binaries,
    a.zipfiles,
    a.datas,
    strip=False,
    upx=True,
    upx_exclude=[],
    name='MyApp',
)
```

### 执行打包

```bash
pyinstaller build.spec
```

## 使用 Nuitka 打包

### 安装 Nuitka

```bash
pip install nuitka
```

### 打包命令

```bash
nuitka --standalone \
    --enable-plugin=pyside6 \
    --include-data-dir=FluentUI/imports=FluentUI/imports \
    --include-data-dir=imports=imports \
    --include-data-dir=resources=resources \
    --windows-disable-console \
    --windows-icon-from-ico=resources/images/app.ico \
    --output-dir=dist \
    main.py
```

### Windows 特定选项

```bash
nuitka --standalone \
    --enable-plugin=pyside6 \
    --windows-disable-console \
    --windows-company-name="My Company" \
    --windows-product-name="My App" \
    --windows-file-version="1.0.0.0" \
    --windows-product-version="1.0.0.0" \
    main.py
```

## 注意事项

### QML 文件路径

打包后需要确保 QML 文件路径正确：

```python
import sys
import os

def get_resource_path(relative_path):
    """获取资源文件的绝对路径"""
    if hasattr(sys, '_MEIPASS'):
        # PyInstaller 打包后的路径
        return os.path.join(sys._MEIPASS, relative_path)
    return os.path.join(os.path.abspath("."), relative_path)

# 使用
engine.addImportPath(get_resource_path("FluentUI/imports"))
engine.addImportPath(get_resource_path("imports"))
```

### 使用资源文件

推荐使用 Qt 资源系统（.qrc）来管理 QML 和图片：

```python
import resources_rc  # 导入编译后的资源

# 使用 qrc:/ 路径加载
engine.load("qrc:/qml/MainWindow.qml")
```

### 字体和图标

FluentUI 的图标字体会在 `registerTypes` 时自动加载，确保打包时包含字体文件。

## 测试打包结果

1. 在干净的环境中测试
2. 检查所有功能是否正常
3. 验证资源文件是否正确加载
4. 测试不同 Windows 版本兼容性

## 下一步

- [项目集成](./integration.md)
- [快速开始](./getting-started.md)

