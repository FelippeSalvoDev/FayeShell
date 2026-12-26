pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.UPower

Singleton {
    id: root

    readonly property var device: UPower.displayDevice
    readonly property bool available: device && device.ready && device.isLaptopBattery
    readonly property int percentage: available ? Math.round(device.percentage) : 0
    readonly property bool charging: available && (device.state === UPowerDeviceState.Charging || device.state === UPowerDeviceState.FullyCharged)
}
