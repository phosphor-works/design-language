// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "The top list. A row with an arrow has a list of its own."

        PlasmaZonesSettings {
            page: "library"
        }
    }

    Variant {
        name: "The list of Animations. Transitions has a tab for each surface."

        PlasmaZonesSettings {
            page: "animations-transitions"
            tab: "Desktop"
            variant: "closed"
        }
    }

    Variant {
        name: "A search shows the pages of each list"

        PlasmaZonesSettings {
            page: "snapping-general"
            filter: "windows"
        }
    }
}
