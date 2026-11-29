// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "Vertical divider"

        SplitHandle {
            label: "Divider"
        }
    }

    Variant {
        name: "Horizontal divider"

        SplitHandle {
            orientation: Qt.Horizontal
            label: "Divider"
        }
    }

    Variant {
        name: "Between two areas. The handle changes their size."

        Item {
            id: areas

            property real part: 0.6

            width: 320
            height: 120

            Rectangle {
                width: areas.part * parent.width - 2
                height: parent.height
                radius: Metrics.radiusControl
                color: Theme.tint(Theme.accent, 0.16)
            }

            Rectangle {
                x: areas.part * parent.width + 2
                width: (1 - areas.part) * parent.width - 2
                height: parent.height
                radius: Metrics.radiusControl
                color: Theme.tint(Theme.accent, 0.16)
            }

            SplitHandle {
                x: areas.part * parent.width - width / 2
                anchors.verticalCenter: parent.verticalCenter
                label: "Divider"
                onMoved: delta => areas.part = Math.min(0.9, Math.max(0.1, areas.part + delta / areas.width))
                onNudged: direction => areas.part = Math.min(0.9, Math.max(0.1, areas.part + direction * 0.01))
            }
        }
    }
}
