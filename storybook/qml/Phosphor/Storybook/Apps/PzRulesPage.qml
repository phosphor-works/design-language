// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// A list at the left and the editor of the selected item at the right. The content is Rules.
Item {
    id: root

    property string variant

    readonly property var rules: variant === "empty" ? [] : [
        {
            "name": "Steam friends list",
            "action": "Float"
        },
        {
            "name": "Terminals",
            "action": "Zone 2"
        },
        {
            "name": "Video calls",
            "action": "Screen 2"
        },
        {
            "name": "Picture in picture",
            "action": "Ignore"
        }
    ]

    Rectangle {
        id: list

        width: 264
        height: parent.height - Metrics.pageMargin
        radius: Metrics.radiusCard
        color: Theme.card
        visible: root.rules.length > 0

        Column {
            x: Metrics.space6
            y: Metrics.space6
            width: parent.width - 2 * Metrics.space6

            Repeater {
                model: root.rules

                ListRow {
                    required property int index
                    required property var modelData

                    width: parent.width
                    text: modelData.name
                    value: modelData.action
                    selected: index === 0
                }
            }
        }

        Button {
            x: Metrics.space12
            anchors.bottom: parent.bottom
            anchors.bottomMargin: Metrics.space12
            text: "New rule"
            icon.name: "plus"
        }
    }

    Column {
        anchors.left: list.right
        anchors.leftMargin: Metrics.space20
        anchors.right: parent.right
        visible: root.rules.length > 0
        spacing: Metrics.gapSection

        SettingSection {
            text: "Window"

            SettingGroup {
                width: parent.width

                SettingRow {
                    text: "Name"

                    TextField {
                        width: 220
                        text: "Steam friends list"
                        Accessible.name: "Name"
                    }
                }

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
                        text: "Friends List"
                        Accessible.name: "Title contains"
                    }
                }
            }
        }

        SettingSection {
            text: "Placement"

            SettingGroup {
                width: parent.width

                SettingRow {
                    text: "Action"

                    Segmented {
                        label: "Action"
                        options: [
                            {
                                "value": "float",
                                "text": "Float"
                            },
                            {
                                "value": "zone",
                                "text": "Zone"
                            },
                            {
                                "value": "screen",
                                "text": "Screen"
                            },
                            {
                                "value": "ignore",
                                "text": "Ignore"
                            }
                        ]
                        value: "float"
                    }
                }

                SettingRow {
                    text: "Restore the position"

                    Switch {
                        checked: true
                        Accessible.name: "Restore the position"
                    }
                }
            }
        }

        Button {
            text: "Delete rule"
            flat: true
        }
    }

    EmptyState {
        anchors.fill: parent
        anchors.bottomMargin: Metrics.pageMargin
        visible: root.rules.length === 0
        iconName: "edit"
        text: "No rules"

        Button {
            text: "New rule"
            highlighted: true
        }
    }

    Dialog {
        anchors.centerIn: parent
        width: 380
        visible: root.variant === "delete"
        dim: false
        closePolicy: Popup.NoAutoClose
        title: "Delete the rule Steam friends list?"

        footer: DialogButtonBox {
            Button {
                text: "Cancel"
                DialogButtonBox.buttonRole: DialogButtonBox.RejectRole
            }

            Button {
                text: "Delete"
                DialogButtonBox.buttonRole: DialogButtonBox.AcceptRole
            }
        }
    }
}
