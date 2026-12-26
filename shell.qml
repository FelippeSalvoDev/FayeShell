//@ pragma UseQApplication
//@ pragma ShellId fayeshell

import QtQuick
import Quickshell
import qs.modules.bar
import qs.modules.notifications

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
}
