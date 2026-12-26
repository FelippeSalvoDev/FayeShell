import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.modules.theme
import qs.modules.components
import qs.modules.services
import qs.modules.globals

PanelWindow {
    id: root

    required property ShellScreen modelData
    screen: modelData

    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }
    color: "transparent"
    exclusiveZone: 0
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

    onVisibleChanged: {
        if (visible) {
            LauncherService.query = "";
            searchInput.forceActiveFocus();
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: GlobalStates.launcherVisible = false
    }

    StyledRect {
        id: panel
        anchors.centerIn: parent
        width: 520
        height: 480
        variant: "pane"
        bordered: true

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: Appearance.spacing
            spacing: Appearance.spacing

            TextField {
                id: searchInput
                Layout.fillWidth: true
                placeholderText: qsTr("Buscar aplicativos…")
                color: Colors.overBackground
                font.family: Typography.family
                font.pixelSize: Typography.size("body")
                background: StyledRect {
                    variant: "bright"
                }
                onTextChanged: LauncherService.query = text
                Keys.onEscapePressed: GlobalStates.launcherVisible = false
                Keys.onReturnPressed: {
                    const first = LauncherService.results[0];
                    if (first) {
                        LauncherService.launch(first);
                        GlobalStates.launcherVisible = false;
                    }
                }
            }

            ListView {
                id: list
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                model: LauncherService.results
                spacing: Appearance.spacingSmall

                delegate: StyledRect {
                    id: delegateRoot
                    required property var modelData
                    required property int index

                    width: list.width
                    height: 44
                    variant: index === list.currentIndex ? "bright" : "pane"

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: Appearance.spacingSmall
                        spacing: Appearance.spacing

                        Image {
                            source: Quickshell.iconPath(delegateRoot.modelData.icon, true)
                            sourceSize: Qt.size(28, 28)
                            Layout.preferredWidth: 28
                            Layout.preferredHeight: 28
                            fillMode: Image.PreserveAspectFit
                        }

                        StyledText {
                            Layout.fillWidth: true
                            text: delegateRoot.modelData.name
                            elide: Text.ElideRight
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            LauncherService.launch(delegateRoot.modelData);
                            GlobalStates.launcherVisible = false;
                        }
                    }
                }
            }
        }
    }
}
