// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// A browser of items that the user picks, adds and imports. The content is Snapping, Layouts. The
// templates and the library of shaders, sets and presets are the same kind of page.
Item {
    id: root

    property string variant
    property string page

    // The same page shows the layouts, the algorithms and the templates.
    readonly property string noun: page === "tiling-algorithms" ? "algorithm" : page === "scrolling-templates" ? "template" : "layout"

    readonly property var layouts: [
        {
            "name": "Wide left",
            "mine": false,
            "windows": [[0, 0, 0.62, 1], [0.62, 0, 0.38, 0.5], [0.62, 0.5, 0.38, 0.5]]
        },
        {
            "name": "Columns",
            "mine": false,
            "windows": [[0, 0, 0.34, 1], [0.34, 0, 0.33, 1], [0.67, 0, 0.33, 1]]
        },
        {
            "name": "Focus",
            "mine": false,
            "windows": [[0, 0, 0.2, 1], [0.2, 0, 0.6, 1], [0.8, 0, 0.2, 1]]
        },
        {
            "name": "Grid",
            "mine": false,
            "windows": [[0, 0, 0.5, 0.5], [0.5, 0, 0.5, 0.5], [0, 0.5, 0.5, 0.5], [0.5, 0.5, 0.5, 0.5]]
        },
        {
            "name": "Streaming",
            "mine": true,
            "windows": [[0, 0, 0.75, 0.75], [0.75, 0, 0.25, 1], [0, 0.75, 0.75, 0.25]]
        },
        {
            "name": "Code and docs",
            "mine": true,
            "windows": [[0, 0, 0.55, 1], [0.55, 0, 0.45, 0.65], [0.55, 0.65, 0.45, 0.35]]
        }
    ]
    readonly property var shown: variant === "empty" ? [] : layouts

    Row {
        id: tools

        width: parent.width
        spacing: Metrics.gap

        SearchField {
            width: 240
            placeholderText: "Search " + root.noun + "s"
            text: root.variant === "empty" ? "ultrawide" : ""
        }

        Segmented {
            anchors.verticalCenter: parent.verticalCenter
            label: "Show"
            options: [
                {
                    "value": "all",
                    "text": "All"
                },
                {
                    "value": "included",
                    "text": "Included"
                },
                {
                    "value": "mine",
                    "text": "Mine"
                }
            ]
            value: "all"
        }

        Item {
            width: parent.width - 240 - 2 * Metrics.gap - 196 - actions.width - Metrics.gap
            height: 1
        }

        Row {
            id: actions

            anchors.verticalCenter: parent.verticalCenter
            spacing: Metrics.gap

            Button {
                text: "Import"
                flat: true
            }

            Button {
                text: "New " + root.noun
                highlighted: true
            }
        }
    }

    Grid {
        id: grid

        anchors.top: tools.bottom
        anchors.topMargin: Metrics.space20
        width: parent.width
        columns: 3
        spacing: Metrics.gapLoose
        visible: root.shown.length > 0

        Repeater {
            model: root.shown

            Rectangle {
                id: card

                required property int index
                required property var modelData
                readonly property bool selected: index === 0

                width: (grid.width - 2 * grid.spacing) / 3
                height: preview.height + 2 * Metrics.space12 + Metrics.lineRow + Metrics.space8
                radius: Metrics.radiusCard
                color: Theme.card
                border.width: selected ? 1.5 : 0
                border.color: Theme.accent

                Accessible.role: Accessible.Button
                Accessible.name: modelData.name

                LayoutPreview {
                    id: preview

                    x: Metrics.space12
                    y: Metrics.space12
                    width: parent.width - 2 * Metrics.space12
                    height: width * 9 / 16
                    windowColor: Theme.field
                    windows: card.modelData.windows.map((w, i) => ({
                                "x": w[0],
                                "y": w[1],
                                "w": w[2],
                                "h": w[3],
                                "focused": card.selected && i === 0
                            }))
                }

                Text {
                    x: Metrics.space12
                    anchors.top: preview.bottom
                    anchors.topMargin: Metrics.space8
                    width: parent.width - 2 * Metrics.space12 - (mark.visible ? mark.width + Metrics.space8 : 0)
                    text: card.modelData.name
                    elide: Text.ElideRight
                    color: Theme.text
                    font.family: Metrics.fontUi
                    font.pixelSize: Metrics.textRow
                    font.weight: card.selected ? Metrics.weightStrong : Metrics.weightBody
                }

                Icon {
                    id: mark

                    anchors.right: parent.right
                    anchors.rightMargin: Metrics.space12
                    anchors.top: preview.bottom
                    anchors.topMargin: Metrics.space8
                    visible: card.selected
                    name: "check"
                    size: Metrics.iconSmall
                    color: Theme.accent
                }
            }
        }
    }

    EmptyState {
        anchors.top: tools.bottom
        width: parent.width
        height: 280
        visible: root.variant === "empty"
        iconName: "search"
        text: "No " + root.noun + " has the name \"ultrawide\""
    }

    DropZone {
        anchors.top: grid.bottom
        anchors.topMargin: Metrics.space20
        width: parent.width
        visible: root.variant === "import"
        text: (root.noun === "algorithm" ? "Drop an " : "Drop a ") + root.noun + " file"

        Button {
            text: "Browse"
        }
    }
}
