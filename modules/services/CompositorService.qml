pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland

// Normaliza o estado do compositor (hoje Hyprland) para a UI; sem Hyprland
// degrada para estado vazio.
Singleton {
    id: root

    readonly property var workspaces: Hyprland.workspaces.values
    readonly property HyprlandWorkspace focusedWorkspace: Hyprland.focusedWorkspace

    readonly property Toplevel focusedWindow: ToplevelManager.activeToplevel
    readonly property string focusedTitle: focusedWindow ? focusedWindow.title : ""
    readonly property string focusedAppId: focusedWindow ? focusedWindow.appId : ""

    function switchWorkspace(id) {
        Hyprland.dispatch("workspace " + id);
    }
}
