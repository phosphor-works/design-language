// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Placement
import Phosphor.Storybook.Shell

// Snap assist. After the user puts a window in a zone, each empty zone shows the windows that can
// fill it. The surface has no title and no instruction.
Story {
    Variant {
        name: "Two empty zones. The window below the pointer has the accent color."

        ScreenScene {
            count: 1
            shade: true

            SnapAssist {
                anchors.fill: parent
                zones: PlacementSamples.layout("main").zones.slice(1)
                windows: PlacementSamples.windows.slice(1, 3)
            }
        }
    }

    Variant {
        name: "One large zone and many windows"

        ScreenScene {
            zones: PlacementSamples.layout("halves").zones
            count: 1
            shade: true

            SnapAssist {
                anchors.fill: parent
                zones: PlacementSamples.layout("halves").zones.slice(1)
                windows: PlacementSamples.windows.slice(1)
                hover: [0, 3]
            }
        }
    }

    Variant {
        name: "A window that has no picture shows the icon of its app"

        Row {
            spacing: Metrics.gapLoose

            WindowThumb {
                text: "Firefox"
                iconName: "globe"
            }

            WindowThumb {
                text: "A long title of a window that does not fit"
                iconName: "terminal"
                down: true
            }
        }
    }
}
