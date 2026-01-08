import QtQuick 2.15
import QtQuick.Shapes 1.15

Item {
    property real fuelLevel: 0.5  // 0 to 1

    width: 150
    height: 150

    Canvas {
        id: fuelCanvas
        width: parent.width
        height: parent.height
        onPaint: {
            var ctx = fuelCanvas.getContext('2d')
            var radius = Math.min(width, height) / 2
            ctx.translate(width / 2, height / 2)
            ctx.beginPath()
            ctx.arc(0, 0, radius - 10, Math.PI, 0)
            ctx.lineWidth = 20
            ctx.strokeStyle = "#444"
            ctx.stroke()

            var angle = fuelLevel * Math.PI  // Map fuel level to angle
            ctx.beginPath()
            ctx.arc(0, 0, radius - 10, Math.PI, Math.PI - angle)
            ctx.lineWidth = 20
            ctx.strokeStyle = "#f00"
            ctx.stroke()
        }
    }

    Text {
        anchors.centerIn: parent
        text: Math.round(fuelLevel * 100) + "%"
        color: "#fff"
        font.pixelSize: 20
    }
}
