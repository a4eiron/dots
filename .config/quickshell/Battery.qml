//@ pragma IconTheme Papirus
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower
import Quickshell.Widgets

Rectangle {
    id: root

    readonly property var battery: UPower.displayDevice
    readonly property int percentage: Math.round(battery.percentage * 100)
    readonly property bool isCharging: !UPower.onBattery

    readonly property string batteryIconName: {
        let level = "100";
        if (percentage <= 10) level = "000";
        else if (percentage <= 25) level = "020";
        else if (percentage <= 45) level = "040";
        else if (percentage <= 65) level = "060";
        else if (percentage <= 85) level = "080";

        let suffix = isCharging ? "-charging" : "";
        return "battery-" + level + suffix;
    }

    property int lastNotifiedLevel: 100

    visible: battery.ready && battery.isLaptopBattery

    implicitWidth: contentRow.implicitWidth + 18
    implicitHeight: parent ? parent.height - 2 : 26
    color: "transparent"
    border.color: "white"
    border.width: 1
    radius: 0

    Row {
        id: contentRow
        anchors.centerIn: parent
        spacing: 6

        IconImage {
            anchors.verticalCenter: parent.verticalCenter
            source: Quickshell.iconPath(root.batteryIconName, "battery-missing")
            implicitSize: 16
            rotation: 90
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: root.percentage + "%"
            color: "white"
            font.pixelSize: 14
            font.family: "Helix Mono"
        }
    }

    Process {
        id: notification

        command: [
            "notify-send",
            "-u", "critical",
            "-a", "Battery",
            "Battery Critical",
            "Battery is at " + root.percentage + "%"
        ]
    }

    onPercentageChanged: {
        if (!root.isCharging &&
            root.percentage <= 30 &&
            root.percentage < root.lastNotifiedLevel) {

            notification.running = true
            root.lastNotifiedLevel = root.percentage
        }

        if (root.percentage > 30) {
            root.lastNotifiedLevel = 100
        }
    }
}
