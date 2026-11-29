// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// The algorithm that tiles the windows of a screen. The picture above the group shows the result
// and changes with each control. The parameters that only this algorithm has are in the second
// section.
Column {
    id: root

    property string variant

    readonly property real ratio: master.value / 100
    readonly property int count: Math.round(most.value)
    readonly property var windows: {
        const list = [
            {
                "x": 0,
                "y": 0,
                "w": ratio,
                "h": 1,
                "focused": true
            }
        ];
        const stack = Math.max(1, count - 1);
        for (let i = 0; i < stack; ++i)
            list.push({
                "x": ratio,
                "y": i / stack,
                "w": 1 - ratio,
                "h": 1 / stack
            });
        return list;
    }

    spacing: Metrics.space20

    Rectangle {
        width: Math.min(parent.width, Metrics.pageWidth)
        height: 168
        radius: Metrics.radiusCard
        color: Theme.field

        LayoutPreview {
            anchors.centerIn: parent
            width: 256
            height: 144
            windows: root.windows
        }
    }

    SettingGroup {
        width: Math.min(parent.width, Metrics.pageWidth)

        SettingRow {
            text: "Algorithm"

            ComboBox {
                width: 200
                model: ["Master and stack", "Grid", "Binary split", "Dwindle", "Deck"]
                Accessible.name: "Algorithm"
            }
        }

        SettingRow {
            text: "Windows, at most"

            Slider {
                id: most

                from: 1
                to: 12
                stepSize: 1
                value: 4
                Accessible.name: "Windows, at most"
            }
        }

        SettingRow {
            text: "Size of the master area"
            modified: root.variant === "changed"

            Slider {
                id: master

                from: 30
                to: 80
                stepSize: 5
                value: root.variant === "changed" ? 70 : 60
                suffix: "%"
                Accessible.name: "Size of the master area"
            }
        }

        SettingRow {
            text: "Windows in the master area"

            SpinBox {
                from: 1
                to: 4
                value: 1
                Accessible.name: "Windows in the master area"
            }
        }
    }

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        text: "Master and stack"

        SettingGroup {
            width: parent.width

            SettingRow {
                text: "Stack at the left"

                Switch {
                    Accessible.name: "Stack at the left"
                }
            }

            SettingRow {
                text: "Size of the focused window in the stack"

                Slider {
                    from: 1
                    to: 3
                    stepSize: 0.1
                    value: 1.5
                    decimals: 1
                    suffix: "×"
                    Accessible.name: "Size of the focused window in the stack"
                }
            }
        }
    }
}
