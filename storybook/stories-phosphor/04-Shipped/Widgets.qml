// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Storybook
import Phosphor.Widgets

// The components that phosphor-shell-libs ships now, each next to its equivalent in this
// repository. These are the real Phosphor.Widgets components from the pinned phosphor-shell-libs commit. They
// use their own Phosphor.Theme, so the toolbar above does not change them.
Story {
    Variant {
        name: "PhosphorButton, filled"

        PhosphorButton {
            text: "Apply"
        }
    }

    Variant {
        name: "Button, lit"

        Button {
            text: "Apply"
            highlighted: true
        }
    }

    Variant {
        name: "PhosphorButton, tonal"

        PhosphorButton {
            text: "Discard"
            variant: PhosphorButton.Tonal
        }
    }

    Variant {
        name: "Button"

        Button {
            text: "Discard"
        }
    }

    Variant {
        name: "PhosphorButton, text"

        PhosphorButton {
            text: "Cancel"
            variant: PhosphorButton.Text
        }
    }

    Variant {
        name: "Button, quiet"

        Button {
            text: "Cancel"
            flat: true
        }
    }

    Variant {
        name: "PhosphorSlider"

        PhosphorSlider {
            width: 220
            from: 0
            to: 100
            value: 60
            suffix: "%"
        }
    }

    Variant {
        name: "Slider"

        Slider {
            width: 220
            from: 0
            to: 100
            value: 60
            suffix: "%"
        }
    }

    Variant {
        name: "PhosphorTextField"

        PhosphorTextField {
            width: 240
            placeholderText: "Search"
        }
    }

    Variant {
        name: "TextField"

        TextField {
            width: 240
            placeholderText: "Search"
        }
    }
}
