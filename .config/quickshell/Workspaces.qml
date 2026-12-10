import QtQuick
import Quickshell

Row {
    id: root

    required property string outputName

    spacing: Theme.spacing

    Repeater {
        model: Niri.workspaces.filter(w => w.output === root.outputName).sort((a, b) => a.idx - b.idx)

        Rectangle {
            id: ws
            required property var modelData

            width: Math.max(20, label.implicitWidth + 10)
            height: 20
            radius: Theme.radius
            color: modelData.is_urgent ? Theme.critical : modelData.is_active ? Theme.accent : area.containsMouse ? Theme.hoverBg : "transparent"

            Text {
                id: label
                anchors.centerIn: parent
                text: ws.modelData.name || ws.modelData.idx
                color: ws.modelData.is_active || ws.modelData.is_urgent ? Theme.accentFg : Theme.fgMuted
                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSize
                // font.bold: ws.modelData.is_active
            }

            MouseArea {
                id: area
                anchors.fill: parent
                hoverEnabled: true
                onClicked: Quickshell.execDetached(["sh", "-c", "niri msg action focus-monitor \"$1\" && niri msg action focus-workspace \"$2\"", "sh", root.outputName, String(ws.modelData.idx)])
            }
        }
    }
}
