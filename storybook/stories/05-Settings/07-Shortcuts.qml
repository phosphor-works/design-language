// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "One table for the shortcuts of each mode"

        PlasmaZonesSettings {
            page: "shortcuts"
        }
    }

    Variant {
        name: "A capture, a changed shortcut and a change to apply"

        PlasmaZonesSettings {
            page: "shortcuts"
            variant: "capture"
            dirty: true
        }
    }

    Variant {
        name: "Two actions with the same shortcut"

        PlasmaZonesSettings {
            page: "shortcuts"
            variant: "conflict"
        }
    }
}
