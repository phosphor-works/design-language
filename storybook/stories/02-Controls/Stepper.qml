// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "The first step"

        Stepper {
            steps: ["Window", "Conditions", "Actions"]
        }
    }

    Variant {
        name: "The second step. The first is done."

        Stepper {
            steps: ["Window", "Conditions", "Actions"]
            current: 1
        }
    }

    Variant {
        name: "The last step"

        Stepper {
            steps: ["Window", "Conditions", "Actions"]
            current: 2
        }
    }
}
