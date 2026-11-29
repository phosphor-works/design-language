// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "A window with no picture"

        WindowThumb {
            text: "Firefox"
            iconName: "globe"
        }
    }

    Variant {
        name: "Pressed"

        WindowThumb {
            text: "Afterglow"
            iconName: "terminal"
            down: true
        }
    }

    Variant {
        name: "A long title"

        WindowThumb {
            text: "A long title of a window that does not fit"
            iconName: "file"
        }
    }
}
