// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Placement
import Phosphor.Storybook.Shell

// The display that answers a change of layout. It is at the bottom of the screen, in the center,
// and it goes away after a short time. The picture gives the layout, so the display has one
// string: the name of the layout.
Story {
    Variant {
        name: "A new layout: its picture and its name"

        ScreenScene {
            zones: PlacementSamples.layout("columns").zones

            LayoutOsd {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: Metrics.space24 * 2
                text: "Columns"
                zones: PlacementSamples.layout("columns").zones
            }
        }
    }

    Variant {
        name: "A tiling algorithm"

        LayoutOsd {
            text: "Main and stack"
            zones: PlacementSamples.layout("main").zones
        }
    }

    Variant {
        name: "A layout that the user locked"

        LayoutOsd {
            text: "Grid"
            lock: "locked"
            zones: PlacementSamples.layout("grid").zones
        }
    }

    Variant {
        name: "The user unlocked the layout"

        LayoutOsd {
            text: "Grid"
            lock: "unlocked"
            zones: PlacementSamples.layout("grid").zones
        }
    }

    Variant {
        name: "The strip of a scrolling screen. The arrows show its direction."

        LayoutOsd {
            text: "Scrolling"
            numbers: false
            axis: "horizontal"
            zones: PlacementSamples.strip
        }
    }

    Variant {
        name: "A strip with no window"

        LayoutOsd {
            text: "Scrolling"
            axis: "horizontal"
            zones: []
        }
    }

    Variant {
        name: "A screen in portrait"

        LayoutOsd {
            text: "Rows"
            ratio: 9 / 16
            zones: [[0, 0, 1, 0.4], [0, 0.4, 1, 0.3], [0, 0.7, 1, 0.3]]
        }
    }

    Variant {
        name: "Placement is off here. The icon and one string tell where."

        Column {
            spacing: Metrics.gapLoose

            Osd {
                iconName: "power"
                text: "Off on this screen"
            }

            Osd {
                iconName: "power"
                text: "Off on Desktop 3"
            }

            Osd {
                iconName: "zones"
                text: "No layout"
            }
        }
    }

    Variant {
        name: "A message about workspaces is a full sentence"

        Column {
            spacing: Metrics.gapLoose

            Osd {
                iconName: "info"
                text: "That workspace is on a different screen."
            }

            Osd {
                iconName: "info"
                text: "That workspace closed. The window moved to this workspace."
            }
        }
    }
}
