import QtQuick
import QtQuick.Layouts
import qs.modules.theme
import qs.modules.components
import qs.modules.services

RowLayout {
    id: root

    required property string monitorName
    spacing: Appearance.spacingSmall

    Repeater {
        model: CompositorService.workspaces

        StyledRect {
            id: ws
            required property var modelData

            readonly property bool onThisMonitor: modelData.monitor && modelData.monitor.name === root.monitorName
            readonly property bool active: modelData.active

            visible: onThisMonitor
            implicitWidth: active ? 24 : 16
            implicitHeight: 16
            radius: height / 2
            variant: active ? "primary" : "bright"

            Behavior on implicitWidth {
                NumberAnimation { duration: Appearance.animDuration; easing.type: Easing.OutCubic }
            }

            StyledText {
                anchors.centerIn: parent
                role: "small"
                text: ws.modelData.id
                color: ws.active ? Colors.overPrimary : Colors.overBackground
                visible: ws.active
            }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: CompositorService.switchWorkspace(ws.modelData.id)
            }
        }
    }
}
