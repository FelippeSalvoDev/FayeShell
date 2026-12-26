pragma Singleton

import QtQuick
import Quickshell
import qs.config

Singleton {
    id: root

    readonly property bool light: Config.theme.lightMode
    readonly property var _p: light ? _lightSet : _darkSet

    readonly property color background: _p.background
    readonly property color surface: _p.surface
    readonly property color surfaceBright: _p.surfaceBright
    readonly property color overBackground: _p.overBackground
    readonly property color primary: _p.primary
    readonly property color overPrimary: _p.overPrimary
    readonly property color secondary: _p.secondary
    readonly property color overSecondary: _p.overSecondary
    readonly property color error: _p.error
    readonly property color overError: _p.overError
    readonly property color shadow: _p.shadow

    readonly property var _darkSet: ({
        "background": "#121318",
        "surface": "#1c1d23",
        "surfaceBright": "#2a2b33",
        "overBackground": "#e3e2e9",
        "primary": "#adc6ff",
        "overPrimary": "#002e69",
        "secondary": "#bfc6dc",
        "overSecondary": "#283141",
        "error": "#ffb4ab",
        "overError": "#690005",
        "shadow": "#000000"
    })

    readonly property var _lightSet: ({
        "background": "#faf8ff",
        "surface": "#eceef4",
        "surfaceBright": "#ffffff",
        "overBackground": "#1a1c22",
        "primary": "#345ca8",
        "overPrimary": "#ffffff",
        "secondary": "#565e71",
        "overSecondary": "#ffffff",
        "error": "#ba1a1a",
        "overError": "#ffffff",
        "shadow": "#000000"
    })
}
