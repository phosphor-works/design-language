// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// The workspaces. The second tab has a list of workspaces with names. A row has the name, the
// screen and the shortcut of one workspace, and the user moves a row by its handle.
//
// The page belongs to the placement module. On Plasma, the module of PlasmaZones adds the section
// for KWin to it. The variant "broken" shows that section when it did not load.
Column {
    id: root

    property string variant
    property string tab
    property var modules: ["placement", "plasmazones"]

    readonly property bool named: tab === "Named workspaces"
    readonly property var workspaces: variant === "empty" ? [] : [
        {
            "name": "Code",
            "screen": 1,
            "keys": "Meta+1"
        },
        {
            "name": "Web",
            "screen": 1,
            "keys": "Meta+2"
        },
        {
            "name": "Chat",
            "screen": 2,
            "keys": "Meta+3"
        },
        {
            "name": "Music",
            "screen": 0,
            "keys": ""
        }
    ]

    spacing: Metrics.gapSection

    SettingGroup {
        width: Math.min(parent.width, Metrics.pageWidth)
        visible: !root.named

        SettingRow {
            text: "Make a workspace when the last one has a window"

            Switch {
                checked: true
                Accessible.name: "Make a workspace when the last one has a window"
            }
        }

        SettingRow {
            text: "Each screen has its own workspaces"

            Switch {
                Accessible.name: "Each screen has its own workspaces"
            }
        }

        SettingRow {
            text: "After the last workspace"

            Segmented {
                label: "After the last workspace"
                options: [
                    {
                        "value": "stop",
                        "text": "Stop"
                    },
                    {
                        "value": "first",
                        "text": "Go to the first"
                    }
                ]
                value: "stop"
            }
        }
    }

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        visible: !root.named && root.modules.includes("plasmazones")
        text: "KWin"
        source: "PlasmaZones"

        SettingGroup {
            width: parent.width
            visible: root.variant !== "broken"

            SettingRow {
                text: "Replace the desktop shortcuts of KWin"

                Switch {
                    checked: true
                    Accessible.name: "Replace the desktop shortcuts of KWin"
                }
            }

            SettingRow {
                text: "KWin gives each screen its own desktops"

                Button {
                    text: "Turn on"
                    Accessible.name: "Turn on the desktops of KWin for each screen"
                }
            }
        }

        // The other sections of the page work when one section does not load.
        InlineMessage {
            width: parent.width
            visible: root.variant === "broken"
            kind: "error"
            text: "These settings did not load."

            Button {
                text: "Try again"
            }
        }
    }

    SettingGroup {
        width: Math.min(parent.width, Metrics.pageWidth)
        visible: root.named && root.workspaces.length > 0

        Repeater {
            model: root.workspaces

            Item {
                id: workspace

                required property int index
                required property var modelData

                width: parent.width
                height: Metrics.rowHeight

                Rectangle {
                    width: parent.width
                    height: Metrics.lineWidth
                    color: Theme.line
                    visible: workspace.index > 0
                }

                TextField {
                    id: name

                    anchors.verticalCenter: parent.verticalCenter
                    width: 170
                    height: Metrics.controlHeight
                    text: workspace.modelData.name
                    Accessible.name: "Name of workspace " + (workspace.index + 1)
                }

                Row {
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: Metrics.space8

                    ComboBox {
                        anchors.verticalCenter: parent.verticalCenter
                        width: 140
                        model: ["Each screen", "DP-1", "DP-2"]
                        currentIndex: workspace.modelData.screen
                        Accessible.name: "Screen of " + workspace.modelData.name
                    }

                    ShortcutField {
                        anchors.verticalCenter: parent.verticalCenter
                        label: "Shortcut of " + workspace.modelData.name
                        sequence: workspace.modelData.keys
                    }

                    IconButton {
                        anchors.verticalCenter: parent.verticalCenter
                        iconName: "close"
                        text: "Remove " + workspace.modelData.name
                    }

                    Icon {
                        anchors.verticalCenter: parent.verticalCenter
                        name: "grip"
                        size: Metrics.iconSmall
                        color: Theme.muted
                    }
                }
            }
        }
    }

    Button {
        visible: root.named && root.workspaces.length > 0
        text: "Add a workspace"
    }

    EmptyState {
        width: Math.min(parent.width, Metrics.pageWidth)
        height: 300
        visible: root.named && root.workspaces.length === 0
        iconName: "scrolling"
        text: "No workspace has a name"

        Button {
            highlighted: true
            text: "Add a workspace"
        }
    }
}
