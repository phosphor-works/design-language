// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// The look of the windows. A section with a switch is off as one part. A color that comes from
// the color scheme shows the word and not a value.
Column {
    id: root

    property string variant

    spacing: Metrics.gapSection

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        text: "Borders"
        active: borders.checked

        trailing: Switch {
            id: borders

            checked: true
            Accessible.name: "Borders"
        }

        SettingGroup {
            width: parent.width

            SettingRow {
                text: "Width"

                SpinBox {
                    from: 0
                    to: 20
                    value: 2
                    suffix: "px"
                    Accessible.name: "Width"
                }
            }

            SettingRow {
                text: "Radius of the corners"

                SpinBox {
                    from: 0
                    to: 50
                    value: 8
                    suffix: "px"
                    Accessible.name: "Radius of the corners"
                }
            }

            SettingRow {
                text: "Color of the window with the focus"

                ColorButton {
                    text: "Color of the window with the focus"
                    automatic: true
                }
            }

            SettingRow {
                text: "Color of the other windows"
                modified: true

                ColorButton {
                    text: "Color of the other windows"
                    color: "#475569"
                }
            }
        }
    }

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        text: "Opacity"
        active: opacity.checked

        trailing: Switch {
            id: opacity

            checked: root.variant === "all"
            Accessible.name: "Opacity"
        }

        SettingGroup {
            width: parent.width

            SettingRow {
                text: "Windows without the focus"
                enabled: opacity.checked

                Slider {
                    from: 20
                    to: 100
                    value: 85
                    suffix: "%"
                    enabled: opacity.checked
                    Accessible.name: "Windows without the focus"
                }
            }
        }
    }

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        text: "Title bars"

        SettingGroup {
            width: parent.width

            SettingRow {
                text: "Hide the title bar of a tiled window"

                Switch {
                    checked: true
                    Accessible.name: "Hide the title bar of a tiled window"
                }
            }

            SettingRow {
                text: "Windows smaller than this width stay free"

                Slider {
                    from: 0
                    to: 2000
                    stepSize: 10
                    value: 0
                    format: value => value === 0 ? "Off" : Math.round(value) + " px"
                    Accessible.name: "Windows smaller than this width stay free"
                }
            }
        }
    }
}
