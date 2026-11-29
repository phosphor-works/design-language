// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design

// The bar of the shell with its widgets, for a story that shows one state of the bar.
//
// `edge` is the edge of the screen: at the bottom, a panel opens above the bar. `panel` opens the
// quick settings. `app` is the name of the app that has the focus, and it shows in a chip of its
// own. A bar that is not wide hides the names and keeps the icons. When the widgets do not fit,
// the last widgets go into one chip, and that chip opens them as a panel.
Item {
    id: root

    property string edge: "top"
    property bool panel: false
    property string app
    property string appIcon: "terminal"
    // The widgets of the right part that the bar has no space for.
    property var hidden: []

    // Below this width, the bar hides the names of the app and of the track.
    readonly property bool narrow: width < 760
    readonly property var widgets: [
        {
            "id": "media",
            "icons": ["music"],
            "text": "Media"
        },
        {
            "id": "tray",
            "icons": ["tray"],
            "text": "Background apps"
        },
        {
            "id": "numbers",
            "icons": ["chip"],
            "text": "System numbers"
        },
        {
            "id": "status",
            "icons": ["wifi", "volume", "battery"],
            "text": "Quick settings"
        },
        {
            "id": "bell",
            "icons": ["bell"],
            "text": "Notifications"
        },
        {
            "id": "power",
            "icons": ["power"],
            "text": "Power"
        }
    ]

    implicitWidth: 900
    implicitHeight: panel ? 420 : Metrics.barHeight + 20

    ShellBody {
        id: body

        anchors.fill: parent
        edge: root.edge
        open: root.panel
        source: root.hidden.length > 0 ? moreChip : statusChip.item
        contentWidth: content.width
        contentHeight: content.implicitHeight

        barContent: [
            Row {
                x: Metrics.space8
                height: parent.height
                spacing: Metrics.space4

                BarChip {
                    anchors.verticalCenter: parent.verticalCenter
                    text: "Launcher"

                    Icon {
                        anchors.verticalCenter: parent.verticalCenter
                        name: "phosphor"
                        size: Metrics.iconLarge - 2
                        color: Theme.cyan
                    }
                }

                WorkspaceStrip {
                    anchors.verticalCenter: parent.verticalCenter
                    count: 4
                    occupied: [0, 1, 3]
                }

                // The app that has the focus: its icon, and its name when the bar has space.
                BarChip {
                    anchors.verticalCenter: parent.verticalCenter
                    visible: root.app !== ""
                    text: root.app
                    icons: [root.appIcon]
                    label: root.narrow ? "" : root.app
                }
            },
            BarChip {
                anchors.centerIn: parent
                text: "Calendar"
                label: "10:24"
            },
            Row {
                anchors.right: parent.right
                anchors.rightMargin: Metrics.space8
                height: parent.height
                spacing: Metrics.space4

                Repeater {
                    model: root.widgets.filter(widget => !root.hidden.includes(widget.id) && widget.id !== "status")

                    BarChip {
                        required property var modelData

                        anchors.verticalCenter: parent.verticalCenter
                        text: modelData.text
                        icons: modelData.icons
                    }
                }

                Loader {
                    id: statusChip

                    anchors.verticalCenter: parent.verticalCenter
                    active: !root.hidden.includes("status")

                    sourceComponent: BarChip {
                        text: "Quick settings"
                        icons: ["wifi", "volume", "battery"]
                        active: root.panel && root.hidden.length === 0
                    }
                }

                // The widgets that do not fit.
                BarChip {
                    id: moreChip

                    anchors.verticalCenter: parent.verticalCenter
                    visible: root.hidden.length > 0
                    text: "More widgets"
                    icons: ["more"]
                    active: root.panel
                }
            }
        ]

        Item {
            id: content

            width: root.hidden.length > 0 ? rest.width : quick.width
            implicitHeight: root.hidden.length > 0 ? rest.height : quick.implicitHeight

            QuickPanel {
                id: quick

                visible: root.hidden.length === 0
            }

            // The hidden widgets, each with its name.
            Column {
                id: rest

                visible: root.hidden.length > 0
                width: 240
                padding: Metrics.space8

                Repeater {
                    model: root.widgets.filter(widget => root.hidden.includes(widget.id))

                    ListRow {
                        required property var modelData

                        width: rest.width - 2 * Metrics.space8
                        icon: modelData.icons[0]
                        text: modelData.text
                    }
                }
            }
        }
    }
}
