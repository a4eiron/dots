import QtQuick

Rectangle {
    id: root

    required property date currentDate

    readonly property string timeText: Qt.formatDateTime(root.currentDate, "hh:mm:ss")
    readonly property string dateText: Qt.formatDateTime(root.currentDate, "ddd, MMM dd yyyy")

    implicitWidth: clockText.implicitWidth + 18
    implicitHeight: parent ? parent.height - 2 : 26
    color: "transparent"
    border.color: "white"
    border.width: 1
    radius: 0

    Text {
        id: clockText
        anchors.centerIn: parent
        text: clockHover.containsMouse ? root.dateText : root.timeText
        color: "white"
        font.pixelSize: 14
        font.family: "Helix Mono"
    }

    MouseArea {
        id: clockHover
        anchors.fill: parent
        hoverEnabled: true
    }
}
