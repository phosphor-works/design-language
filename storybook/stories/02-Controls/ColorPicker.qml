// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

// The color picker of the apps. The color button opens it next to the button. No app opens the
// color dialog of the desktop.
Story {
    Variant {
        name: "The picker opens from the color button, below it. The field, the bars and the value change the same color."

        Column {
            spacing: Metrics.space6

            ColorButton {
                id: button

                text: "Zone highlight"
                color: "#3B82F6"
                picker: false
            }

            ColorPicker {
                color: button.color
                onEdited: button.color = color
            }
        }
    }

    Variant {
        name: "A color that is not opaque. The value has the alpha first."

        ColorPicker {
            color: "#9922D3EE"
        }
    }

    Variant {
        name: "With no alpha, for a color that must be opaque"

        ColorPicker {
            color: "#F43F5E"
            alpha: false
        }
    }

    Variant {
        name: "A color of the brand: its swatch is a rounded square"

        ColorPicker {
            color: Theme.purple
        }
    }

    Variant {
        name: "The colors of the app in the place of the brand colors"

        ColorPicker {
            color: "#F59E0B"
            swatches: ["#F59E0B", "#84CC16", "#14B8A6", "#6366F1", "#EC4899"]
        }
    }
}
