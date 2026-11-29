// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "The layers of a surface. One layer is open and shows its parameters and the preview."

        FacetSettings {
            page: "surfaces"
        }
    }

    Variant {
        name: "A different group of parameters. A locked parameter keeps its value."

        FacetSettings {
            page: "surfaces"
            variant: "colors"
            dirty: true
        }
    }

    Variant {
        name: "A preset with a changed value"

        FacetSettings {
            page: "surfaces"
            variant: "changed"
        }
    }

    Variant {
        name: "Each layer closed"

        FacetSettings {
            page: "surfaces"
            variant: "closed"
        }
    }

    Variant {
        name: "A surface with no layer"

        FacetSettings {
            page: "surfaces"
            tab: "Popups"
            variant: "empty"
        }
    }
}
