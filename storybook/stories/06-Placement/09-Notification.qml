// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Placement
import Phosphor.Storybook.Shell

// The one notification that PlasmaZones sends. The desktop draws it, so the app gives only the
// text. The title tells what occurred. The body tells the cause and what to do.
Story {
    Variant {
        name: "KWin does not find the effect"

        NotificationCard {
            icon: "zones"
            tone: Theme.warning
            title: "PlasmaZones is not active"
            expanded: true
            body: "KWin does not find the effect of PlasmaZones. Install PlasmaZones again."
            time: "now"
        }
    }

    Variant {
        name: "The effect is for a different version of KWin"

        NotificationCard {
            icon: "zones"
            tone: Theme.warning
            title: "PlasmaZones is not active"
            expanded: true
            body: "The effect of PlasmaZones is for KWin 6.5, and this is KWin 6.6. Install a PlasmaZones that is for KWin 6.6."
            time: "now"
        }
    }

    Variant {
        name: "The effect is off. The button opens the page that turns it on."

        NotificationCard {
            icon: "zones"
            tone: Theme.warning
            title: "PlasmaZones is not active"
            expanded: true
            body: "The effect of PlasmaZones is off in KWin. Turn it on in Desktop Effects."
            time: "now"

            Button {
                text: "Open"
            }
        }
    }
}
