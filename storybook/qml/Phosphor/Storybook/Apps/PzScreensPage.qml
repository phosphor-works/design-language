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

        Item {
            id: map

            anchors.fill: parent
            anchors.margins: Metrics.space20

            Repeater {
                model: root.screens

                Rectangle {
                    id: screen

                    required property var modelData
                    readonly property bool on: modelData.name === root.selected

                    x: modelData.x * map.width
                    y: modelData.y * map.height
                    width: modelData.w * map.width
                    height: modelData.h * map.height
                    radius: Metrics.radiusControl
                    color: Theme.desktop
                    border.width: on ? 1.5 : Metrics.lineWidth
                    border.color: on ? Theme.accent : Theme.line

                    Accessible.role: Accessible.Button
                    Accessible.name: modelData.name

                    TapHandler {
                        onTapped: root.selected = screen.modelData.name
                    }

                    LayoutPreview {
                        anchors.fill: parent
                        anchors.margins: Metrics.space8
                        anchors.bottomMargin: Metrics.space8 + Metrics.lineLabel + Metrics.space4
                        windowColor: Theme.field
                        windows: screen.modelData.windows.map(w => ({
                                    "x": w[0],
                                    "y": w[1],
                                    "w": w[2],
                                    "h": w[3]
                                }))
                    }

                    Text {
                        x: Metrics.space8
                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: Metrics.space6
                        text: screen.modelData.name
                        color: screen.on ? Theme.text : Theme.muted
                        font.family: Metrics.fontMono
                        font.pixelSize: Metrics.textCaption
                        font.weight: Metrics.weightBody
                    }

                    Text {
                        anchors.right: parent.right
                        anchors.rightMargin: Metrics.space8
                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: Metrics.space6
                        text: screen.modelData.mode
                        color: Theme.muted
                        font.family: Metrics.fontUi
                        font.pixelSize: Metrics.textCaption
                        font.weight: Metrics.weightBody
                    }
                }
            }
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
