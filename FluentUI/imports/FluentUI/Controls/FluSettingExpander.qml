import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import FluentUI

// Adapted from Rin-UI (MIT), Copyright (c) 2025 RinLit.

FluFrame {
    id: control

    default property alias content: expandedContent.data
    property alias action: actionContainer.data
    property string title: ""
    property string description: ""
    property int iconSource: 0
    property bool iconVisible: iconSource > 0
    property bool expanded: false
    property int cardPadding: 16
    property int contentSpacing: 12
    property real revealHeight: expanded ? expandedContent.implicitHeight : 0

    signal toggled(bool expanded)

    Layout.fillWidth: true
    padding: 0
    clip: true
    implicitWidth: 360
    implicitHeight: Math.max(68, headerLayout.implicitHeight + cardPadding * 2 + (revealHeight > 0 ? revealHeight + contentSpacing : 0))

    Behavior on revealHeight {
        enabled: FluTheme.animationEnabled
        NumberAnimation {
            duration: 167
            easing.type: Easing.OutCubic
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: control.cardPadding
        spacing: control.revealHeight > 0 ? control.contentSpacing : 0

        RowLayout {
            id: headerLayout
            Layout.fillWidth: true
            spacing: 16

            Rectangle {
                Layout.preferredWidth: control.iconVisible ? 40 : 0
                Layout.preferredHeight: control.iconVisible ? 40 : 0
                Layout.alignment: Qt.AlignVCenter
                radius: 8
                color: FluTheme.dark ? Qt.rgba(1, 1, 1, 0.05) : Qt.rgba(0, 0, 0, 0.03)
                visible: control.iconVisible

                FluIcon {
                    anchors.centerIn: parent
                    iconSource: control.iconSource
                    iconSize: 20
                    iconColor: FluTheme.primaryColor
                }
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

            FluIconButton {
                iconSource: control.expanded ? FluentIcons.ChevronUp : FluentIcons.ChevronDown
                iconSize: 12
                onClicked: control.toggle()
            }
        }

        Item {
            Layout.fillWidth: true
            Layout.leftMargin: control.iconVisible ? 56 : 0
            Layout.preferredHeight: control.revealHeight
            clip: true
            visible: control.revealHeight > 0

            ColumnLayout {
                id: expandedContent
                width: parent.width
                spacing: 8
            }
        }
    }

    function toggle() {
        expanded = !expanded
        toggled(expanded)
    }
}
