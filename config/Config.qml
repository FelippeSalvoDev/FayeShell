pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Io
import "defaults/general.js" as GeneralDefaults
import "defaults/theme.js" as ThemeDefaults
import "defaults/bar.js" as BarDefaults
import "defaults/notifications.js" as NotificationsDefaults

Singleton {
    id: root

    readonly property string configDir: (Quickshell.env("XDG_CONFIG_HOME") || (Quickshell.env("HOME") + "/.config")) + "/fayeshell"

    readonly property var general: _merge(GeneralDefaults.data, _userGeneral)
    readonly property var theme: _merge(ThemeDefaults.data, _userTheme)
    readonly property var bar: _merge(BarDefaults.data, _userBar)
    readonly property var notifications: _merge(NotificationsDefaults.data, _userNotifications)

    property var _userGeneral: ({})
    property var _userTheme: ({})
    property var _userBar: ({})
    property var _userNotifications: ({})

    function _merge(defaults, user) {
        var out = {};
        for (var k in defaults)
            out[k] = defaults[k];
        if (user) {
            for (var uk in user) {
                if (defaults.hasOwnProperty(uk))
                    out[uk] = user[uk];
            }
        }
        return out;
    }

    function _parse(domain, raw) {
        if (!raw || raw.trim().length === 0)
            return {};
        try {
            var obj = JSON.parse(raw);
            return (obj && typeof obj === "object") ? obj : {};
        } catch (e) {
            console.warn("[FayeShell] config '" + domain + "' malformado, usando defaults:", e);
            return {};
        }
    }

    Process {
        running: true
        command: ["mkdir", "-p", root.configDir]
    }

    FileView {
        id: generalFile
        path: root.configDir + "/general.json"
        watchChanges: true
        onFileChanged: reload()
        onLoaded: root._userGeneral = root._parse("general", text())
        onLoadFailed: error => root._seedOrEmpty(error, GeneralDefaults.data, generalFile, "_userGeneral")
    }

    FileView {
        id: themeFile
        path: root.configDir + "/theme.json"
        watchChanges: true
        onFileChanged: reload()
        onLoaded: root._userTheme = root._parse("theme", text())
        onLoadFailed: error => root._seedOrEmpty(error, ThemeDefaults.data, themeFile, "_userTheme")
    }

    FileView {
        id: barFile
        path: root.configDir + "/bar.json"
        watchChanges: true
        onFileChanged: reload()
        onLoaded: root._userBar = root._parse("bar", text())
        onLoadFailed: error => root._seedOrEmpty(error, BarDefaults.data, barFile, "_userBar")
    }

    FileView {
        id: notificationsFile
        path: root.configDir + "/notifications.json"
        watchChanges: true
        onFileChanged: reload()
        onLoaded: root._userNotifications = root._parse("notifications", text())
        onLoadFailed: error => root._seedOrEmpty(error, NotificationsDefaults.data, notificationsFile, "_userNotifications")
    }

    // Arquivo ausente: grava os defaults. Outra falha: usa {} (cai nos defaults).
    function _seedOrEmpty(error, defaults, view, userProp) {
        if (error && error.toString().indexOf("FileNotFound") !== -1)
            view.setText(JSON.stringify(defaults, null, 4) + "\n");
        root[userProp] = {};
    }
}
