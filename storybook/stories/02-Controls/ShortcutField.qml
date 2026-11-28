// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "A shortcut, no shortcut, and the capture"

        SettingGroup {
            width: 560

            SettingRow {
                text: "Move window left"

                ShortcutField {
                    label: "Move window left"
                    sequence: "Meta+Shift+Left"
                }
            }

            SettingRow {
                text: "Toggle float"

                ShortcutField {
                    label: "Toggle float"
                }
            }

            SettingRow {
                text: "Open the layout picker"

                ShortcutField {
                    label: "Open the layout picker"
                    sequence: "Meta+Alt+Space"
                    capturing: true
                }
            }
        }
    }
}
