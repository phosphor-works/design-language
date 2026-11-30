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
}
