// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Apps

// The menus. The menu of a pane has the actions for the text below the pointer and for the pane.
// It has no submenu: each other action is in the list of commands.
Story {
    Variant {
        name: "The menu of a pane. Copy is off, because no text is selected."

        TerminalWindow {
            implicitWidth: 760
            implicitHeight: 440
            focused: true
            overlay: "menu"
        }
    }

    Variant {
        name: "On a link: the two actions of the link are first"

        TerminalWindow {
            implicitWidth: 760
            implicitHeight: 480
            focused: true
            overlay: "menu"
            overlayVariant: "link"
        }
    }

    Variant {
        name: "The menu of a tab"

        TerminalWindow {
            implicitWidth: 760
            implicitHeight: 400
            focused: true
            overlay: "tabmenu"
        }
    }
}
