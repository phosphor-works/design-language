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
        name: "The same question before the editor goes to a different screen"

        EditorScene {
            dirty: true
            confirm: true
            next: "the editor goes to DP-2"
        }
    }

    Variant {
        name: "The same question before the editor opens a different layout"

        EditorScene {
            dirty: true
            confirm: true
            next: "the editor opens Columns"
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

    Variant {
        name: "A save that did not work: the message has the cause and one action"

        EditorScene {
            dirty: true
            toast: "The layout is not saved: the disk is full"
            toastAction: "Save again"
        }
    }

    Variant {
        name: "A layout must have a name: Save is off while the field is empty"

        EditorScene {
            name: ""
            dirty: true
        }
    }
}
