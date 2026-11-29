// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// The page about Facet: its version, the modules that it has and where to get help. A module has
// the settings of one app. The variant "stopped" shows a module that stopped Facet at its last
// start. The variant "refused" shows a module that is for a different version of Facet.
Column {
    id: root

    property string variant
    property var modules: ["placement", "plasmazones"]

    readonly property var parts: [
        {
            "id": "placement",
            "text": "Window placement",
            "version": "3.4.0"
        },
        {
            "id": "plasmazones",
            "text": "PlasmaZones",
            "version": "3.4.0"
        },
        {
            "id": "phosphor",
            "text": "Phosphor",
            "version": "0.3.0"
        },
        {
            "id": "lambent",
            "text": "Lambent",
            "version": "0.9.2"
        },
        {
            "id": "afterglow",
            "text": "Afterglow",
            "version": "1.6.1"
        }
    ].filter(part => modules.includes(part.id))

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
                text: "Facet"
                color: Theme.text
                font.family: Metrics.fontUi
                font.pixelSize: Metrics.textTitle
                font.weight: Metrics.weightStrong
            }

            Row {
                spacing: Metrics.space8

                Chip {
                    text: "1.0.0"
                }

                Chip {
                    visible: root.variant === "update"
                    text: "New in this version"
                    tone: "accent"
                }
            }
        }
    }

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        text: "Modules"

        SettingGroup {
            width: parent.width

            Repeater {
                model: root.parts

                SettingRow {
                    id: part

                    required property int index
                    required property var modelData
                    // The last module is the example of a module that has a problem.
                    readonly property bool faulty: root.variant !== "" && root.variant !== "update" && index === root.parts.length - 1

                    text: modelData.text

                    Row {
                        spacing: Metrics.space8

                        Chip {
                            anchors.verticalCenter: parent.verticalCenter
                            visible: part.faulty
                            text: root.variant === "stopped" ? "Stopped at the last start" : "For a newer version of Facet"
                            tone: root.variant === "stopped" ? "danger" : "warning"
                        }

                        Button {
                            anchors.verticalCenter: parent.verticalCenter
                            visible: part.faulty && root.variant === "stopped"
                            text: "Try again"
                            Accessible.name: "Try " + part.modelData.text + " again"
                        }

                        Text {
                            anchors.verticalCenter: parent.verticalCenter
                            visible: !part.faulty
                            text: part.modelData.version
                            color: Theme.muted
                            font.family: Metrics.fontMono
                            font.pixelSize: Metrics.textLabel
                        }
                    }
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
                    "value": root.modules.includes("phosphor") ? "Phosphor 0.3.0, Wayland" : "KWin 6.6.1, Wayland"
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
