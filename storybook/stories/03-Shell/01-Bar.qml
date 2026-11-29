// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Shell

// The bar in the states that the desktop scene does not show. The bar is at the bottom edge. It
// has a chip for the app that has the focus. It is not wide. It has more widgets than it holds.
Story {
    Variant {
        name: "At the bottom edge: a panel opens above the bar"

        BarStrip {
            edge: "bottom"
            panel: true
        }
    }

    Variant {
        name: "At the top edge, for the same panel"

        BarStrip {
            panel: true
        }
    }

    Variant {
        name: "The app that has the focus has a chip with its icon and its name"

        BarStrip {
            app: "Afterglow"
        }
    }

    Variant {
        name: "A bar that is not wide keeps the icon and hides the name"

        BarStrip {
            implicitWidth: 700
            app: "Afterglow"
        }
    }

    Variant {
        name: "More widgets than the bar holds: the last ones go into one chip"

        BarStrip {
            implicitWidth: 560
            hidden: ["media", "tray", "numbers"]
        }
    }

    Variant {
        name: "The chip opens the widgets that do not fit, each with its name"

        BarStrip {
            implicitWidth: 560
            implicitHeight: 220
            hidden: ["media", "tray", "numbers"]
            panel: true
        }
    }
}
