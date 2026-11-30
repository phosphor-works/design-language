// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Editor

Story {
    Variant {
        name: "The editor closes with changes: one question"

        EditorScene {
            dirty: true
            confirm: true
        }
    }

    Variant {
        name: "A save with the shortcut keeps the editor open, and a message shows the result"

        EditorScene {
            toast: "Layout saved"
        }
    }

    Variant {
        name: "A layout that the user cannot change has a lock and no tools"

        EditorScene {
            mode: "preview"
            name: "Master and stack"
        }
    }

    Variant {
        name: "The bar is hidden, for a zone below it. The handle brings it back."

        EditorScene {
            selection: [1]
            barHidden: true
            dirty: true
        }
    }
}
