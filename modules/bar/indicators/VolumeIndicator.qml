import QtQuick
import qs.modules.theme
import qs.modules.components
import qs.modules.services

StyledText {
    id: root

    visible: AudioService.available
    mono: true
    text: {
        if (AudioService.muted || AudioService.volume <= 0)
            return "\uf026";
        if (AudioService.volume < 0.5)
            return "\uf027";
        return "\uf028";
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton
        onClicked: AudioService.toggleMute()
        onWheel: wheel => AudioService.setVolume(AudioService.volume + (wheel.angleDelta.y > 0 ? 0.05 : -0.05))
    }
}
