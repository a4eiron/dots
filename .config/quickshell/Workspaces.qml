import QtQuick
import Quickshell
import Quickshell.Io

Row {
    id: root

    required property string outputName
    property var workspaces: []

    spacing: 4

    Process {
        id: eventStream
        command: ["niri", "msg", "-j", "event-stream"]
        running: true

        stdout: SplitParser {
            onRead: line => {
                try {
                    const event = JSON.parse(line);
                    if (event.WorkspacesChanged) {
                        root.workspaces = event.WorkspacesChanged.workspaces.filter(ws => ws.output === root.outputName).sort((a, b) => a.idx - b.idx);
                    } else if (event.WorkspaceActivated) {
                        root.workspaces = root.workspaces.map(ws => {
                            const updated = Object.assign({}, ws);
                            if (ws.id === event.WorkspaceActivated.id) {
                                updated.is_focused = event.WorkspaceActivated.focused;
                                updated.is_active = true;
                            } else {
                                updated.is_active = false;
                                if (event.WorkspaceActivated.focused) {
                                    updated.is_focused = false;
                                }
                            }
                            return updated;
                        });
                    }
                } catch (e) {}
            }
        }
    }

    Process {
        id: niriAction
    }

    Repeater {
        model: root.workspaces

        Rectangle {
            required property var modelData

            implicitWidth: wsText.implicitWidth + 14
            implicitHeight: root.parent ? root.parent.height - 2 : 26
            color: modelData.is_active ? "white" : "transparent"
            border.color: "white"
            border.width: 1
            radius: 0

            Text {
                id: wsText
                anchors.centerIn: parent
                text: modelData.name ? modelData.name : modelData.idx
                color: modelData.is_active ? "black" : "white"
                font.pixelSize: 14
                font.family: "Helix Mono"
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    niriAction.command = ["niri", "msg", "action", "focus-workspace", String(modelData.idx)];
                    niriAction.running = true;
                }
            }
        }
    }
}
