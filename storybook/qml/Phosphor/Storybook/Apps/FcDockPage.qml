// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// The dock and the apps, a page of the Lambent module. The dock is a surface of its own for the
// apps. The row of apps in the bar is a widget of the bar, and the Bar page adds it. The two show
// the same apps, so the pinned apps and the apps that show are one setting for the two and for
// the launcher. The variant "off" shows the page with the dock off.
Column {
    id: root

    property string variant

    readonly property bool on: variant !== "off"

    spacing: Metrics.gapSection

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        text: "Dock"
        active: root.on

        trailing: Switch {
            checked: root.on
            Accessible.name: "Dock"
        }

        SettingGroup {
            width: parent.width

            SettingRow {
                text: "Edge of the screen"

                Segmented {
                    label: "Edge of the screen"
                    options: ["Bottom", "Top", "Left", "Right"].map(name => ({
                                "value": name,
                                "text": name
                            }))
                    value: "Bottom"
                }
            }

            SettingRow {
                text: "Size of the icons"

                Slider {
                    from: 32
                    to: 64
                    stepSize: 4
                    value: 40
                    suffix: "px"
                    Accessible.name: "Size of the icons"
                }
            }

            SettingRow {
                text: "Size below the pointer"

                Slider {
                    from: 100
                    to: 200
                    stepSize: 10
                    value: 140
                    format: value => value <= 100 ? "Off" : Math.round(value) + " %"
                    Accessible.name: "Size below the pointer"
                }
            }

            SettingRow {
                text: "Hide the dock"

                Segmented {
                    label: "Hide the dock"
                    options: ["Never", "Behind a window", "Always"].map(name => ({
                                "value": name,
                                "text": name
                            }))
                    value: "Behind a window"
                }
            }
        }
    }

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        text: "Apps"

        SettingGroup {
            width: parent.width

            SettingRow {
                text: "Apps that run"

                Segmented {
                    label: "Apps that run"
                    options: ["All workspaces", "This workspace"].map(name => ({
                                "value": name,
                                "text": name
                            }))
                    value: "All workspaces"
                }
            }

            SettingRow {
                text: "Windows of one app"

                Segmented {
                    label: "Windows of one app"
                    options: ["One icon", "An icon for each"].map(name => ({
                                "value": name,
                                "text": name
                            }))
                    value: "One icon"
                }
            }
        }
    }

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        text: "Pinned apps"

        trailing: Button {
            text: "Pin an app"
            icon.name: "plus"
        }

        ReorderList {
            width: parent.width
            model: [
                {
                    "id": "afterglow",
                    "text": "Afterglow",
                    "icon": "terminal"
                },
                {
                    "id": "firefox",
                    "text": "Firefox",
                    "icon": "globe"
                },
                {
                    "id": "files",
                    "text": "Files",
                    "icon": "folder"
                },
                {
                    "id": "messages",
                    "text": "Messages",
                    "icon": "chat"
                }
            ]
        }
    }
}
