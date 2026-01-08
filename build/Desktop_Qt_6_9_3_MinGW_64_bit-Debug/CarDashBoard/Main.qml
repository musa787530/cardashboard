import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Shapes 1.15

ApplicationWindow {
    visible: true
    width: 600
    height: 400
    title: "Car Dashboard"

    Rectangle {
        id: dashboard
        width: parent.width
        height: parent.height
        color: "#2a2a2a"

        // Speedometer
        Speedometer {
            id: speedometer
            anchors.centerIn: parent
            speedValue: 40  // Initial speed
        }

        // Fuel Gauge
        FuelGauge {
            id: fuelGauge
            anchors.top: speedometer.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            fuelLevel: 0.75  // 75% full
        }

        // Temperature Gauge
        TemperatureGauge {
            id: temperatureGauge
            anchors.top: fuelGauge.bottom
            anchors.horizontalCenter: parent.horizontalCenter
            temperatureValue: 25  // In Celsius
        }

        // Buttons
        Button {
            text: "Increase Speed"
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            onClicked: speedometer.speedValue += 10
        }

        Button {
            text: "Decrease Speed"
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            onClicked: speedometer.speedValue -= 10
        }
    }
}
