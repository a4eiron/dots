pragma Singleton
import QtQuick

QtObject {
    // Tokyo Night: blue, white, green, red
    readonly property color barBg: "#e616161e"      // #AARRGGBB, slightly translucent
    readonly property color popupBg: "#1a1b26"
    readonly property color hoverBg: "#292e42"
    readonly property color border: "#414868"
    readonly property color fg: "#ffffff"
    readonly property color fgMuted: "#787c99"
    readonly property color accent: "#7aa2f7"
    readonly property color accentFg: "#16161e"
    readonly property color success: "#9ece6a"
    readonly property color critical: "#f7768e"

    readonly property string fontFamily: "JetBrainsMono Nerd Font"
    readonly property int fontSize: 14
    readonly property int iconSize: 16

    readonly property int barHeight: 30
    readonly property int itemHeight: 22
    readonly property int itemPadding: 16
    readonly property int spacing: 4
    readonly property int radius: 0
    readonly property int popupRadius: 0
    readonly property int popupPadding: 8
    readonly property int menuItemHeight: 30
}
