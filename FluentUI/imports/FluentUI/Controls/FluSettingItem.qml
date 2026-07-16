import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import FluentUI

// Adapted from Rin-UI (MIT), Copyright (c) 2025 RinLit.

Item {
    id: control

    default property alias action: actionContainer.data
    property string title: ""
    property string description: ""
    property int iconSource: 0
    property bool iconVisible: iconSource > 0
    property int leftPadding: 15
    property int rightPadding: 15
    property int topPadding: 13
    property int bottomPadding: 13

    Layout.fillWidth: true
    implicitWidth: 360
    implicitHeight: Math.max(56, contentLayout.implicitHeight + topPadding + bottomPadding)

    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: 1
        color: FluTheme.dividerColor
    }

    RowLayout {
        id: contentLayout
        anchors.fill: parent
        anchors.leftMargin: control.leftPadding
        anchors.rightMargin: control.rightPadding
        anchors.topMargin: control.topPadding
        anchors.bottomMargin: control.bottomPadding
        spacing: 16

        FluIcon {
            Layout.preferredWidth: control.iconVisible ? 22 : 0
            Layout.preferredHeight: control.iconVisible ? 22 : 0
            Layout.alignment: Qt.AlignVCenter
            iconSource: control.iconSource
            iconSize: 22
            iconColor: FluTheme.primaryColor
            visible: control.iconVisible
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignVCenter
            spacing: 2

            FluText {
                text: control.title
                font: FluTextStyle.BodyStrong
                Layout.fillWidth: true
                maximumLineCount: 2
                elide: Text.ElideRight
                visible: control.title.length > 0
            }

            FluText {
                text: control.description
                font: FluTextStyle.Caption
                color: FluTheme.fontSecondaryColor
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
                maximumLineCount: 3
                elide: Text.ElideRight
                visible: control.description.length > 0
            }
        }

        RowLayout {
            id: actionContainer
            Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
            spacing: 8
        }
    }
}
