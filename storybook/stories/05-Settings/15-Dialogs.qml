// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "The font dialog"

        FacetSettings {
            page: "overlays"
            dialog: "picker"
            dialogVariant: "font"
        }
    }

    Variant {
        name: "The window dialog, for a rule"

        FacetSettings {
            page: "rules"
            dialog: "picker"
            dialogVariant: "window"
        }
    }

    Variant {
        name: "A new layout, from a template"

        FacetSettings {
            page: "snapping-layouts"
            dialog: "picker"
            dialogVariant: "layout"
        }
    }

    Variant {
        name: "The changes that a profile makes"

        FacetSettings {
            page: "profiles"
            dialog: "picker"
            dialogVariant: "differences"
        }
    }
}
