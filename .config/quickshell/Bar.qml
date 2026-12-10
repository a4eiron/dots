import QtQuick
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

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: barWindow
            required property var modelData
            // margins {
            //     top: 6
            //     left: 6
            //     right: 6
            // }

            screen: modelData
            visible: barScope.barVisible
            implicitHeight: Theme.barHeight
            color: Theme.barBg

            anchors {
                top: true
                left: true
                right: true
            }

            Row {
                anchors.left: parent.left
                anchors.leftMargin: 6
                anchors.verticalCenter: parent.verticalCenter
                spacing: Theme.spacing

                LogoMenu {}

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    leftPadding: 6
                    rightPadding: 12
                    textFormat: Text.PlainText
                    text: Niri.appName
                    color: Theme.fg
                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSize
                    font.bold: true
                }

                Workspaces {
                    anchors.verticalCenter: parent.verticalCenter
                    outputName: barWindow.modelData.name
                }
            }

            Media {
                anchors.centerIn: parent
            }

            Row {
                anchors.right: parent.right
                anchors.rightMargin: 6
                anchors.verticalCenter: parent.verticalCenter
                spacing: Theme.spacing

                SysTray {
                    anchors.verticalCenter: parent.verticalCenter
                }

                Volume {}

                Battery {}

                Clock {
                    currentDate: clock.date
                }
            }
        }
    }
}
