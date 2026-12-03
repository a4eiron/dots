import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets

Rectangle {
    id: root

    visible: SystemTray.items.values.length > 0

    implicitWidth: trayRow.implicitWidth + 14
    implicitHeight: parent ? parent.height - 2 : 26
    color: "transparent"
    border.color: "white"
    border.width: 1
    radius: 0

    Row {
        id: trayRow
        anchors.centerIn: parent
        spacing: 8

        Repeater {
            model: SystemTray.items

            MouseArea {
                id: itemArea
                required property SystemTrayItem modelData

                implicitWidth: 16
                implicitHeight: 16
                acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

                IconImage {
                    anchors.fill: parent
                    source: itemArea.modelData.icon
                }

                onClicked: mouse => {
                    if (mouse.button === Qt.LeftButton) {
                        itemArea.modelData.activate();
                    } else if (mouse.button === Qt.MiddleButton) {
                        itemArea.modelData.secondaryActivate();
                    } else if (mouse.button === Qt.RightButton && itemArea.modelData.hasMenu) {
                        const pos = itemArea.mapToItem(null, 0, itemArea.height + 4);
                        itemArea.modelData.display(itemArea.QsWindow.window, Math.round(pos.x), Math.round(pos.y));
                    }
                }
            }
        }
    }
}
