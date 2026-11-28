// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "Empty"

        SearchField {
            width: 280
        }
    }

    Variant {
        name: "With text, and the button that removes it"

        SearchField {
            width: 280
            text: "gap"
        }
    }

    Variant {
        name: "The placeholder names the list"

        SearchField {
            width: 280
            placeholderText: "Search layouts"
        }
    }
}
