// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "One monitor as two screens. The user moves the divider."

        PlasmaZonesSettings {
            page: "screens"
            tab: "Virtual screens"
        }
    }

    Variant {
        name: "A grid of four screens, with a change to apply"

        PlasmaZonesSettings {
            page: "screens"
            tab: "Virtual screens"
            variant: "grid"
            dirty: true
        }
    }
}
