import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import FluentUI 1.0
import "../component"

FluScrollablePage {
    title: qsTr("PageIndicator")

    FluFrame {
        Layout.fillWidth: true
        Layout.preferredHeight: 180
        padding: 20

        ColumnLayout {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 16

            FluText {
                text: qsTr("Page-dot indicator with optional navigation buttons")
                font: FluTextStyle.Body
            }

            FluPageIndicator {
                id: indicator
                count: 5
                currentIndex: 2
                interactive: true
                showNavigationButtons: true
            }

            FluText {
                text: qsTr("Current page: %1").arg(indicator.currentIndex + 1)
                font: FluTextStyle.Caption
                color: FluTheme.fontSecondaryColor
            }
        }
    }

    CodeExpander {
        Layout.fillWidth: true
        Layout.topMargin: -6
        code: 'FluPageIndicator {
    count: 5
    currentIndex: 2
    interactive: true
    showNavigationButtons: true
}'
    }
}
