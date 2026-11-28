// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "A number with a unit"

        SettingGroup {
            width: 560

            SettingRow {
                text: "Gap between windows"

                SpinBox {
                    from: 0
                    to: 64
                    value: 8
                    suffix: "px"
                    Accessible.name: "Gap between windows"
                }
            }

            SettingRow {
                text: "Columns"

                SpinBox {
                    from: 1
                    to: 12
                    value: 3
                    Accessible.name: "Columns"
                }
            }
        }
    }

    Variant {
        name: "At the lowest value"

        SpinBox {
            from: 0
            to: 2000
            value: 0
            stepSize: 50
            suffix: "ms"
            Accessible.name: "Delay"
        }
    }

    Variant {
        name: "Not available"

        SpinBox {
            enabled: false
            value: 12
            suffix: "px"
            Accessible.name: "Gap"
        }
    }
}
