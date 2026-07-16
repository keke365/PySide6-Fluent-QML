import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic
import FluentUI

// Adapted from Rin-UI (MIT), Copyright (c) 2025 RinLit.

TabButton {
    id: control

    property bool disabled: false
    property int iconSource: 0
    property int iconSize: 16
    property int radius: 4
    property color checkedColor: FluTheme.frameActiveColor
    property color hoveredColor: FluTheme.itemHoverColor
    property color normalColor: Qt.rgba(0, 0, 0, 0)
    property color borderColor: FluTheme.dividerColor
    property color textColor: enabled ? FluTheme.fontPrimaryColor : FluTheme.fontTertiaryColor
    property color iconColor: textColor

    enabled: !disabled
    implicitWidth: Math.max(contentRow.implicitWidth + 26, 40)
    implicitHeight: 28
    font: FluTextStyle.Body

    background: Rectangle {
        anchors.centerIn: parent
        width: control.checked ? parent.width : parent.width - 6
        height: control.checked ? parent.height : parent.height - 6
        radius: control.radius
        color: {
            if (control.checked) {
                return control.checkedColor
            }
            return control.hovered ? control.hoveredColor : control.normalColor
        }
        border.width: control.checked ? 1 : 0
        border.color: control.borderColor

        Behavior on width {
            enabled: FluTheme.animationEnabled
            NumberAnimation { duration: 100 }
        }

        Behavior on height {
            enabled: FluTheme.animationEnabled
            NumberAnimation { duration: 100 }
        }
    }

    contentItem: Item {
        implicitWidth: contentRow.implicitWidth
        implicitHeight: Math.max(contentRow.implicitHeight, 24)

        Row {
            id: contentRow
            anchors.centerIn: parent
            spacing: 8

            FluIcon {
                iconSource: control.iconSource
                iconSize: control.iconSize
                iconColor: control.iconColor
                visible: control.iconSource > 0
                anchors.verticalCenter: parent.verticalCenter
            }

            FluText {
                text: control.text
                font: control.font
                color: control.textColor
                visible: control.text.length > 0
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    opacity: enabled ? (pressed ? 0.72 : 1) : 0.5

    Behavior on opacity {
        enabled: FluTheme.animationEnabled
        NumberAnimation {
            duration: 100
            easing.type: Easing.InOutCubic
        }
    }
}
