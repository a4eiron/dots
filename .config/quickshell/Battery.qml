import QtQuick
import Quickshell
import Quickshell.Services.UPower
import Quickshell.Widgets

BarButton {
    id: root

    readonly property var battery: UPower.displayDevice
    readonly property int percentage: Math.round(battery.percentage * 100)
    readonly property bool plugged: !UPower.onBattery
    readonly property color stateColor: plugged ? Theme.success : percentage <= 20 ? Theme.critical : Theme.fg
    property int notified: 0 // 0 none, 1 low, 2 critical

    visible: battery.ready && battery.isLaptopBattery

    function check() {
        if (!battery.ready || !battery.isLaptopBattery)
            return;
        if (plugged || percentage > 30) {
            notified = 0;
            return;
        }
        const level = percentage <= 20 ? 2 : 1;
        if (level > notified) {
            notified = level;
            Quickshell.execDetached(["notify-send", "-u", level === 2 ? "critical" : "normal", "-a", "Battery", level === 2 ? "Battery Critical" : "Battery Low", "Battery is at " + percentage + "%"]);
        }
    }

    onPercentageChanged: check()
    onPluggedChanged: check()

    IconImage {
        anchors.verticalCenter: parent.verticalCenter
        implicitSize: Theme.iconSize
        rotation: 90
        source: {
            const p = root.percentage;
            const level = p <= 10 ? "000" : p <= 25 ? "020" : p <= 45 ? "040" : p <= 65 ? "060" : p <= 85 ? "080" : "100";
            return Quickshell.iconPath("battery-" + level + (root.plugged ? "-charging" : ""), "battery-missing");
        }
    }

    Text {
        text: root.percentage + "%"
        color: root.stateColor
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize
    }
}
