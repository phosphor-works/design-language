// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "Bezier curve, with handles"

        CurveEditor {}
    }

    Variant {
        name: "Curve that goes past its end"

        CurveEditor {
            x1: 0.18
            y1: 0.89
            x2: 0.32
            y2: 1.28
            high: 1.5
        }
    }

    Variant {
        name: "Spring, from samples"

        CurveEditor {
            low: -0.1
            high: 1.3
            samples: time => 1 - Math.exp(-5.5 * time) * (Math.cos(9.5 * time) + 0.58 * Math.sin(9.5 * time))
        }
    }

    Variant {
        name: "Not editable"

        CurveEditor {
            editable: false
        }
    }

    Variant {
        name: "Plain"

        CurveEditor {
            plain: true
        }
    }

    Variant {
        name: "Plain, spring"

        CurveEditor {
            plain: true
            low: -0.1
            high: 1.3
            samples: time => 1 - Math.exp(-5.5 * time) * (Math.cos(9.5 * time) + 0.58 * Math.sin(9.5 * time))
        }
    }
}
