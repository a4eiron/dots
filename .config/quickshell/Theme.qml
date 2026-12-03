pragma Singleton
import QtQuick

QtObject {
    // Colors
    readonly property color barBg: "transparent"
    readonly property color widgetBg: "transparent"
    readonly property color fg: "white"
    readonly property color activeBg: "white"
    readonly property color activeFg: "black"
    readonly property color border: "white"

    // Typography
    readonly property string fontFamily: "Iosevka Nerd Font"
    readonly property int fontSize: 14

    // Layout & Borders
    readonly property int barHeight: 28
    readonly property int widgetHeight: barHeight - 2
    readonly property int barMargin: 6
    readonly property int spacing: 4
    readonly property int borderWidth: 1
    readonly property int radius: 0
}
