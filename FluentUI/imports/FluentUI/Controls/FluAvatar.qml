import QtQuick
import QtQuick.Controls
import Qt5Compat.GraphicalEffects
import FluentUI

// Adapted from Rin-UI (MIT), Copyright (c) 2025 RinLit.

Item {
    id: control

    property int size: 40
    property string source: ""
    property string text: ""
    property int iconSource: FluentIcons.Contact
    property int radius: Math.min(width, height) / 2
    property bool showBorder: true
    property color backgroundColor: FluTheme.dark ? Qt.rgba(1, 1, 1, 0.08) : Qt.rgba(0, 0, 0, 0.06)
    property color borderColor: FluTheme.dividerColor
    property color foregroundColor: FluTheme.fontPrimaryColor
    property color iconColor: FluTheme.fontSecondaryColor

    implicitWidth: size
    implicitHeight: size
    opacity: enabled ? 1 : 0.4

    Rectangle {
        id: avatarBackground
        anchors.fill: parent
        color: control.backgroundColor
        radius: control.radius
        border.width: control.showBorder ? 1 : 0
        border.color: control.borderColor
    }

    FluIcon {
        anchors.centerIn: parent
        iconSource: control.iconSource
        iconSize: Math.round(Math.min(control.width, control.height) * 0.5)
        iconColor: control.iconColor
        visible: control.source === "" && control.initialsFromText(control.text) === ""
    }

    FluText {
        anchors.centerIn: parent
        text: control.initialsFromText(control.text)
        color: control.foregroundColor
        font.bold: true
        font.pixelSize: Math.max(10, Math.round(Math.min(control.width, control.height) * 0.38))
        visible: control.source === "" && text !== ""
    }

    Image {
        anchors.fill: parent
        source: control.source
        visible: control.source !== ""
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        smooth: true
        mipmap: true
    }

    layer.enabled: !FluTools.isSoftware()
    layer.effect: OpacityMask {
        maskSource: Rectangle {
            width: control.width
            height: control.height
            radius: control.radius
        }
    }

    Behavior on opacity {
        enabled: FluTheme.animationEnabled
        NumberAnimation {
            duration: 167
            easing.type: Easing.InOutCubic
        }
    }

    function initialsFromText(sourceText) {
        const trimmedText = sourceText.trim()
        if (trimmedText.length === 0) {
            return ""
        }

        const textParts = trimmedText.split(/\s+/)
        const firstInitial = textParts[0].charAt(0)
        const lastInitial = textParts.length > 1 ? textParts[textParts.length - 1].charAt(0) : ""
        return (firstInitial + lastInitial).toUpperCase()
    }
}
