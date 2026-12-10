import QtQuick
import Quickshell

PopupWindow {
    id: popup

    default property alias content: column.data
    required property Item target
    property bool alignRight: false
    property int menuWidth: 160

    visible: false
    grabFocus: true
    color: "transparent"

    anchor.item: target
    anchor.edges: Edges.Bottom | (alignRight ? Edges.Right : Edges.Left)
    anchor.gravity: Edges.Bottom | (alignRight ? Edges.Left : Edges.Right)
    anchor.margins.top: -4

    implicitWidth: menuWidth
    implicitHeight: column.implicitHeight + Theme.popupPadding * 2

    Rectangle {
        anchors.fill: parent
        color: Theme.popupBg
        border.color: Theme.border
        border.width: 1
        radius: Theme.popupRadius

        Column {
            id: column
            x: Theme.popupPadding
            y: Theme.popupPadding
            width: parent.width - Theme.popupPadding * 2
        }
    }
}
