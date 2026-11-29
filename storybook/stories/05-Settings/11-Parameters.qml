// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "The layers of a surface. One layer is open and shows its parameters and the preview."

        PlasmaZonesSettings {
            page: "surfaces"
        }
    }

    Variant {
        name: "A different group of parameters. A locked parameter keeps its value."

        PlasmaZonesSettings {
            page: "surfaces"
            variant: "colors"
            dirty: true
        }
    }

    Variant {
        name: "A preset with a changed value"

        PlasmaZonesSettings {
            page: "surfaces"
            variant: "changed"
        }
    }

    Variant {
        name: "Each layer closed"

        PlasmaZonesSettings {
            page: "surfaces"
            variant: "closed"
        }
    }

    Variant {
        name: "A surface with no layer"

        PlasmaZonesSettings {
            page: "surfaces"
            tab: "Popups"
            variant: "empty"
        }
    }
}
