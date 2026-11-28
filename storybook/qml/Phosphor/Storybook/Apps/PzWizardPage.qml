// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// A task with steps in a fixed order. The content is a new rule.
Item {
    id: root

    property string variant

    Stepper {
        id: steps

        steps: ["Window", "Conditions", "Action"]
        current: 1
    }

    Column {
        anchors.top: steps.bottom
        anchors.topMargin: Metrics.gapSection
        width: Math.min(parent.width, Metrics.pageWidth)
        spacing: Metrics.gapLoose

        SettingGroup {
            width: parent.width

            SettingRow {
                text: "App"

                TextField {
                    width: 220
                    text: "steam"
                    Accessible.name: "App"
                }
            }

            SettingRow {
                text: "Title contains"

                TextField {
                    width: 220
                    placeholderText: "Any title"
                    Accessible.name: "Title contains"
                }
            }

            SettingRow {
                text: "Only on this screen"

                ComboBox {
                    model: ["Any screen", "DP-1", "HDMI-A-1"]
                    Accessible.name: "Only on this screen"
                }
            }
        }

        InlineMessage {
            width: parent.width
            text: "2 open windows match."

            Button {
                text: "Pick a window"
            }
        }
    }

    Row {
        anchors.right: parent.right
        anchors.rightMargin: parent.width - Math.min(parent.width, Metrics.pageWidth)
        anchors.bottom: parent.bottom
        anchors.bottomMargin: Metrics.pageMargin
        spacing: Metrics.gap

        Button {
            text: "Back"
            flat: true
        }

        Button {
            text: "Next"
            highlighted: true
        }
    }
}
