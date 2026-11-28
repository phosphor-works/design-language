// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "A priority order. Drag a handle, or press Alt+Up or Alt+Down."

        Rectangle {
            width: 420
            height: list.implicitHeight + 2 * Metrics.space8
            radius: Metrics.radiusCard
            color: Theme.card

            ReorderList {
                id: list

                x: Metrics.space8
                y: Metrics.space8
                width: parent.width - 2 * Metrics.space8
                numbered: true
                model: [
                    {
                        "id": "rules",
                        "text": "Rules",
                        "icon": "tune"
                    },
                    {
                        "id": "session",
                        "text": "The zone of the last session",
                        "icon": "clock"
                    },
                    {
                        "id": "active",
                        "text": "The active layout",
                        "icon": "zones"
                    },
                    {
                        "id": "default",
                        "text": "The default layout",
                        "icon": "screen"
                    }
                ]
            }
        }
    }

    Variant {
        name: "Without numbers"

        ReorderList {
            width: 320
            model: [
                {
                    "id": "clock",
                    "text": "Clock"
                },
                {
                    "id": "tray",
                    "text": "Tray"
                },
                {
                    "id": "media",
                    "text": "Media"
                }
            ]
        }
    }
}
