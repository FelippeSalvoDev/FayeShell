pragma Singleton

import QtQuick
import Quickshell

Singleton {
    id: root

    property string query: ""

    readonly property var results: {
        const all = DesktopEntries.applications.values;
        const q = root.query.trim().toLowerCase();
        if (q.length === 0)
            return all;
        return all.filter(e => e.name.toLowerCase().indexOf(q) !== -1);
    }

    function launch(entry) {
        entry.execute();
        root.query = "";
    }
}
