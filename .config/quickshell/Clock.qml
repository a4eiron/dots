import QtQuick

BarButton {
    id: root
    required property date currentDate

    Text {
        text: Qt.formatDateTime(root.currentDate, "ddd, MMM dd  hh:mm")
        color: Theme.fg
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize
    }
}
