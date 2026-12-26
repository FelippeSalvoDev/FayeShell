import QtQuick
import Quickshell
import qs.config
import qs.modules.components

StyledText {
    id: root

    role: "body"
    text: Qt.formatDateTime(_clock.date, Config.bar.use12hFormat ? "hh:mm AP" : "HH:mm")

    SystemClock {
        id: _clock
        precision: SystemClock.Minutes
    }
}
