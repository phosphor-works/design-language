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

        FacetSettings {
            page: "snapping-overlay"
        }
    }

    Variant {
        name: "Snapping, Zone selector"

        FacetSettings {
            page: "snapping-selector"
        }
    }

    Variant {
        name: "Snapping, Windows"

        FacetSettings {
            page: "snapping-windows"
        }
    }

    Variant {
        name: "Tiling, Algorithms"

        FacetSettings {
            page: "tiling-algorithms"
        }
    }

    Variant {
        name: "Tiling, Windows"

        FacetSettings {
            page: "tiling-windows"
        }
    }

    Variant {
        name: "Scrolling, General"

        FacetSettings {
            page: "scrolling-general"
        }
    }

    Variant {
        name: "Scrolling, Columns"

        FacetSettings {
            page: "scrolling-columns"
        }
    }

    Variant {
        name: "Scrolling, Tabs"

        FacetSettings {
            page: "scrolling-tabs"
        }
    }

    Variant {
        name: "Scrolling, Windows"

        FacetSettings {
            page: "scrolling-windows"
        }
    }

    Variant {
        name: "Animations, General"

        FacetSettings {
            page: "animations-general"
        }
    }

    Variant {
        name: "Animations, Motion"

        FacetSettings {
            page: "animations-motion"
        }
    }

    Variant {
        name: "General, with the graphics section of PlasmaZones"

        FacetSettings {
            page: "general"
        }
    }

    Variant {
        name: "Layout editor"

        FacetSettings {
            page: "editor"
        }
    }
}
