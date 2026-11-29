// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// The page about the app: what it is, its version and where to get help.
Column {
    id: root

    property string variant

    spacing: Metrics.gapSection

    Row {
        spacing: Metrics.space16

        Icon {
            anchors.verticalCenter: parent.verticalCenter
            name: "facet"
            size: 56
            color: Theme.accent
        }

        Column {
            anchors.verticalCenter: parent.verticalCenter
            spacing: Metrics.space6

            Text {
                text: "PlasmaZones"
                color: Theme.text
                font.family: Metrics.fontUi
                font.pixelSize: Metrics.textTitle
                font.weight: Metrics.weightStrong
            }

            Row {
                spacing: Metrics.space8

                Chip {
                    text: "3.4.0"
                }

                Chip {
                    visible: root.variant === "update"
                    text: "New in this version"
                    tone: "accent"
                }
            }
        }
    }

    SettingGroup {
        width: Math.min(parent.width, Metrics.pageWidth)

        Repeater {
            model: [
                {
                    "text": "What is new",
                    "action": "Read"
                },
                {
                    "text": "Documentation",
                    "action": "Open"
                },
                {
                    "text": "Source code",
                    "action": "Open"
                },
                {
                    "text": "A problem with the app",
                    "action": "Make a report"
                }
            ]

            SettingRow {
                required property var modelData

                text: modelData.text

                Button {
                    text: parent.parent.modelData.action
                    Accessible.name: parent.parent.modelData.text
                }
            }
        }
    }

    SettingGroup {
        width: Math.min(parent.width, Metrics.pageWidth)

        Repeater {
            model: [
                {
                    "text": "License",
                    "value": "GPL-3.0-or-later"
                },
                {
                    "text": "Qt",
                    "value": "6.11.2"
                },
                {
                    "text": "Compositor",
                    "value": "KWin 6.6.1, Wayland"
                }
            ]

            SettingRow {
                required property var modelData

                text: modelData.text

                Text {
                    text: parent.parent.modelData.value
                    color: Theme.muted
                    font.family: Metrics.fontMono
                    font.pixelSize: Metrics.textLabel
                }
            }
        }
    }
}
