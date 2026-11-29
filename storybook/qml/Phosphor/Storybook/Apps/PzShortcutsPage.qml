// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// A table of shortcuts, with a search and a filter. The content is Shortcuts: one page for the
// shortcuts of each app that has a module. The filter has one part for each subject.
Column {
    id: root

    property string variant
    property var modules: ["placement", "plasmazones"]

    readonly property var groups: [
        {
            "text": "Snapping",
            "rows": [["Move the window to the left zone", "Meta+Left"], ["Move the window to the right zone", "Meta+Right"], ["Open the layout picker", "Meta+Alt+Space"], ["Next layout", ""]]
        },
        {
            "text": "Tiling",
            "rows": [["Focus the next window", "Meta+J"], ["Make the main window wider", "Meta+L"], ["Toggle float", "Meta+Shift+F"]]
        }
    ]

    spacing: Metrics.space20

    Row {
        spacing: Metrics.gap

        SearchField {
            width: 240
            placeholderText: "Search shortcuts"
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
                },
                {
                    "value": "workspaces",
                    "text": "Workspaces"
                }
            ].concat(root.modules.includes("lambent") ? [
                {
                    "value": "shell",
                    "text": "Shell"
                }
            ] : []).concat(root.modules.includes("afterglow") ? [
                {
                    "value": "terminal",
                    "text": "Terminal"
                }
            ] : [])
            value: "all"
        }
    }

    InlineMessage {
        width: Math.min(parent.width, Metrics.pageWidth)
        visible: root.variant === "conflict"
        kind: "error"
        text: "Meta+Left is the shortcut of two actions: Move the window to the left zone, and Focus the window at the left."

        Button {
            text: "Show"
        }
    }

    Repeater {
        model: root.groups

        SettingSection {
            id: group

            required property int index
            required property var modelData

            width: Math.min(root.width, Metrics.pageWidth)
            text: modelData.text

            SettingGroup {
                width: parent.width

                Repeater {
                    model: group.modelData.rows

                    SettingRow {
                        id: row

                        required property int index
                        required property var modelData

                        text: modelData[0]
                        modified: root.variant === "capture" && group.index === 0 && index === 1

                        ShortcutField {
                            label: row.modelData[0]
                            sequence: row.modelData[1]
                            capturing: root.variant === "capture" && group.index === 0 && row.index === 3
                        }
                    }
                }
            }
        }
    }
}
