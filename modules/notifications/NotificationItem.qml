import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Notifications
import qs.config
import qs.modules.theme
import qs.modules.components

StyledRect {
    id: root

    required property Notification notification

    readonly property bool critical: notification.urgency === NotificationUrgency.Critical

    implicitWidth: 360
    implicitHeight: layout.implicitHeight + Appearance.spacing * 2
    variant: "pane"
    bordered: critical

    RowLayout {
        id: layout
        anchors.fill: parent
        anchors.margins: Appearance.spacing
        spacing: Appearance.spacing

        Image {
            visible: source != ""
            source: root.notification.image || root.notification.appIcon
            sourceSize: Qt.size(40, 40)
            Layout.alignment: Qt.AlignTop
            fillMode: Image.PreserveAspectFit
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: Appearance.spacingSmall

            StyledText {
                Layout.fillWidth: true
                role: "body"
                text: root.notification.summary
                elide: Text.ElideRight
                font.bold: true
            }

            StyledText {
                Layout.fillWidth: true
                visible: text != ""
                role: "small"
                text: root.notification.body
                color: Colors.overBackground
                wrapMode: Text.WordWrap
                maximumLineCount: 3
                elide: Text.ElideRight
                textFormat: Text.PlainText
            }
        }
    }

    // Expira sozinha, exceto se crítica.
    Timer {
        running: !root.critical
        interval: Config.notifications.timeout
        onTriggered: root.notification.expire()
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.notification.dismiss()
    }
}
