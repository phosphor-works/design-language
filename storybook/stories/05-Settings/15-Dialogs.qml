// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "The font dialog"

        PlasmaZonesSettings {
            page: "overlays"
            dialog: "picker"
            dialogVariant: "font"
        }
    }

    Variant {
        name: "The window dialog, for a rule"

        PlasmaZonesSettings {
            page: "rules"
            dialog: "picker"
            dialogVariant: "window"
        }
    }

    Variant {
        name: "A new layout, from a template"

        PlasmaZonesSettings {
            page: "snapping-layouts"
            dialog: "picker"
            dialogVariant: "layout"
        }
    }

    Variant {
        name: "The changes that a profile makes"

        PlasmaZonesSettings {
            page: "profiles"
            dialog: "picker"
            dialogVariant: "differences"
        }
    }
}
