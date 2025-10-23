import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuickTest 1.0
import AppState 1.0

Window {
    id: win
    width: 600
    height: 400
    visible: false  // shown from C++
    title: "Touch Display"

    Rectangle {
        anchors.fill: parent
        color: "#202124"

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 24
            spacing: 16

            Label {
                text: "Touch Controls"
                color: "white"
                font.pixelSize: 24
                Layout.alignment: Qt.AlignHCenter
            }

            Item { Layout.fillHeight: true }

            GridLayout {
                Layout.fillWidth: true
                columns: 2
                columnSpacing: 16
                rowSpacing: 16

                Button {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 120
                    text: "Show Graph"
                    font.pixelSize: 20
                    onClicked: {
                        AppState.modeChangedByTouch("graph")
                    }
                }

                Button {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 120
                    text: "Show Image"
                    font.pixelSize: 20
                    onClicked: {
                        AppState.modeChangedByTouch("image")
                    }
                }
            }

            Item { Layout.fillHeight: true }

            // Status footer
            Label {
                text: "Current: " + AppState.mode
                color: "#cfcfcf"
                Layout.alignment: Qt.AlignHCenter
            }
        }
    }
}
