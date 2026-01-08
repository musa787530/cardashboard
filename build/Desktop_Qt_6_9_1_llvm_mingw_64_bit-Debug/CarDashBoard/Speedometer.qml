import QtQuick 2.15
import QtQuick.Shapes 1.15

Item {
    property int speedValue: 0
    property int maxSpeed: 200

    width: 200
    height: 200

    Canvas {
        id: canvas
        width: parent.width
        height: parent.height
        onPaint: {
            var ctx = canvas.getContext('2d')
            var radius = Math.min(width, height) / 2
            ctx.translate(width / 2, height / 2)
            ctx.beginPath()
            ctx.arc(0, 0, radius - 10, Math.PI * 0.75, Math.PI * 2.25)
            ctx.lineWidth = 20
            ctx.strokeStyle = "#444"
            ctx.stroke()

            var angle = (speedValue / maxSpeed) * 1.5 - 0.75 // Map speed to angle
            ctx.beginPath()
            ctx.arc(0, 0, radius - 10, Math.PI * 0.75, Math.PI * 0.75 + angle)
            ctx.lineWidth = 20
            ctx.strokeStyle = "#0f0"
            ctx.stroke()
        }
    }

    Text {
        anchors.centerIn: parent
        text: speedValue + " km/h"
        color: "#fff"
        font.pixelSize: 24
    }
}
