import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import FluentUI 1.0
import "../component"

FluScrollablePage {
    title: qsTr("Avatar")

    FluFrame {
        Layout.fillWidth: true
        Layout.preferredHeight: 180
        padding: 20

        RowLayout {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 24

            FluAvatar {
                size: 64
            }

            FluAvatar {
                size: 64
                text: "Ada Lovelace"
                backgroundColor: FluTheme.primaryColor
                foregroundColor: FluTheme.dark ? Qt.rgba(0, 0, 0, 1) : Qt.rgba(1, 1, 1, 1)
                showBorder: false
            }

            FluAvatar {
                size: 64
                text: "Grace Hopper"
                backgroundColor: FluTheme.itemCheckColor
            }

            FluAvatar {
                size: 64
                source: "qrc:/example/res/svg/avatar_1.svg"
            }

            FluAvatar {
                size: 96
                source: "qrc:/example/res/svg/avatar_2.svg"
            }
        }
    }

    CodeExpander {
        Layout.fillWidth: true
        Layout.topMargin: -6
        code: 'FluAvatar {
    size: 64
    text: "Ada Lovelace"
}

FluAvatar {
    size: 64
    source: "qrc:/example/res/svg/avatar_1.svg"
}'
    }
}
