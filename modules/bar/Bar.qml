import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.config
import qs.modules.components

PanelWindow {
    id: root

    required property ShellScreen modelData
    screen: modelData

    readonly property string position: Config.bar.position
    readonly property bool vertical: position === "left" || position === "right"
    readonly property int thickness: Config.bar.height

    // screenList vazia = todas as telas.
    readonly property bool onThisScreen: {
        const list = Config.bar.screenList;
        return !list || list.length === 0 || list.indexOf(modelData.name) !== -1;
    }
    visible: onThisScreen
    color: "transparent"

    anchors {
        top: position !== "bottom"
        bottom: position !== "top"
        left: position !== "right"
        right: position !== "left"
    }

    implicitHeight: vertical ? 0 : thickness
    implicitWidth: vertical ? thickness : 0
    exclusiveZone: onThisScreen ? thickness : 0

    StyledRect {
        anchors.fill: parent
        variant: "surface"
        radius: 0

        BarContent {
            anchors.fill: parent
            monitorName: root.modelData.name
            vertical: root.vertical
        }
    }
}
