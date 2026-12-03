import QtQuick
import Quickshell

Rectangle {
    id: root

    implicitWidth: powerText.implicitWidth + 18
    implicitHeight: parent ? parent.height - 2 : 26

    color: popup.visible ? "white" : "transparent"
    border.color: "white"
    border.width: 1

    Text {
        id: powerText
        anchors.centerIn: parent
        text: "\udb82\udd06"
        color: popup.visible ? "black" : "white"
        font.pixelSize: 16
        font.family: "Helix Mono"
    }

    MouseArea {
        anchors.fill: parent
        onClicked: popup.visible = !popup.visible
    }

    PopupWindow {
        id: popup
        visible: false
        grabFocus: true

        anchor.item: root
        anchor.edges: Edges.Bottom | Edges.Right
        anchor.gravity: Edges.Bottom | Edges.Left
        anchor.margins.top: 4

        implicitWidth: 120
        implicitHeight: menuCol.implicitHeight
        color: "transparent"

        Rectangle {
            anchors.fill: parent
            color: "black"
            border.color: "white"
            border.width: 1

            Column {
                id: menuCol
                width: parent.width

                Repeater {
                    model: [
                        { label: "Lock",     cmd: ["loginctl", "lock-session"] },
                        { label: "Suspend",  cmd: ["systemctl", "suspend"] },
                        { label: "Logout",   cmd: ["niri", "msg", "action", "quit"] },
                        { label: "Reboot",   cmd: ["systemctl", "reboot"] },
                        { label: "Shutdown", cmd: ["systemctl", "poweroff"] }
                    ]

                    delegate: Rectangle {
                        required property var modelData
                        width: menuCol.width
                        height: 28
                        color: itemArea.containsMouse ? "white" : "transparent"

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.left: parent.left
                            anchors.leftMargin: 10
                            text: parent.modelData.label
                            color: itemArea.containsMouse ? "black" : "white"
                            font.pixelSize: 14
                            font.family: "Helix Mono"
                        }

                        MouseArea {
                            id: itemArea
                            anchors.fill: parent
                            hoverEnabled: true
                            onClicked: {
                                popup.visible = false
                                Quickshell.execDetached(parent.modelData.cmd)
                            }
                        }
                    }
                }
            }
        }
    }
}
