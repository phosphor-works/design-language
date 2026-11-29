// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design

// The launcher: one field, and the items that match it. The panel has no title, no categories, no
// filter and no hint line. The list becomes shorter while the user types, and the panel follows it.
//
// With no text in the field, the list has the apps that the user pinned and then the windows of
// the workspace. A window and an action have their kind at the right of the row, so one list holds
// the three kinds. `pinned` and `windows` are the two parts of the start list.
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
    property var pinned: ["Afterglow", "Firefox", "Files"]
    property var windows: [
        {
            "icon": "edit",
            "name": "Shell.qml",
            "kind": "Window"
        },
        {
            "icon": "globe",
            "name": "Phosphor design language",
            "kind": "Window"
        }
    ]
    property var actions: [
        {
            "icon": "lock",
            "name": "Lock the screen",
            "kind": "Action"
        },
        {
            "icon": "tune",
            "name": "Float the window",
            "kind": "Action"
        }
    ]
    readonly property var matches: {
        const wanted = query.trim().toLowerCase();
        if (wanted === "")
            return apps.filter(app => pinned.includes(app.name)).concat(windows).slice(0, 6);
        return apps.concat(windows, actions).filter(item => item.name.toLowerCase().includes(wanted)).slice(0, 6);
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
        model: root.matches.map(item => ({
                    "text": item.name,
                    "icon": item.icon,
                    "detail": item.kind ?? ""
                }))
        onActivated: index => root.launched(root.matches[index].name)
    }
}
