import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.SystemTray
import qs.modules.theme

RowLayout {
    id: root

    spacing: Appearance.spacingSmall
    visible: SystemTray.items.values.length > 0

    Repeater {
        model: SystemTray.items

        Item {
            id: entry
            required property SystemTrayItem modelData

            implicitWidth: 18
            implicitHeight: 18

            Image {
                anchors.fill: parent
                source: entry.modelData.icon
                sourceSize: Qt.size(18, 18)
                fillMode: Image.PreserveAspectFit
            }

            QsMenuAnchor {
                id: menu
                menu: entry.modelData.menu
                anchor.window: root.QsWindow.window
                anchor.rect: Qt.rect(entry.x, entry.y + entry.height, entry.width, 1)
            }

            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                onClicked: mouse => {
                    if (mouse.button === Qt.LeftButton)
                        entry.modelData.activate();
                    else if (entry.modelData.hasMenu)
                        menu.open();
                }
            }
        }
    }
}
