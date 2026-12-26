import QtQuick
import qs.modules.theme

Text {
    id: root

    property string role: "body"
    property bool mono: false

    color: Colors.overBackground
    font.family: mono ? Typography.monoFamily : Typography.family
    font.pixelSize: Typography.size(role)
    renderType: Text.NativeRendering
    verticalAlignment: Text.AlignVCenter
}
