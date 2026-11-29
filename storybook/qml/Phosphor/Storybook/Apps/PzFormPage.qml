// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// The form page: sections of setting rows. Most pages of the app are this kind. The content is
// Snapping, General.
Column {
    id: root

    property string variant

    spacing: Metrics.gapSection

    InlineMessage {
        width: Math.min(parent.width, Metrics.pageWidth)
        visible: root.variant === "message"
        kind: "warning"
        text: "The daemon is not running. Changes apply when it starts."

        Button {
            text: "Start"
        }
    }

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        text: "Drag"

        SettingGroup {
            width: parent.width

            SettingRow {
                text: "Show the zones while this key is down"

                Segmented {
                    label: "Key"
                    options: [
                        {
                            "value": "meta",
                            "text": "Meta"
                        },
                        {
                            "value": "ctrl",
                            "text": "Ctrl"
                        },
                        {
                            "value": "alt",
                            "text": "Alt"
                        },
                        {
                            "value": "always",
                            "text": "Always"
                        }
                    ]
                    value: "meta"
                }
            }

            SettingRow {
                text: "Zones on each screen"

                Switch {
                    checked: true
                    Accessible.name: "Zones on each screen"
                }
            }

            SettingRow {
                text: "Distance to the edge of a zone"
                modified: root.variant === "changed"

                SpinBox {
                    from: 0
                    to: 200
                    value: root.variant === "changed" ? 48 : 24
                    suffix: "px"
                    Accessible.name: "Distance to the edge of a zone"
                }
            }
        }
    }

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        text: "Windows"

        SettingGroup {
            width: parent.width

            SettingRow {
                text: "A window covers the zones between two zones"

                Switch {
                    checked: true
                    Accessible.name: "A window covers the zones between two zones"
                }
            }

            SettingRow {
                text: "Size after a window leaves a zone"

                ComboBox {
                    model: ["The size before the snap", "The size of the zone"]
                    Accessible.name: "Size after a window leaves a zone"
                }
            }

            SettingRow {
                text: "Toggle snapping"

                ShortcutField {
                    label: "Toggle snapping"
                    sequence: "Meta+Shift+S"
                }
            }
        }
    }

    SettingSection {
        width: Math.min(parent.width, Metrics.pageWidth)
        text: "Gaps"
        active: gaps.checked

        trailing: Switch {
            id: gaps

            checked: true
            Accessible.name: "Gaps"
        }

        SettingGroup {
            width: parent.width

            SettingRow {
                text: "Between windows"

                Slider {
                    from: 0
                    to: 32
                    value: 8
                    suffix: "px"
                    Accessible.name: "Between windows"
                }
            }

            SettingRow {
                text: "At the screen edge"

                Slider {
                    from: 0
                    to: 32
                    value: 12
                    suffix: "px"
                    Accessible.name: "At the screen edge"
                }
            }
        }
    }
}
