import QtQuick 2.15
import QtQuick.Controls 2.15

Item {
    property int temperatureValue: 25

    width: 200
    height: 50

    Rectangle {
        width: parent.width
        height: parent.height
        color: "#222"
        radius: 10

        ProgressBar {
            anchors.fill: parent
            value: temperatureValue
            from: -30
            to: 50
            color: "#0ff"
            border.width: 0
        }

        Text {
            anchors.centerIn: parent
            text: temperatureValue + "°C"
            color: "#fff"
            font.pixelSize: 18
        }
    }
}
