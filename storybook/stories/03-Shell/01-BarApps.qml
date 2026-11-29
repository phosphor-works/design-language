// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Shell

// The apps in the bar: the apps that the user pinned and the apps that run, in one row of icons.
// The row is a widget of the bar. The shell has no dock, because a dock is a second surface. A
// user who wants a dock puts the bar at the bottom edge and the apps in its center.
Story {
    id: story

    readonly property var apps: [
        {
            "icon": "terminal",
            "name": "Afterglow",
            "running": true,
            "focused": true,
            "windows": 2,
            "titles": ["shell-design", "build"]
        },
        {
            "icon": "globe",
            "name": "Firefox",
            "running": true,
            "windows": 3,
            "titles": ["Phosphor design language", "Qt Quick", "Mail"]
        },
        {
            "icon": "folder",
            "name": "Files",
            "running": false
        },
        {
            "icon": "chat",
            "name": "Messages",
            "running": true,
            "attention": true
        },
        {
            "icon": "music",
            "name": "Music",
            "running": false
        },
        {
            "icon": "edit",
            "name": "Kate",
            "running": true,
            "pinned": false,
            "titles": ["Shell.qml"]
        }
    ]

    Variant {
        name: "A dim icon is pinned. A dot runs. The pill has the focus. The badge needs the user."

        BarStrip {
            apps: story.apps
        }
    }

    Variant {
        name: "An app with more than one window opens its windows and its actions from its icon"

        BarStrip {
            apps: story.apps
            appOpen: "Firefox"
        }
    }

    Variant {
        name: "An app that is not pinned has Pin in the place of Unpin"

        BarStrip {
            apps: story.apps
            appOpen: "Kate"
        }
    }

    Variant {
        name: "As a dock: the bar at the bottom edge, with the apps in its center"

        BarStrip {
            edge: "bottom"
            appsCenter: true
            apps: story.apps
            appOpen: "Afterglow"
        }
    }

    Variant {
        name: "The same bar at the top edge, with the apps in its center"

        BarStrip {
            appsCenter: true
            apps: story.apps
        }
    }
}
