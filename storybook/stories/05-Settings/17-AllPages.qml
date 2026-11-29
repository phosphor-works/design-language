// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

// The pages that have only rows, and the pages that use a kind of page again. With these, each
// entry of the navigation has a page.
Story {
    Variant {
        name: "Snapping, Zone overlay"

        PlasmaZonesSettings {
            page: "snapping-overlay"
        }
    }

    Variant {
        name: "Snapping, Zone selector"

        PlasmaZonesSettings {
            page: "snapping-selector"
        }
    }

    Variant {
        name: "Snapping, Windows"

        PlasmaZonesSettings {
            page: "snapping-windows"
        }
    }

    Variant {
        name: "Tiling, Algorithms"

        PlasmaZonesSettings {
            page: "tiling-algorithms"
        }
    }

    Variant {
        name: "Tiling, Windows"

        PlasmaZonesSettings {
            page: "tiling-windows"
        }
    }

    Variant {
        name: "Scrolling, General"

        PlasmaZonesSettings {
            page: "scrolling-general"
        }
    }

    Variant {
        name: "Scrolling, Columns"

        PlasmaZonesSettings {
            page: "scrolling-columns"
        }
    }

    Variant {
        name: "Scrolling, Tabs"

        PlasmaZonesSettings {
            page: "scrolling-tabs"
        }
    }

    Variant {
        name: "Scrolling, Windows"

        PlasmaZonesSettings {
            page: "scrolling-windows"
        }
    }

    Variant {
        name: "Animations, General"

        PlasmaZonesSettings {
            page: "animations-general"
        }
    }

    Variant {
        name: "Animations, Motion"

        PlasmaZonesSettings {
            page: "animations-motion"
        }
    }

    Variant {
        name: "General"

        PlasmaZonesSettings {
            page: "general"
        }
    }

    Variant {
        name: "Editor"

        PlasmaZonesSettings {
            page: "editor"
        }
    }
}
