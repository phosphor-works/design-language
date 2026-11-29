// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "Setting"

        Slider {
            from: 0
            to: 24
            value: 10
            suffix: "px"
        }
    }

    Variant {
        name: "Empty"

        Slider {
            from: 0
            to: 100
            value: 0
            suffix: "%"
        }
    }

    Variant {
        name: "Decimals"

        Slider {
            from: 0
            to: 2
            stepSize: 0.05
            value: 1.25
            decimals: 2
            suffix: "×"
        }
    }

    Variant {
        name: "Own text"

        Slider {
            from: 0
            to: 2000
            stepSize: 50
            value: 0
            format: value => value === 0 ? "Off" : Math.round(value) + " ms"
        }
    }

    Variant {
        name: "No number"

        Slider {
            value: 0.4
            valueVisible: false
        }
    }

    Variant {
        name: "Off"

        Slider {
            from: 0
            to: 24
            value: 10
            suffix: "px"
            enabled: false
        }
    }

    Variant {
        name: "Shell"
        surface: true

        BigSlider {
            width: 300
            iconName: "volume"
            label: ""
            value: 0.62
        }
    }

    Variant {
        name: "Shell, named"
        surface: true

        BigSlider {
            width: 300
            iconName: "music"
            label: "Music"
            value: 0.84
        }
    }
}
