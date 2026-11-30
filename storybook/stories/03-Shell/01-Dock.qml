// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Shell

// The dock: the apps on a surface of their own. It has the same apps and the same states as the
// row of apps in the bar, with larger icons. The user selects the bar, the dock or the two.
Story {
    id: story

    readonly property var apps: [
        {
            "sample": "terminal",
            "icon": "terminal",
            "name": "Afterglow",
            "running": true,
            "focused": true,
            "windows": 2,
            "titles": ["shell-design", "build"]
        },
        {
            "sample": "browser",
            "icon": "globe",
            "name": "Firefox",
            "running": true,
            "windows": 3,
            "titles": ["Phosphor design language", "Qt Quick", "Mail"]
        },
        {
            "sample": "files",
            "icon": "folder",
            "name": "Files",
            "running": false
        },
        {
            "sample": "chat",
            "icon": "chat",
            "name": "Messages",
            "running": true,
            "attention": true
        },
        {
            "sample": "music",
            "icon": "music",
            "name": "Music",
            "running": false
        },
        {
            "sample": "editor",
            "icon": "edit",
            "name": "Kate",
            "running": true,
            "titles": ["Shell.qml"]
        }
    ]

    Component {
        id: sampleArt

        AppIconSample {
            kind: parent.app ? parent.app.sample ?? "browser" : "browser"
            size: parent.width
        }
    }

    Variant {
        name: "The dock at the bottom edge of the screen"

        Dock {
            width: 760
            model: story.apps
            art: sampleArt
        }
    }

    Variant {
        name: "The windows of an app open above its icon"

        Dock {
            width: 760
            height: 290
            model: story.apps
            art: sampleArt
            open: 1
            contentWidth: windows.width
            contentHeight: windows.height

            AppWindowsPanel {
                id: windows

                app: story.apps[1]
            }
        }
    }

    Variant {
        name: "More apps than the dock holds: one button for the others"

        Dock {
            width: 280
            model: story.apps
            art: sampleArt
        }
    }

    Variant {
        name: "The bar and the dock on one screen. The bar then has no row of apps."

        Rectangle {
            width: 900
            height: 480
            radius: Metrics.radiusControl
            color: Theme.desktop
            border.width: Metrics.lineWidth
            border.color: Theme.line

            BarStrip {
                width: parent.width
                app: "Afterglow"
            }

            Dock {
                anchors.bottom: parent.bottom
                width: parent.width
                model: story.apps
                art: sampleArt
            }
        }
    }

    Variant {
        name: "One app: at rest, running, with more windows, with the focus, with the badge"

        Row {
            spacing: Metrics.gap

            AppButton {
                size: 40
                art: sampleArt
                app: story.apps[2]
                text: "Files"
            }

            AppButton {
                size: 40
                art: sampleArt
                app: story.apps[5]
                text: "Kate"
                running: true
            }

            AppButton {
                size: 40
                art: sampleArt
                app: story.apps[1]
                text: "Firefox"
                running: true
                windows: 3
            }

            AppButton {
                size: 40
                art: sampleArt
                app: story.apps[0]
                text: "Afterglow"
                running: true
                windows: 2
                focused: true
            }

            AppButton {
                size: 40
                art: sampleArt
                app: story.apps[3]
                text: "Messages"
                running: true
                attention: true
            }
        }
    }

    Variant {
        name: "At the left edge: the apps are a column, and the windows open at the right"

        Dock {
            edge: "left"
            width: 600
            height: 440
            model: story.apps
            art: sampleArt
            open: 5
            contentWidth: sideWindows.width
            contentHeight: sideWindows.height

            AppWindowsPanel {
                id: sideWindows

                app: story.apps[5]
            }
        }
    }

    Variant {
        name: "At the right edge"

        Dock {
            edge: "right"
            height: 440
            model: story.apps
            art: sampleArt
        }
    }

    Variant {
        name: "A dock that hides: a window covers its place, and the dock is past the edge"

        Rectangle {
            width: 560
            height: 300
            radius: Metrics.radiusControl
            color: Theme.desktop
            border.width: Metrics.lineWidth
            border.color: Theme.line
            clip: true

            WindowFrame {
                x: Metrics.space8
                y: Metrics.space8
                width: parent.width - 2 * Metrics.space8
                height: parent.height - 2 * Metrics.space8
                icon: "globe"
                title: "Firefox"
                focused: true
            }

            Dock {
                anchors.bottom: parent.bottom
                width: parent.width
                model: story.apps
                art: sampleArt
                hidden: true
            }
        }
    }

    Variant {
        name: "The pointer is at the edge: the dock comes back, above the window"

        Rectangle {
            width: 560
            height: 300
            radius: Metrics.radiusControl
            color: Theme.desktop
            border.width: Metrics.lineWidth
            border.color: Theme.line
            clip: true

            WindowFrame {
                x: Metrics.space8
                y: Metrics.space8
                width: parent.width - 2 * Metrics.space8
                height: parent.height - 2 * Metrics.space8
                icon: "globe"
                title: "Firefox"
                focused: true
            }

            Dock {
                anchors.bottom: parent.bottom
                width: parent.width
                model: story.apps
                art: sampleArt
            }
        }
    }
}
