import QtQuick
import QtQuick.Dialogs
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Shapes
import QtQuickTest 1.0
import "."
import AppState 1.0

Window {
    id: win
    width: 1280
    height: 720
    visible: false    // shown from C++

    title: "Main Display"

    property bool showCircle: false
    property var appState: AppState

    Rectangle {
        anchors.fill: parent
        color: "#111111"

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 16
            spacing: 12

            // Top bar
            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Label {
                    text: appState.mode === "image" ? "Image Mode" : "Graph Mode"
                    font.pixelSize: 20
                    color: "white"
                    Layout.alignment: Qt.AlignVCenter
                }
                Item { Layout.fillWidth: true }

                // Only visible in image mode
                Button {
                    visible: appState.mode === "image"
                    text: "Load Image..."
                    onClicked: fileDialog.open()
                }
                Button {
                    visible: appState.mode === "image"
                    text: showCircle ? "Hide Circle" : "Draw Circle"
                    onClicked: showCircle = !showCircle
                }
            }

            // Content
            StackLayout {
                id: stack
                currentIndex: appState.mode === "image" ? 0 : 1
                Layout.fillWidth: true
                Layout.fillHeight: true

                // PAGE 0: Image view with circle overlay
                Item {
                    id: imagePage
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    clip: true

                    Image {
                        id: img
                        anchors.fill: parent
                        fillMode: Image.Stretch
                        source: appState.imageUrl
                    }

                    Canvas {
                        id: canvas
                        anchors.fill: parent
                        visible: showCircle
                        onPaint: {
                            var ctx = getContext("2d")
                            ctx.clearRect(0, 0, width, height)
                            ctx.lineWidth = 2
                            ctx.strokeStyle = "blue"

                            for (var i = 0; i < circles.length; i++) {
                                var c = circles[i]
                                ctx.beginPath()
                                ctx.arc(c.x, c.y, c.r, 0, 2 * Math.PI)
                                ctx.stroke()
                            }
                        }

                        property var circles: []

                        MouseArea {
                            anchors.fill: parent
                            onClicked: {
                                // Add a new circle at click position
                                canvas.circles.push({ x: mouse.x, y: mouse.y, r: 30 })
                                canvas.requestPaint()
                            }
                        }
                    }
                }

                // PAGE 1: Exponential chart
                Item {
                    id: chartPage
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                   GraphExp {
                       anchors.fill: parent
                       k: 1.0
                   }
                }
            }
        }
    }

    FileDialog {
        id: fileDialog
        title: "Choose an image"
        nameFilters: [ "Images (*.png *.jpg *.jpeg *.bmp *.gif)" ]
        onAccepted: {
            appState.imageUrl = selectedFile
            // Ensure we’re in image mode when a new image is picked
            appState.mode = "image"
        }
    }
}
