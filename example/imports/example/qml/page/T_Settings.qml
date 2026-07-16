import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Window 2.15
import QtQuick.Controls 2.15
import FluentUI 1.0
import "../component"
import "../global"

FluScrollablePage{

    title: qsTr("Settings")

    FluEvent{
        name: "checkUpdateFinish"
        onTriggered: {
            btn_checkupdate.loading = false
        }
    }

    FluContentDialog{
        id: dialog_restart
        title: qsTr("Friendly Reminder")
        message: qsTr("This action requires a restart of the program to take effect, is it restarted?")
        buttonFlags: FluContentDialogType.NegativeButton | FluContentDialogType.PositiveButton
        negativeText: qsTr("Cancel")
        positiveText: qsTr("OK")
        onPositiveClicked: {
            FluRouter.exit(931)
        }
    }

    // 设置卡片项组件
    component SettingCard: FluFrame {
        id: settingCard
        property int iconSource: 0
        property string title: ""
        property string description: ""
        default property alias content: control_container.data

        Layout.fillWidth: true
        Layout.preferredHeight: Math.max(68, content_layout.implicitHeight + 24)
        padding: 16

        RowLayout {
            id: content_layout
            anchors.fill: parent
            spacing: 16

            // 图标
            Rectangle {
                Layout.preferredWidth: 40
                Layout.preferredHeight: 40
                radius: 8
                color: FluTheme.dark ? Qt.rgba(255/255, 255/255, 255/255, 0.05) : Qt.rgba(0, 0, 0, 0.03)

                FluIcon {
                    anchors.centerIn: parent
                    iconSource: settingCard.iconSource
                    iconSize: 20
                    iconColor: FluTheme.primaryColor
                }
            }

            // 标题和描述
            ColumnLayout {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignVCenter
                spacing: 2

                FluText {
                    text: settingCard.title
                    font: FluTextStyle.BodyStrong
                    Layout.fillWidth: true
                }

                FluText {
                    text: settingCard.description
                    font: FluTextStyle.Caption
                    color: FluTheme.dark ? Qt.rgba(255/255, 255/255, 255/255, 0.6) : Qt.rgba(0, 0, 0, 0.6)
                    Layout.fillWidth: true
                    visible: text !== ""
                    wrapMode: Text.WordWrap
                }
            }

            // 控件容器
            Item {
                id: control_container
                Layout.alignment: Qt.AlignVCenter
                Layout.preferredWidth: childrenRect.width
                Layout.preferredHeight: childrenRect.height
            }
        }
    }

    // 设置分组组件
    component SettingGroup: ColumnLayout {
        property string title: ""
        Layout.fillWidth: true
        Layout.topMargin: 16
        spacing: 4

        FluText {
            text: title
            font: FluTextStyle.BodyStrong
            Layout.leftMargin: 4
            Layout.bottomMargin: 8
        }
    }

    // 展开式设置卡片
    component ExpandableSettingCard: FluFrame {
        id: expandCard
        property int iconSource: 0
        property string title: ""
        property string description: ""
        property bool expanded: false
        default property alias expandContent: expand_container.data

        Layout.fillWidth: true
        Layout.preferredHeight: expanded ? header_layout.implicitHeight + expand_container.implicitHeight + 48 : header_layout.implicitHeight + 32
        padding: 16

        Behavior on Layout.preferredHeight {
            NumberAnimation { duration: 150; easing.type: Easing.OutCubic }
        }

        ColumnLayout {
            anchors.fill: parent
            spacing: 12

            RowLayout {
                id: header_layout
                Layout.fillWidth: true
                spacing: 16

                // 图标
                Rectangle {
                    Layout.preferredWidth: 40
                    Layout.preferredHeight: 40
                    radius: 8
                    color: FluTheme.dark ? Qt.rgba(255/255, 255/255, 255/255, 0.05) : Qt.rgba(0, 0, 0, 0.03)

                    FluIcon {
                        anchors.centerIn: parent
                        iconSource: expandCard.iconSource
                        iconSize: 20
                        iconColor: FluTheme.primaryColor
                    }
                }

                // 标题和描述
                ColumnLayout {
                    Layout.fillWidth: true
                    Layout.alignment: Qt.AlignVCenter
                    spacing: 2

                    FluText {
                        text: expandCard.title
                        font: FluTextStyle.BodyStrong
                        Layout.fillWidth: true
                    }

                    FluText {
                        text: expandCard.description
                        font: FluTextStyle.Caption
                        color: FluTheme.dark ? Qt.rgba(255/255, 255/255, 255/255, 0.6) : Qt.rgba(0, 0, 0, 0.6)
                        Layout.fillWidth: true
                        visible: text !== ""
                        wrapMode: Text.WordWrap
                    }
                }

                // 展开按钮
                FluIconButton {
                    iconSource: expandCard.expanded ? FluentIcons.ChevronUp : FluentIcons.ChevronDown
                    iconSize: 12
                    onClicked: {
                        expandCard.expanded = !expandCard.expanded
                    }
                }
            }

            // 展开内容
            Item {
                id: expand_container
                Layout.fillWidth: true
                Layout.leftMargin: 56
                visible: expandCard.expanded
                implicitHeight: childrenRect.height
            }
        }
    }

    // === 应用程序 ===
    SettingGroup {
        title: qsTr("Application")

        SettingCard {
            iconSource: FluentIcons.Info
            title: qsTr("About")
            description: "%1 v%2".arg(qsTr("Current Version")).arg(AppInfo.version)

            FluLoadingButton {
                id: btn_checkupdate
                text: qsTr("Check for Updates")
                onClicked: {
                    loading = true
                    FluEventBus.post("checkUpdate")
                }
            }
        }

        SettingCard {
            iconSource: FluentIcons.Language
            title: qsTr("Language")
            description: qsTr("Select your preferred language")

            FluComboBox {
                model: TranslateHelper.languages
                currentIndex: TranslateHelper.languages.indexOf(TranslateHelper.current)
                onCurrentTextChanged: {
                    if (currentText !== TranslateHelper.current) {
                        TranslateHelper.current = currentText
                    }
                }
            }
        }
    }

    // === 外观 ===
    SettingGroup {
        title: qsTr("Appearance")

        ExpandableSettingCard {
            iconSource: FluentIcons.Brightness
            title: qsTr("Theme Mode")
            description: {
                switch(FluTheme.darkMode) {
                    case FluThemeType.System: return qsTr("Follow system settings")
                    case FluThemeType.Light: return qsTr("Light mode")
                    case FluThemeType.Dark: return qsTr("Dark mode")
                    default: return ""
                }
            }

            ColumnLayout {
                width: parent.width
                spacing: 8

                Repeater {
                    model: [
                        {title: qsTr("System"), mode: FluThemeType.System, icon: FluentIcons.System},
                        {title: qsTr("Light"), mode: FluThemeType.Light, icon: FluentIcons.Sunny},
                        {title: qsTr("Dark"), mode: FluThemeType.Dark, icon: FluentIcons.ClearNight}
                    ]
                    delegate: FluRadioButton {
                        checked: FluTheme.darkMode === modelData.mode
                        text: modelData.title
                        clickListener: function() {
                            FluTheme.darkMode = modelData.mode
                        }
                    }
                }
            }
        }

        ExpandableSettingCard {
            iconSource: FluentIcons.Color
            title: qsTr("Theme Color")
            description: qsTr("Select your accent color")

            ColumnLayout {
                width: parent.width
                spacing: 12

                // 内置颜色网格
                FluText {
                    text: qsTr("Preset Colors")
                    font: FluTextStyle.Caption
                    color: FluTheme.fontSecondaryColor
                }

                GridLayout {
                    columns: 8
                    rowSpacing: 8
                    columnSpacing: 8

                    Repeater {
                        model: [
                            {name: qsTr("Blue"), color: FluColors.Blue},
                            {name: qsTr("Yellow"), color: FluColors.Yellow},
                            {name: qsTr("Orange"), color: FluColors.Orange},
                            {name: qsTr("Red"), color: FluColors.Red},
                            {name: qsTr("Magenta"), color: FluColors.Magenta},
                            {name: qsTr("Purple"), color: FluColors.Purple},
                            {name: qsTr("Teal"), color: FluColors.Teal},
                            {name: qsTr("Green"), color: FluColors.Green}
                        ]
                        delegate: Rectangle {
                            id: colorItem
                            width: 40
                            height: 40
                            radius: 4
                            color: modelData.color.normal
                            border.width: FluTheme.accentColor.normal.toString() === modelData.color.normal.toString() ? 2 : 0
                            border.color: FluTheme.dark ? Qt.lighter(modelData.color.normal, 1.3) : Qt.darker(modelData.color.normal, 1.3)

                            // 悬停效果
                            Rectangle {
                                anchors.fill: parent
                                radius: parent.radius
                                color: colorMouseArea.containsMouse ? (FluTheme.dark ? Qt.rgba(1, 1, 1, 0.1) : Qt.rgba(0, 0, 0, 0.1)) : "transparent"
                            }

                            // 选中指示器
                            FluIcon {
                                anchors.centerIn: parent
                                iconSource: FluentIcons.AcceptMedium
                                iconSize: 16
                                iconColor: {
                                    // 根据背景色亮度决定图标颜色
                                    var c = modelData.color.normal
                                    var luminance = c.r * 0.299 + c.g * 0.587 + c.b * 0.114
                                    return luminance > 0.5 ? "#000000" : "#ffffff"
                                }
                                visible: FluTheme.accentColor.normal.toString() === modelData.color.normal.toString()
                            }

                            MouseArea {
                                id: colorMouseArea
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: {
                                    FluTheme.accentColor = modelData.color
                                }
                            }

                            FluTooltip {
                                visible: colorMouseArea.containsMouse
                                text: modelData.name
                                delay: 500
                            }
                        }
                    }
                }

                // 分隔线
                Rectangle {
                    Layout.fillWidth: true
                    Layout.topMargin: 8
                    Layout.bottomMargin: 8
                    height: 1
                    color: FluTheme.dividerColor
                }

                // 自定义颜色区域
                FluText {
                    text: qsTr("Custom Color")
                    font: FluTextStyle.Caption
                    color: FluTheme.fontSecondaryColor
                }

                RowLayout {
                    spacing: 12

                    FluColorPicker {
                        id: customColorPicker
                        current: FluTheme.accentColor.normal
                        onAccepted: {
                            FluTheme.accentColor = FluColors.createAccentColor(current)
                        }
                    }

                    FluText {
                        text: qsTr("Click to pick a custom color")
                        color: FluTheme.fontSecondaryColor
                        Layout.alignment: Qt.AlignVCenter
                    }
                }
            }
        }

        ExpandableSettingCard {
            iconSource: FluentIcons.View
            title: qsTr("Navigation View Display Mode")
            description: {
                switch(GlobalModel.displayMode) {
                    case FluNavigationViewType.Top: return qsTr("Top navigation")
                    case FluNavigationViewType.Open: return qsTr("Always expanded")
                    case FluNavigationViewType.Compact: return qsTr("Compact mode")
                    case FluNavigationViewType.Minimal: return qsTr("Minimal mode")
                    case FluNavigationViewType.Auto: return qsTr("Auto adjust")
                    default: return ""
                }
            }

            ColumnLayout {
                width: parent.width
                spacing: 8

                Repeater {
                    model: [
                        {title: qsTr("Top"), mode: FluNavigationViewType.Top},
                        {title: qsTr("Open"), mode: FluNavigationViewType.Open},
                        {title: qsTr("Compact"), mode: FluNavigationViewType.Compact},
                        {title: qsTr("Minimal"), mode: FluNavigationViewType.Minimal},
                        {title: qsTr("Auto"), mode: FluNavigationViewType.Auto}
                    ]
                    delegate: FluRadioButton {
                        text: modelData.title
                        checked: GlobalModel.displayMode === modelData.mode
                        clickListener: function() {
                            GlobalModel.displayMode = modelData.mode
                        }
                    }
                }
            }
        }

        ExpandableSettingCard {
            iconSource: FluentIcons.Zoom
            title: qsTr("Interface Scale")
            description: {
                if (GlobalModel.dpiScale < 0) {
                    return qsTr("Follow system settings")
                }
                return Math.round(GlobalModel.dpiScale * 100) + "%"
            }

            ColumnLayout {
                width: parent.width
                spacing: 8

                Repeater {
                    model: [
                        {title: qsTr("System"), scale: -1.0},
                        {title: "100%", scale: 1.0},
                        {title: "125%", scale: 1.25},
                        {title: "150%", scale: 1.5},
                        {title: "175%", scale: 1.75},
                        {title: "200%", scale: 2.0}
                    ]
                    delegate: FluRadioButton {
                        text: modelData.title
                        checked: {
                            if (modelData.scale < 0) {
                                return GlobalModel.dpiScale < 0
                            }
                            return Math.abs(GlobalModel.dpiScale - modelData.scale) < 0.01
                        }
                        clickListener: function() {
                            GlobalModel.dpiScale = modelData.scale
                            dialog_restart.open()
                        }
                    }
                }
            }
        }
    }

    // === 窗口 ===
    SettingGroup {
        title: qsTr("Window")

        SettingCard {
            iconSource: FluentIcons.TitleBar
            title: qsTr("Use System AppBar")
            description: qsTr("Use native system title bar instead of custom one")

            FluToggleSwitch {
                checked: FluApp.useSystemAppBar
                onClicked: {
                    FluApp.useSystemAppBar = !FluApp.useSystemAppBar
                    dialog_restart.open()
                }
            }
        }

        SettingCard {
            iconSource: FluentIcons.FitPage
            title: qsTr("Fits AppBar Windows")
            description: qsTr("Adjust window content to fit the app bar")

            FluToggleSwitch {
                checked: window.fitsAppBarWindows
                onClicked: {
                    window.fitsAppBarWindows = !window.fitsAppBarWindows
                }
            }
        }
    }
}
