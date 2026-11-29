// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "A zone, and the zone that gets the window"

        Row {
            spacing: Metrics.gap

            ZoneFrame {
                width: 220
                height: 160
                label: "1"
            }

            ZoneFrame {
                width: 220
                height: 160
                label: "2"
                active: true
            }
        }
    }

    Variant {
        name: "A zone with a name"

        ZoneFrame {
            width: 220
            height: 160
            label: "3"
            text: "Chat"
        }
    }

    Variant {
        name: "A place with no number"

        ZoneFrame {
            width: 220
            height: 100
            active: true
        }
    }
}
