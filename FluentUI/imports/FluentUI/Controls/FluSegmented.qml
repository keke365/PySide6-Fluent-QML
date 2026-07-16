import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Basic
import FluentUI

// Adapted from Rin-UI (MIT), Copyright (c) 2025 RinLit.

TabBar {
    id: control

    property int radius: 4
    property color backgroundColor: FluTheme.dark ? Qt.rgba(1, 1, 1, 0.04) : Qt.rgba(0, 0, 0, 0.04)
    property color borderColor: FluTheme.dividerColor

    padding: 2
    spacing: 0
    implicitWidth: Math.max(40, contentItem.implicitWidth + leftPadding + rightPadding)
    implicitHeight: 32

    background: Rectangle {
        color: control.backgroundColor
        radius: control.radius
        border.width: 1
        border.color: control.borderColor
    }
}
