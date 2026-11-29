// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Placement
import Phosphor.Storybook.Shell

// The tabs of a column that shows one window at a time. The compositor draws them at the edge of
// the column. The current tab has the accent color.
Story {
    Variant {
        name: "Bars at the left edge: one segment for each window"

        ScreenScene {
            id: bars

            zones: [[0.02, 0, 0.48, 1], [0.5, 0, 0.5, 1]]
            focused: 0

            TabIndicator {
                x: Metrics.space6
                width: 4
                height: parent.height
                current: 1
            }
        }
    }

    Variant {
        name: "Chips at the top edge: the title of each window"

        ScreenScene {
            zones: [[0, 0.07, 0.5, 0.93], [0.5, 0, 0.5, 1]]
            focused: 0

            TabIndicator {
                y: Metrics.space6
                width: parent.width * 0.5
                height: 28
                style: "chips"
                edge: "top"
            }
        }
    }

    Variant {
        name: "A window that needs the user has the danger color"

        Row {
            spacing: Metrics.gapSection

            TabIndicator {
                width: 4
                height: 120
                fraction: 1
                urgent: 2
            }

            TabIndicator {
                width: 28
                height: 280
                fraction: 1
                style: "chips"
                urgent: 2
            }

            TabIndicator {
                width: 300
                height: 28
                fraction: 1
                style: "chips"
                edge: "top"
                current: 1
                urgent: 0
            }
        }
    }
}
