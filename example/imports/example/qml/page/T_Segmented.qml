import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import FluentUI 1.0
import "../component"

FluScrollablePage {
    title: qsTr("Segmented")

    FluFrame {
        Layout.fillWidth: true
        Layout.preferredHeight: 180
        padding: 20

        ColumnLayout {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 16

            FluSegmented {
                id: segmented

                FluSegmentedItem {
                    text: qsTr("Day")
                }

                FluSegmentedItem {
                    text: qsTr("Week")
                }

                FluSegmentedItem {
                    text: qsTr("Month")
                }
            }

            FluText {
                text: qsTr("Selected index: %1").arg(segmented.currentIndex)
                font: FluTextStyle.Caption
                color: FluTheme.fontSecondaryColor
            }
        }
    }

    CodeExpander {
        Layout.fillWidth: true
        Layout.topMargin: -6
        code: 'FluSegmented {
    FluSegmentedItem { text: qsTr("Day") }
    FluSegmentedItem { text: qsTr("Week") }
    FluSegmentedItem { text: qsTr("Month") }
}'
    }
}
