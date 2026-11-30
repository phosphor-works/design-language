// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Editor

// A template of a scrolling strip has the columns that a screen starts with. The frame is the
// screen. A strip that is wider than the screen continues past the frame.
Story {
    Variant {
        name: "The columns of a template. The last column starts past the edge of the screen."

        EditorScene {
            mode: "template"
            name: "Wide center"
        }
    }

    Variant {
        name: "A selected column has its actions and the handle that changes its width"

        EditorScene {
            mode: "template"
            name: "Wide center"
            column: 1
            dirty: true
        }
    }

    Variant {
        name: "The settings of the template"

        EditorScene {
            mode: "template"
            name: "Wide center"
            panel: "settings"
        }
    }

    Variant {
        name: "A template with no columns"

        EditorScene {
            mode: "template"
            name: "New template"
            columns: []
        }
    }

    Variant {
        name: "A strip that goes down the screen: the columns are rows, and the strip continues below the frame"

        EditorScene {
            mode: "template"
            name: "Tall screen"
            vertical: true
            column: 1
            columns: [
                {
                    "w": 0.35,
                    "tabbed": false
                },
                {
                    "w": 0.4,
                    "tabbed": true
                },
                {
                    "w": 0.25,
                    "tabbed": false
                },
                {
                    "w": 0.4,
                    "tabbed": false
                }
            ]
        }
    }

    Variant {
        name: "A template that comes with the app"

        EditorScene {
            mode: "template"
            name: "Thirds"
            panel: "settings"
            builtIn: true
        }
    }

    Variant {
        name: "A width that needs a preset, in a template with no width presets"

        EditorScene {
            mode: "template"
            name: "Wide center"
            panel: "settings"
            widthMode: "Preset"
            widths: []
            dirty: true
        }
    }
}
