pragma Singleton

import QtQuick
import Quickshell
import qs.config

Singleton {
    id: root

    readonly property string family: Config.theme.font
    readonly property string monoFamily: Config.theme.monoFont
    readonly property int baseSize: Config.theme.fontSize

    // role: "small" | "body" | "title"
    function size(role) {
        switch (role) {
        case "small":
            return Math.max(1, root.baseSize - 2);
        case "title":
            return root.baseSize + 3;
        default:
            return root.baseSize;
        }
    }
}
