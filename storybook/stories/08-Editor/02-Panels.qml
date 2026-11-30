// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Editor

// Each panel of the editor opens from its control in the bar, as one shape with the bar. The
// editor has no dialog for a setting.
Story {
    Variant {
        name: "A set of zones to start from. Each set is a picture."

        EditorScene {
            panel: "templates"
        }
    }

    Variant {
        name: "The positions that a zone stops at during a move"

        EditorScene {
            panel: "snap"
            grid: true
        }
    }

    Variant {
        name: "The settings of this layout. A changed row has the button that puts the value back."

        EditorScene {
            panel: "settings"
            dirty: true
        }
    }

    Variant {
        name: "The places that show the layout. A check is a place that has it."

        EditorScene {
            panel: "show"
        }
    }

    Variant {
        name: "The screen of the editor"

        EditorScene {
            panel: "screens"
        }
    }

    Variant {
        name: "The actions that the user needs less"

        EditorScene {
            panel: "more"
        }
    }

    Variant {
        name: "The shortcuts open in the same panel"

        EditorScene {
            panel: "keys"
        }
    }
}
