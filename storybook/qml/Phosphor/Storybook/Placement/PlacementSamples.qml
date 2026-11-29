// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

pragma Singleton

import QtQuick

// The layouts and the windows that the placement stories show. A zone is [x, y, width, height],
// each from 0 to 1.
QtObject {
    readonly property var layouts: [
        {
            "id": "columns",
            "name": "Columns",
            "zones": [[0, 0, 1 / 3, 1], [1 / 3, 0, 1 / 3, 1], [2 / 3, 0, 1 / 3, 1]]
        },
        {
            "id": "main",
            "name": "Main and stack",
            "zones": [[0, 0, 0.6, 1], [0.6, 0, 0.4, 0.5], [0.6, 0.5, 0.4, 0.5]]
        },
        {
            "id": "grid",
            "name": "Grid",
            "zones": [[0, 0, 0.5, 0.5], [0.5, 0, 0.5, 0.5], [0, 0.5, 0.5, 0.5], [0.5, 0.5, 0.5, 0.5]]
        },
        {
            "id": "focus",
            "name": "Focus",
            "zones": [[0, 0, 0.2, 1], [0.2, 0, 0.6, 1], [0.8, 0, 0.2, 1]]
        },
        {
            "id": "wide",
            "name": "Wide",
            "chip": "21:9",
            "zones": [[0, 0, 0.25, 1], [0.25, 0, 0.5, 1], [0.75, 0, 0.25, 0.5], [0.75, 0.5, 0.25, 0.5]]
        },
        {
            "id": "halves",
            "name": "Halves",
            "zones": [[0, 0, 0.5, 1], [0.5, 0, 0.5, 1]]
        }
    ]
    // The columns of a scrolling strip. The strip is wider than the screen.
    readonly property var strip: [[0, 0, 0.3, 1], [0.3, 0, 0.45, 0.5], [0.3, 0.5, 0.45, 0.5], [0.75, 0, 0.25, 1]]
    readonly property var windows: [
        {
            "icon": "edit",
            "title": "Shell.qml"
        },
        {
            "icon": "globe",
            "title": "Firefox"
        },
        {
            "icon": "terminal",
            "title": "Afterglow"
        },
        {
            "icon": "folder",
            "title": "Documents"
        },
        {
            "icon": "music",
            "title": "Player"
        },
        {
            "icon": "chat",
            "title": "Messages"
        }
    ]

    function layout(id: string): var {
        return layouts.find(entry => entry.id === id) ?? layouts[0];
    }

    // The zones as the windows of LayoutPreview. `selected` is the list of the zones that have the
    // accent color, by number from 1. `numbers` adds the number of each zone.
    function preview(zones: var, selected: var, numbers: bool): var {
        return zones.map((zone, index) => ({
                    "x": zone[0],
                    "y": zone[1],
                    "w": zone[2],
                    "h": zone[3],
                    "label": numbers ? String(index + 1) : "",
                    "selected": (selected ?? []).includes(index + 1)
                }));
    }
}
