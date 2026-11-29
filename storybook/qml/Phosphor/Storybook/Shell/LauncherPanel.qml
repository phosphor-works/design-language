// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design

// The launcher: one field, and the apps that match it. The panel has no title, no categories and no
// hint line. The list becomes shorter while the user types, and the panel follows it.
//
// It is the Palette of the design library, the same surface as the list of commands of an app.
Item {
    id: root

    property alias query: palette.query
    property alias index: palette.current
    property var apps: [
        {
            "icon": "terminal",
            "name": "Afterglow"
        },
        {
            "icon": "globe",
            "name": "Firefox"
        },
        {
            "icon": "folder",
            "name": "Files"
        },
        {
            "icon": "edit",
            "name": "Kate"
        },
        {
            "icon": "tune",
            "name": "Facet"
        },
        {
            "icon": "zones",
            "name": "Layout editor"
        },
        {
            "icon": "music",
            "name": "Music"
        },
        {
            "icon": "chat",
            "name": "Messages"
        }
    ]
    readonly property var matches: {
        const wanted = query.trim().toLowerCase();
        return apps.filter(app => app.name.toLowerCase().includes(wanted)).slice(0, 6);
    }

    signal launched(string name)

    function takeFocus() {
        palette.takeFocus();
    }

    width: 430
    height: implicitHeight
    implicitHeight: palette.implicitHeight + Metrics.space8 + Metrics.pad

    Palette {
        id: palette

        x: Metrics.pad
        y: Metrics.space8
        width: root.width - 2 * Metrics.pad
        height: implicitHeight
        rows: 6
        model: root.matches.map(app => ({
                    "text": app.name,
                    "icon": app.icon
                }))
        onActivated: index => root.launched(root.matches[index].name)
    }
}
