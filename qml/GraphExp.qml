import QtQuick
import QtCharts

ChartView {
    id: graphExp
    property real k: 1.0
    anchors.fill: parent

    antialiasing: true
    legend.visible: false
    backgroundRoundness: 8

    ValueAxis { id: axX; min: 0; max: 5; tickCount: 6; titleText: "x" }
    ValueAxis { id: axY; min: 1; max: 150; tickCount: 6; titleText: "exp(k·x)" }

    LineSeries {
        id: series
        axisX: axX
        axisY: axY
    }

    Component.onCompleted: {
        series.clear()
        let points = 200
        for (let i = 0; i <= points; ++i) {
            let x = 5 * i / points
            let y = Math.exp(k * x)
            series.append(x, y)
        }
    }
}
