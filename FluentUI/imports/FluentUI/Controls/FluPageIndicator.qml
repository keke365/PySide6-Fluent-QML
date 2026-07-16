import QtQuick
import QtQuick.Controls
import FluentUI

// Adapted from Rin-UI (MIT), Copyright (c) 2025 RinLit.

PageIndicator {
    id: control

    property bool showNavigationButtons: false
    property int navigationButtonSize: 24
    property int dotTouchSize: 12
    property int dotSize: 4
    property int currentDotSize: 6
    property int hoverDotSize: 6
    property color dotColor: FluTheme.fontTertiaryColor
    property color activeDotColor: FluTheme.fontSecondaryColor
    property color navigationColor: FluTheme.fontTertiaryColor
    property color navigationHoverColor: FluTheme.fontSecondaryColor

    spacing: 0
    implicitHeight: Math.max(24, dotTouchSize)
    leftPadding: showNavigationButtons ? navigationButtonSize : 0
    rightPadding: showNavigationButtons ? navigationButtonSize : 0

    Item {
        width: control.showNavigationButtons ? control.navigationButtonSize : 0
        height: control.implicitHeight
        anchors.left: parent.left
        visible: control.showNavigationButtons && control.currentIndex > 0
        enabled: control.enabled && control.interactive

        FluIcon {
            anchors.centerIn: parent
            iconSource: FluentIcons.CaretLeftSolid8
            iconSize: leftButtonMouseArea.pressed ? 10 : 12
            iconColor: leftButtonMouseArea.containsMouse ? control.navigationHoverColor : control.navigationColor
            opacity: parent.enabled ? 1 : 0.35
        }

        MouseArea {
            id: leftButtonMouseArea
            anchors.fill: parent
            enabled: parent.enabled
            hoverEnabled: true
            onClicked: control.currentIndex = Math.max(0, control.currentIndex - 1)
        }
    }

    Item {
        width: control.showNavigationButtons ? control.navigationButtonSize : 0
        height: control.implicitHeight
        anchors.right: parent.right
        visible: control.showNavigationButtons && control.currentIndex < control.count - 1
        enabled: control.enabled && control.interactive

        FluIcon {
            anchors.centerIn: parent
            iconSource: FluentIcons.CaretRightSolid8
            iconSize: rightButtonMouseArea.pressed ? 10 : 12
            iconColor: rightButtonMouseArea.containsMouse ? control.navigationHoverColor : control.navigationColor
            opacity: parent.enabled ? 1 : 0.35
        }

        MouseArea {
            id: rightButtonMouseArea
            anchors.fill: parent
            enabled: parent.enabled
            hoverEnabled: true
            onClicked: control.currentIndex = Math.min(control.count - 1, control.currentIndex + 1)
        }
    }

    delegate: Item {
        id: pageDotDelegate

        required property int index

        implicitWidth: control.dotTouchSize
        implicitHeight: control.dotTouchSize
        opacity: control.enabled ? 1 : 0.5

        readonly property int visualSize: {
            if (dotTapHandler.pressed) {
                return control.dotSize
            }
            if (index === control.currentIndex) {
                return control.currentDotSize
            }
            if (dotHoverHandler.hovered) {
                return control.hoverDotSize
            }
            return control.dotSize
        }

        Rectangle {
            anchors.centerIn: parent
            width: pageDotDelegate.visualSize
            height: pageDotDelegate.visualSize
            radius: width / 2
            color: pageDotDelegate.index === control.currentIndex ? control.activeDotColor : control.dotColor

            Behavior on width {
                enabled: FluTheme.animationEnabled
                NumberAnimation { duration: 100 }
            }

            Behavior on height {
                enabled: FluTheme.animationEnabled
                NumberAnimation { duration: 100 }
            }
        }

        HoverHandler {
            id: dotHoverHandler
            enabled: control.enabled && control.interactive
        }

        TapHandler {
            id: dotTapHandler
            enabled: control.enabled && control.interactive
            onTapped: control.currentIndex = pageDotDelegate.index
        }
    }
}
