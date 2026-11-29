// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Apps

// The modes of the keys, and the labels that the keys select. A mode shows its name and the keys
// that the user pressed. It has no sentence of key hints: the list of shortcuts has the keys of
// each mode.
Story {
    Variant {
        name: "A key table: the name of the mode and the keys so far. The state of a script is at the left."

        TerminalWindow {
            implicitWidth: 760
            focused: true
            overlay: "mode"
        }
    }

    Variant {
        name: "Copy mode"

        TerminalWindow {
            implicitWidth: 760
            focused: true
            overlay: "mode"
            overlayVariant: "copy"
        }
    }

    Variant {
        name: "Links: the user types the letter of a label to open its link"

        TerminalWindow {
            implicitWidth: 760
            focused: true
            overlay: "hints"
        }
    }

    Variant {
        name: "A character by its number"

        TerminalWindow {
            implicitWidth: 760
            focused: true
            overlay: "unicode"
        }
    }

    Variant {
        name: "A key that the app waits for, and a key that the user pressed"

        Row {
            spacing: Metrics.space8

            Keycap {
                text: "A"
                lit: true
            }

            Keycap {
                text: "S"
                lit: true
                dim: true
            }

            Keycap {
                text: "D"
            }
        }
    }
}
