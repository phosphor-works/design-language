// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Placement
import Phosphor.Storybook.Shell

// The one notification that PlasmaZones sends. It is the notification of the suite, the same
// card as each other notification. The desktop draws it, so the app gives only the icon, the
// text and one action. The title tells what occurred. The body tells the cause and what to do.
Story {
    Variant {
        name: "As it arrives: the card of each notification, with the first line of the body"
        surface: true

        NotificationCard {
            icon: "zones"
            tone: Theme.warning
            title: "PlasmaZones is not active"
            body: "KWin does not find the effect of PlasmaZones. Install PlasmaZones again."
            time: "now"
            flat: true
        }
    }

    Variant {
        name: "Open: KWin does not find the effect"
        surface: true

        NotificationCard {
            icon: "zones"
            tone: Theme.warning
            title: "PlasmaZones is not active"
            body: "KWin does not find the effect of PlasmaZones. Install PlasmaZones again."
            time: "now"
            flat: true
            expanded: true
        }
    }

    Variant {
        name: "Open: the effect is for a different version of KWin"
        surface: true

        NotificationCard {
            icon: "zones"
            tone: Theme.warning
            title: "PlasmaZones is not active"
            body: "The effect of PlasmaZones is for KWin 6.5, and this is KWin 6.6. Install a PlasmaZones that is for KWin 6.6."
            time: "now"
            flat: true
            expanded: true
        }
    }

    Variant {
        name: "Open: the effect is off. The button opens the page that turns it on."
        surface: true

        NotificationCard {
            icon: "zones"
            tone: Theme.warning
            title: "PlasmaZones is not active"
            body: "The effect of PlasmaZones is off in KWin. Turn it on in Desktop Effects."
            time: "now"
            flat: true
            expanded: true

            Button {
                highlighted: true
                text: "Open"
            }
        }
    }
}
