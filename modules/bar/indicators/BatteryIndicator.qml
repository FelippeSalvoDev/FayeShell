import QtQuick
import QtQuick.Layouts
import qs.modules.theme
import qs.modules.components
import qs.modules.services

RowLayout {
    id: root

    visible: BatteryService.available
    spacing: Appearance.spacingSmall

    StyledText {
        mono: true
        text: BatteryService.charging ? "\uf0e7" : "\uf240"
        color: !BatteryService.charging && BatteryService.percentage <= 15 ? Colors.error : Colors.overBackground
    }

    StyledText {
        role: "small"
        text: BatteryService.percentage + "%"
    }
}
