// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// A list of items, each with its switch and its own settings in a row that opens. The content is
// Animations, Transitions.
Column {
    id: root

    property string variant
    property string tab

    readonly property var events: ({
            "Windows": ["A window opens", "A window closes", "A window goes to a zone", "A window becomes maximized", "A window becomes minimized"],
            "OSDs": ["The layout OSD appears", "The layout OSD goes away"],
            "Overlays": ["The zones appear", "The zones go away", "A zone gets the highlight"],
            "Desktop": ["The desktop changes", "The overview opens"],
            "Shell": ["A panel opens", "A panel closes"]
        })[tab] ?? []

    spacing: Metrics.gapSection

    SettingGroup {
        width: Math.min(parent.width, Metrics.pageWidth)

        SettingRow {
            text: "Speed"

            Segmented {
                label: "Speed"
                options: [
                    {
                        "value": "calm",
                        "text": "Calm"
                    },
                    {
                        "value": "fluid",
                        "text": "Fluid"
                    },
                    {
                        "value": "lively",
                        "text": "Lively"
                    }
                ]
                value: "fluid"
            }
        }
    }

    SettingGroup {
        width: Math.min(parent.width, Metrics.pageWidth)

        Repeater {
            model: root.events

            ExpandRow {
                id: event

                required property int index
                required property string modelData

                text: modelData
                expanded: index === 1 && root.variant !== "closed"

                trailing: Switch {
                    checked: event.index !== 4
                    Accessible.name: event.modelData
                }

                SettingRow {
                    text: "Effect"

                    ComboBox {
                        model: ["Fade and scale", "Slide", "Glitch", "Burn"]
                        Accessible.name: "Effect"
                    }
                }

                SettingRow {
                    text: "Duration"

                    SpinBox {
                        from: 0
                        to: 2000
                        stepSize: 10
                        value: 180
                        suffix: "ms"
                        Accessible.name: "Duration"
                    }
                }

                SettingRow {
                    text: "Curve"

                    ComboBox {
                        model: ["Snap", "Flow", "Trail"]
                        currentIndex: 1
                        Accessible.name: "Curve"
                    }
                }
            }
        }
    }
}
