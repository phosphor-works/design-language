// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "One table for the shortcuts of each mode"

        FacetSettings {
            page: "shortcuts"
        }
    }

    Variant {
        name: "A capture, a changed shortcut and a change to apply"

        FacetSettings {
            page: "shortcuts"
            variant: "capture"
            dirty: true
        }
    }

    Variant {
        name: "Two actions with the same shortcut"

        FacetSettings {
            page: "shortcuts"
            variant: "conflict"
        }
    }

    Variant {
        name: "On the Phosphor desktop: the shortcuts of the shell and of the terminal are in the same table"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "shortcuts"
        }
    }
}
