pragma Singleton

import QtQuick
import Quickshell

Singleton {
    id: root

    property string focusedScreenName: ""
    property bool launcherVisible: false
}
