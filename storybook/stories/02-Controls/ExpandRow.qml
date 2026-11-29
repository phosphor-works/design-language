// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "Closed rows, and one open row"

        SettingGroup {
            width: 560

            ExpandRow {
                text: "Window opens"

                trailing: Switch {
                    checked: true
                    Accessible.name: "Window opens"
                }
            }

            ExpandRow {
                text: "Window closes"
                expanded: true

                trailing: Switch {
                    checked: true
                    Accessible.name: "Window closes"
                }

                SettingRow {
                    text: "Duration"

                    SpinBox {
                        from: 0
                        to: 2000
                        stepSize: 10
                        value: 180
                        suffix: "ms"
                        Accessible.name: "Duration"
                    }
                }

                SettingRow {
                    text: "Curve"

                    ComboBox {
                        model: ["Snap", "Flow", "Trail"]
                        currentIndex: 1
                        Accessible.name: "Curve"
                    }
                }
            }

            ExpandRow {
                text: "Window moves to a zone"

                trailing: Switch {
                    Accessible.name: "Window moves to a zone"
                }
            }
        }
    }

    Variant {
        name: "Rows that the user can move"

        SettingGroup {
            width: 420

            ExpandRow {
                text: "Border"
                movable: true
            }

            ExpandRow {
                text: "Glow"
                movable: true

                trailing: Switch {
                    checked: true
                    Accessible.name: "Glow"
                }
            }
        }
    }
}
