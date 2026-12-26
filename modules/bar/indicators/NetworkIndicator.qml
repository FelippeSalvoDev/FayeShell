import QtQuick
import qs.modules.theme
import qs.modules.components
import qs.modules.services

StyledText {
    id: root

    mono: true
    text: {
        if (NetworkService.type === "ethernet")
            return "\uf0e8";
        if (NetworkService.type === "wifi")
            return "\uf1eb";
        return "\uf127";
    }
    color: NetworkService.connected ? Colors.overBackground : Colors.error
}
