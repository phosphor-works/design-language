// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "A row for each event. One row is open."

        PlasmaZonesSettings {
            page: "animations-transitions"
        }
    }

    Variant {
        name: "The second tab, with each row closed"

        PlasmaZonesSettings {
            page: "animations-transitions"
            tab: "Overlays"
            variant: "closed"
        }
    }
}
