import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import FluentUI 1.0
import "../component"

FluScrollablePage {
    title: qsTr("Setting Controls")

    FluFrame {
        Layout.fillWidth: true
        Layout.preferredHeight: 320
        padding: 20

        ColumnLayout {
            anchors.fill: parent
            spacing: 12

            FluSettingCard {
                title: qsTr("Theme")
                description: qsTr("Reusable card row with icon, text, and trailing action content.")
                iconSource: FluentIcons.Brightness

                FluToggleSwitch {
                    text: qsTr("Dark")
                    checked: FluTheme.dark
                    clickListener: function() {
                        FluTheme.darkMode = checked ? FluThemeType.Light : FluThemeType.Dark
                    }
                }
            }

            FluSettingItem {
                title: qsTr("Compact setting item")
                description: qsTr("A flat settings row with a divider and trailing action content.")
                iconSource: FluentIcons.Settings

                FluButton {
                    text: qsTr("Action")
                }
            }

            FluSettingExpander {
                title: qsTr("Advanced options")
                description: qsTr("Expandable settings card for secondary controls.")
                iconSource: FluentIcons.Settings
                expanded: true

                FluCheckBox {
                    text: qsTr("Enable option A")
                }

                FluCheckBox {
                    text: qsTr("Enable option B")
                }
            }
        }
    }

    CodeExpander {
        Layout.fillWidth: true
        Layout.topMargin: -6
        code: 'FluSettingCard {
    title: qsTr("Theme")
    description: qsTr("Reusable settings card")
    iconSource: FluentIcons.Brightness
    FluToggleSwitch { text: qsTr("Dark") }
}

FluSettingExpander {
    title: qsTr("Advanced options")
    expanded: true
    FluCheckBox { text: qsTr("Enable option A") }
}'
    }
}
