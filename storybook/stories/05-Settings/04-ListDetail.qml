// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "The list, and the editor of the selected rule"

        PlasmaZonesSettings {
            page: "rules"
        }
    }

    Variant {
        name: "A question before a rule goes away"

        PlasmaZonesSettings {
            page: "rules"
            variant: "delete"
        }
    }

    Variant {
        name: "No rules"

        PlasmaZonesSettings {
            page: "rules"
            variant: "empty"
        }
    }
}
