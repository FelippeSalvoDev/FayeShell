pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    // "wifi" | "ethernet" | "none"
    property string type: "none"
    property string connection: ""
    readonly property bool connected: type !== "none"

    Process {
        id: query
        command: ["nmcli", "-t", "-f", "TYPE,STATE,CONNECTION", "device"]
        stdout: StdioCollector {
            onStreamFinished: root._parse(text)
        }
    }

    // nmcli monitor emite uma linha a cada mudança de estado; usamos isso
    // como gatilho para reconsultar, evitando polling constante.
    Process {
        running: true
        command: ["nmcli", "monitor"]
        stdout: SplitParser {
            onRead: query.running = true
        }
    }

    Component.onCompleted: query.running = true

    function _parse(text) {
        const lines = text.split("\n");
        var t = "none";
        var conn = "";
        for (var i = 0; i < lines.length; i++) {
            const parts = lines[i].split(":");
            if (parts.length < 3)
                continue;
            if (parts[1] === "connected" && (parts[0] === "wifi" || parts[0] === "ethernet")) {
                // Ethernet tem prioridade sobre Wi-Fi quando ambos conectados.
                if (t === "none" || parts[0] === "ethernet") {
                    t = parts[0];
                    conn = parts[2];
                }
            }
        }
        root.type = t;
        root.connection = conn;
    }
}
