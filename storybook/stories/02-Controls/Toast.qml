// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "Message"

        Toast {
            text: "Layout copied"
            shown: true
            duration: 0
        }
    }

    Variant {
        name: "With an action"

        Toast {
            text: "Rule deleted"
            actionText: "Undo"
            shown: true
            duration: 0
        }
    }
}
