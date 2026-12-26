pragma Singleton

import QtQuick
import Quickshell
import qs.config

Singleton {
    id: root

    readonly property int spacing: Config.theme.spacing
    readonly property int spacingSmall: Math.round(Config.theme.spacing / 2)
    readonly property int spacingLarge: Config.theme.spacing * 2
    readonly property int radius: Config.theme.roundness
    readonly property int animDuration: Config.theme.animDuration
}
