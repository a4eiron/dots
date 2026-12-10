import QtQuick
import Quickshell

BarButton {
    id: root

    active: menu.visible
    onClicked: menu.visible = !menu.visible

    Text {
        text: "\uf17c"
        color: "white"
        font.family: Theme.fontFamily
        font.pixelSize: 17
    }

    MenuPopup {
        id: menu
        target: root

        Repeater {
            model: [
                {
                    label: "Lock",
                    danger: false,
                    cmd: ["loginctl", "lock-session"]
                },
                {
                    label: "Suspend",
                    danger: false,
                    cmd: ["systemctl", "suspend"]
                },
                {
                    label: "Log Out",
                    danger: false,
                    cmd: ["niri", "msg", "action", "quit"]
                },
                {
                    label: "Restart",
                    danger: true,
                    cmd: ["systemctl", "reboot"]
                },
                {
                    label: "Shut Down",
                    danger: true,
                    cmd: ["systemctl", "poweroff"]
                }
            ]

            Rectangle {
                id: item
                required property var modelData

                width: parent.width
                height: Theme.menuItemHeight
                radius: Theme.radius
                color: area.containsMouse ? (modelData.danger ? Theme.critical : Theme.accent) : "transparent"

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    x: 10
                    text: item.modelData.label
                    color: area.containsMouse ? Theme.accentFg : Theme.fg
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSize
                }

                MouseArea {
                    id: area
                    anchors.fill: parent
                    hoverEnabled: true
                    onClicked: {
                        menu.visible = false;
                        Quickshell.execDetached(item.modelData.cmd);
                    }
                }
            }
        }
    }
}
