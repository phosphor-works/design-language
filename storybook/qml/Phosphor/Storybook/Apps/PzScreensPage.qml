// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// A map of the screens, and the settings of the screen that the user selected. The content is
// Screens. Each screen shows its layout, so the map shows the state of the whole desk.
Column {
    id: root

    property string variant
    property string tab
    property string selected: "DP-1"

    // x, y, w and h are parts of the map, from 0 to 1.
    readonly property var screens: [
        {
            "name": "HDMI-A-1",
            "mode": "Scrolling",
            "x": 0,
            "y": 0.16,
            "w": 0.22,
            "h": 0.68,
            "windows": [[0, 0, 1, 0.5], [0, 0.5, 1, 0.5]]
        },
        {
            "name": "DP-1",
            "mode": "Snapping",
            "x": 0.24,
            "y": 0,
            "w": 0.46,
            "h": 0.84,
            "windows": [[0, 0, 0.62, 1], [0.62, 0, 0.38, 0.5], [0.62, 0.5, 0.38, 0.5]]
        },
        {
            "name": "DP-2",
            "mode": "Tiling",
            "x": 0.72,
            "y": 0.1,
            "w": 0.28,
            "h": 0.52,
            "windows": [[0, 0, 0.5, 1], [0.5, 0, 0.5, 0.5], [0.5, 0.5, 0.5, 0.5]]
        }
    ]

    spacing: Metrics.gapSection

    Rectangle {
        width: parent.width
        height: 250
        radius: Metrics.radiusCard
        color: Theme.card

        ScreenMap {
            anchors.fill: parent
            anchors.margins: Metrics.space20
            label: "Screens"
            current: root.selected
            onPicked: name => root.selected = name
            // The data of this page has parts of the map. The map takes the real geometry.
            screens: root.screens.map(screen => ({
                        "name": screen.name,
                        "caption": screen.mode,
                        "x": screen.x * 3200,
                        "y": screen.y * 1000,
                        "width": screen.w * 3200,
                        "height": screen.h * 1000,
                        "windows": screen.windows.map(w => ({
                                    "x": w[0],
                                    "y": w[1],
                                    "w": w[2],
                                    "h": w[3]
                                }))
                    }))
        }
    }

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        text: root.selected

        SettingGroup {
            width: parent.width

            SettingRow {
                text: "Placement"

                Segmented {
                    label: "Placement"
                    options: [
                        {
                            "value": "snapping",
                            "text": "Snapping"
                        },
                        {
                            "value": "tiling",
                            "text": "Tiling"
                        },
                        {
                            "value": "scrolling",
                            "text": "Scrolling"
                        }
                    ]
                    value: "snapping"
                }
            }

            SettingRow {
                text: "Layout"

                ComboBox {
                    model: ["Wide left", "Columns", "Focus", "Grid"]
                    Accessible.name: "Layout"
                }
            }

            SettingRow {
                text: "Its own gaps"

                Switch {
                    Accessible.name: "Its own gaps"
                }
            }
        }
    }
}
