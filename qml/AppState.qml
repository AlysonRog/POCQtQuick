pragma Singleton
import QtQuick

QtObject {
    id: appState

    // "image" or "graph"
    property string mode: "image"

    // Default to a bundled sample; user can load another from disk.
    property url imageUrl: "qrc:/assets/assets/nostress.jpg"

    function modeChangedByTouch(newMode) {
        mode = newMode
        console.log("Display set to: ", newMode)
    }
}

