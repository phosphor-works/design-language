// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "A color from the color scheme, and a section that is off"

        FacetSettings {
            page: "windows"
        }
    }

    Variant {
        name: "A picture above the group that changes it"

        FacetSettings {
            page: "overlays"
        }
    }

    Variant {
        name: "A layout with an effect of its own"

        FacetSettings {
            page: "overlays"
            tab: "Layouts"
            dirty: true
        }
    }

    Variant {
        name: "A list of workspaces with names"

        FacetSettings {
            page: "workspaces"
            tab: "Named workspaces"
        }
    }

    Variant {
        name: "No workspace with a name"

        FacetSettings {
            page: "workspaces"
            tab: "Named workspaces"
            variant: "empty"
        }
    }

    Variant {
        name: "The first tab of Workspaces"

        FacetSettings {
            page: "workspaces"
        }
    }

    Variant {
        name: "About the app"

        FacetSettings {
            page: "about"
            variant: "update"
        }
    }
}
