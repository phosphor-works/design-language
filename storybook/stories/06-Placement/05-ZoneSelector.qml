// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Placement
import Phosphor.Storybook.Shell

// The selector that opens at an edge of the screen while the user moves a window. The user puts
// the window on a zone of a layout. The selector takes no press: the position of the pointer
// selects the zone.
Story {
    Variant {
        name: "At the top edge. The zone below the pointer has the accent color."

        ScreenScene {
            focused: -1

            ZoneSelector {
                anchors.horizontalCenter: parent.horizontalCenter
                y: Metrics.space20
            }
        }
    }

    Variant {
        name: "The layout is locked: only the zones of the current layout take the window"

        ZoneSelector {
            locked: true
            hover: "main"
            zone: 1
        }
    }

    Variant {
        name: "A scrolling screen: the window becomes a column at the line"

        ZoneSelector {
            strip: true
            insert: 2
        }
    }

    Variant {
        name: "A scrolling screen: the window goes into a column"

        ZoneSelector {
            strip: true
            column: 1
        }
    }

    Variant {
        name: "A strip with no column: the frame is the place for the first window"

        ZoneSelector {
            strip: true
            columns: []
            column: 0
        }
    }
}
