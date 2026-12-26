//@ pragma UseQApplication
//@ pragma ShellId fayeshell

import QtQuick
import Quickshell
import qs.modules.bar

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
}
