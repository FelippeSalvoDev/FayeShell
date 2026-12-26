import QtQuick
import QtQuick.Layouts
import qs.modules.theme
import qs.modules.bar.indicators

Item {
    id: root

    required property string monitorName
    required property bool vertical

    GridLayout {
        anchors.fill: parent
        anchors.margins: Appearance.spacingSmall
        rows: root.vertical ? 3 : 1
        columns: root.vertical ? 1 : 3
        rowSpacing: 0
        columnSpacing: 0

        Item {
            Layout.fillWidth: !root.vertical
            Layout.fillHeight: root.vertical
            implicitWidth: startRegion.implicitWidth
            implicitHeight: startRegion.implicitHeight

            RowLayout {
                id: startRegion
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter

                Workspaces {
                    monitorName: root.monitorName
                }
            }
        }

        Item {
            Layout.fillWidth: !root.vertical
            Layout.fillHeight: root.vertical

            Clock {
                anchors.centerIn: parent
            }
        }

        Item {
            Layout.fillWidth: !root.vertical
            Layout.fillHeight: root.vertical
            implicitWidth: endRegion.implicitWidth
            implicitHeight: endRegion.implicitHeight

            RowLayout {
                id: endRegion
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                spacing: Appearance.spacing

                SystemTray {}
                NetworkIndicator {}
                VolumeIndicator {}
                BatteryIndicator {}
            }
        }
    }
}
