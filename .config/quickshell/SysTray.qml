import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets

Row {
    spacing: 14
    visible: SystemTray.items.values.length > 0
    rightPadding: 8

    Repeater {
        model: SystemTray.items

        MouseArea {
            id: item
            required property SystemTrayItem modelData

            implicitWidth: Theme.iconSize
            implicitHeight: Theme.iconSize
            acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

            IconImage {
                anchors.fill: parent
                source: item.modelData.icon
            }

            onClicked: mouse => {
                if (mouse.button === Qt.MiddleButton) {
                    item.modelData.secondaryActivate();
                } else if (mouse.button === Qt.LeftButton && !item.modelData.onlyMenu) {
                    item.modelData.activate();
                } else if (item.modelData.hasMenu) {
                    const pos = item.mapToItem(null, 0, item.height + 6);
                    item.modelData.display(item.QsWindow.window, Math.round(pos.x), Math.round(pos.y));
                }
            }
        }
    }
}
