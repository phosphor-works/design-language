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

    Variant {
        name: "A layout that is not in a file: the row says what comes first"

        EditorScene {
            name: "New layout"
            panel: "more"
            saved: false
            dirty: true
        }
    }

    Variant {
        name: "A screen that the user divided shows its parts"

        EditorScene {
            panel: "screens"
            screens: [
                {
                    "name": "DP-1 left",
                    "x": 0,
                    "y": 0,
                    "width": 1720,
                    "height": 1440
                },
                {
                    "name": "DP-1 right",
                    "x": 1720,
                    "y": 0,
                    "width": 1720,
                    "height": 1440
                },
                {
                    "name": "DP-2",
                    "x": 3440,
                    "y": 180,
                    "width": 1920,
                    "height": 1080
                }
            ]
        }
    }
}
