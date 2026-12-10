import QtQuick
import Quickshell
import Quickshell.Services.Mpris
import Quickshell.Widgets

BarButton {
    id: root

    readonly property var player: Mpris.players.values.find(p => p.isPlaying) ?? Mpris.players.values[0] ?? null

    visible: player !== null && player.trackTitle !== ""

    onClicked: if (player && player.canTogglePlaying)
        player.togglePlaying()

    IconImage {
        anchors.verticalCenter: parent.verticalCenter
        implicitSize: Theme.iconSize
        source: Quickshell.iconPath(root.player && root.player.isPlaying ? "media-playback-pause" : "media-playback-start")
    }

    Text {
        width: Math.min(implicitWidth, 400)
        elide: Text.ElideRight
        textFormat: Text.PlainText
        text: root.player ? root.player.trackTitle : ""
        color: root.player && root.player.isPlaying ? Theme.success : Theme.fg
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize
    }
}
