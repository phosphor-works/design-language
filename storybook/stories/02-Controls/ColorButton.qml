// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "A color and its value"

        SettingGroup {
            width: 560

            SettingRow {
                text: "Zone highlight"

                ColorButton {
                    text: "Zone highlight"
                    color: "#3B82F6"
                }
            }

            SettingRow {
                text: "Zone border"
                modified: true

                ColorButton {
                    text: "Zone border"
                    color: "#C822D3EE"
                }
            }
        }
    }

    Variant {
        name: "Only the color"

        ColorButton {
            text: "Label"
            color: "#F43F5E"
            showValue: false
        }
    }

    Variant {
        name: "Color from the color scheme"

        ColorButton {
            text: "Border color"
            automatic: true
        }
    }
}
