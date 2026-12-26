//@ pragma UseQApplication
//@ pragma ShellId fayeshell

import QtQuick
import Quickshell
import Quickshell.Hyprland
import qs.modules.bar
import qs.modules.notifications
import qs.modules.launcher
import qs.modules.globals

ShellRoot {
    id: root

    Variants {
        model: Quickshell.screens

        Item {
            id: screenContainer
            required property ShellScreen modelData

            Bar {
                modelData: screenContainer.modelData
            }
        }
    }

    // Popups numa tela só (primaria) para nao duplicar em multi-monitor.
    NotificationPopups {
        modelData: Quickshell.screens[0] ?? null
    }

    Loader {
        active: GlobalStates.launcherVisible
        sourceComponent: LauncherView {
            modelData: Quickshell.screens[0] ?? null
        }
    }

    // Vincular no Hyprland: bind = SUPER, Space, global, fayeshell:launcher
    GlobalShortcut {
        appid: "fayeshell"
        name: "launcher"
        onPressed: GlobalStates.launcherVisible = !GlobalStates.launcherVisible
    }
}
