import QtQuick
import qs.modules.theme

Rectangle {
    id: root

    property string variant: "surface"
    property bool bordered: false

    radius: Appearance.radius
    color: _resolveColor(variant)
    border.width: bordered ? 1 : 0
    border.color: Colors.surfaceBright

    function _resolveColor(v) {
        switch (v) {
        case "bright":
            return Colors.surfaceBright;
        case "primary":
            return Colors.primary;
        case "secondary":
            return Colors.secondary;
        case "error":
            return Colors.error;
        default:
            return Colors.surface;
        }
    }
}
