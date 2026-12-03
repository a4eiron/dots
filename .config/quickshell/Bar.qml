import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io

Scope {
    id: barScope

    property bool barVisible: true

    IpcHandler {
        target: "bar"

        function toggle(): void {
            barScope.barVisible = !barScope.barVisible;
        }
    }

    readonly property int barHeight: 24

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: barWindow
            required property var modelData
            screen: modelData
            visible: barScope.barVisible

            implicitHeight: barScope.barHeight
            color: "transparent"

            margins {
                left: 6
                right: 6
            }

            anchors {
                top: true
                left: true
                right: true
            }

            Workspaces {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                height: parent.height
                outputName: modelData.name
            }

            Clock {
                anchors.centerIn: parent
                currentDate: clock.date
            }

            Row {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                height: parent.height
                spacing: 4

                SysTray {
                    anchors.verticalCenter: parent.verticalCenter
                }

                Battery {
                    anchors.verticalCenter: parent.verticalCenter
                }
                Powermenu {
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }
    }
}
