// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Apps

// The bar that finds text in the history of a pane. It is at the top right corner of the pane.
Story {
    Variant {
        name: "The current match and the number of matches"

        TerminalWindow {
            implicitWidth: 760
            focused: true
            overlay: "find"
        }
    }

    Variant {
        name: "No match: the number 0 in the danger color"

        FindBar {
            query: "zed"
        }
    }

    Variant {
        name: "The search runs"

        FindBar {
            query: "stories"
            busy: true
        }
    }

    Variant {
        name: "The text is a regular expression"

        FindBar {
            query: "stor.*"
            regex: true
            count: 4
            index: 2
        }
    }

    Variant {
        name: "The text of the pane changed: one button searches again"

        FindBar {
            query: "stories"
            stale: true
        }
    }
}
