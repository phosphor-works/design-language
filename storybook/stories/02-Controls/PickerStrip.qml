// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "Curves"

        PickerStrip {
            label: "Curve"
            current: 2
            model: [
                {
                    "text": "Linear",
                    "points": [0, 0, 1, 1]
                },
                {
                    "text": "Gentle",
                    "points": [0.61, 1, 0.88, 1]
                },
                {
                    "text": "Standard",
                    "points": [0.33, 1, 0.68, 1]
                },
                {
                    "text": "Overshoot",
                    "points": [0.18, 0.89, 0.32, 1.28]
                }
            ]

            delegate: CurveEditor {
                plain: true
                low: -0.3
                high: 1.4
                color: parent.selected ? Theme.accent : Theme.muted
                x1: parent.modelData.points[0]
                y1: parent.modelData.points[1]
                x2: parent.modelData.points[2]
                y2: parent.modelData.points[3]
            }
        }
    }

    Variant {
        name: "Without text"

        PickerStrip {
            label: "Split"
            current: 0
            model: [[0.5], [0.6], [0.333, 0.667]]

            delegate: Rectangle {
                width: 64
                height: 36
                radius: Metrics.radiusInner
                color: Theme.track

                Repeater {
                    model: parent.parent.modelData

                    Rectangle {
                        required property real modelData

                        x: modelData * parent.width - 1
                        width: 2
                        height: parent.height
                        color: Theme.surface
                    }
                }
            }
        }
    }
}
