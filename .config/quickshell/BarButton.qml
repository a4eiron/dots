import QtQuick

Rectangle {
    id: root

    default property alias content: row.data
    property bool active: false

    signal clicked
    signal scrolled(int delta)

    implicitWidth: row.implicitWidth + Theme.itemPadding
    implicitHeight: Theme.itemHeight
    radius: Theme.radius
    color: active || area.containsMouse ? Theme.hoverBg : "transparent"

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 6
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        onClicked: root.clicked()
        onWheel: wheel => root.scrolled(wheel.angleDelta.y)
    }
}
