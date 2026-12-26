import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.config
import qs.modules.theme
import qs.modules.services

PanelWindow {
    id: root

    required property ShellScreen modelData
    screen: modelData

    readonly property string position: Config.notifications.position
    readonly property bool atTop: position.indexOf("top") === 0
    readonly property bool atRight: position.indexOf("right") !== -1

    anchors {
        top: atTop
        bottom: !atTop
        left: !atRight
        right: atRight
    }
    margins {
        top: Appearance.spacing
        bottom: Appearance.spacing
        left: Appearance.spacing
        right: Appearance.spacing
    }

    implicitWidth: 360
    implicitHeight: Math.max(1, column.implicitHeight)
    color: "transparent"
    exclusiveZone: 0
    visible: NotificationService.list.values.length > 0

    ColumnLayout {
        id: column
        anchors.fill: parent
        spacing: Appearance.spacing

        Repeater {
            model: NotificationService.list

            NotificationItem {
                required property var modelData
                notification: modelData
                Layout.fillWidth: true
            }
        }
    }
}
