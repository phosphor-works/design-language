// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "The items, a search, a filter and the two actions"

        PlasmaZonesSettings {
            page: "snapping-layouts"
        }
    }

    Variant {
        name: "A search with no result"

        PlasmaZonesSettings {
            page: "snapping-layouts"
            variant: "empty"
        }
    }

    Variant {
        name: "An import"

        PlasmaZonesSettings {
            page: "snapping-layouts"
            variant: "import"
        }
    }
}
