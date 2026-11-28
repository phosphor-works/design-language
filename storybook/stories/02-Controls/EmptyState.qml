// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "A list with no items, and the action that adds one"

        Rectangle {
            width: 420
            height: 220
            radius: Metrics.radiusCard
            color: Theme.card

            EmptyState {
                anchors.fill: parent
                iconName: "zones"
                text: "No rules"

                Button {
                    text: "New rule"
                    highlighted: true
                }
            }
        }
    }

    Variant {
        name: "A search with no result"

        Rectangle {
            width: 420
            height: 160
            radius: Metrics.radiusCard
            color: Theme.card

            EmptyState {
                anchors.fill: parent
                iconName: "search"
                text: "No layout has the name \"ultrawide\""
            }
        }
    }
}
