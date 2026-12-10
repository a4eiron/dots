import QtQuick
import Quickshell
import Quickshell.Services.Pipewire
import Quickshell.Widgets

BarButton {
    id: root

    readonly property var sink: Pipewire.defaultAudioSink
    readonly property bool ready: sink !== null && sink.audio !== null
    readonly property bool muted: ready && sink.audio.muted
    readonly property int volume: ready ? Math.round(sink.audio.volume * 100) : 0

    visible: ready

    onClicked: if (ready)
        sink.audio.muted = !sink.audio.muted
    onScrolled: delta => {
        if (ready && delta !== 0)
            sink.audio.volume = Math.max(0, Math.min(1, sink.audio.volume + (delta > 0 ? 0.05 : -0.05)));
    }

    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }

    IconImage {
        anchors.verticalCenter: parent.verticalCenter
        implicitSize: Theme.iconSize
        source: Quickshell.iconPath(root.muted ? "audio-volume-muted" : root.volume > 66 ? "audio-volume-high" : root.volume > 33 ? "audio-volume-medium" : "audio-volume-low")
    }

    Text {
        text: root.volume + "%"
        color: root.muted ? Theme.fgMuted : Theme.fg
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize
    }
}
