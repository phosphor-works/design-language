// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// The window of the Afterglow terminal: the frame of each Phosphor app, the tabs, the panes and
// the surfaces that open on top of them. It is a mockup: the text is fixed and no key runs a
// program.
//
// The tabs are in the title bar, so the terminal gets the full height. With `strip`, the desktop
// draws the title bar and the tabs are a row below it. A tab is a name, or { text, status, value,
// chip, chipTone }.
//
// A surface that the terminal draws in its window is not glass. The compositor puts no blur
// behind it, so the text of the terminal would show through it.
//
// `panes` is "one", "two" or "three", and `pane` is the pane that takes the keys. `overlay` puts
// one surface on top: "palette", "find", "confirm", "link", "title", "paste", "clipboard",
// "select", "menu", "tabmenu", "unicode", "hints" or "mode". `overlayVariant` selects a state of
// that surface.
WindowFrame {
    id: root

    property var tabs: ["shell-design", "build", "logs"]
    property int tab: 0
    property bool strip: false
    property string panes: "one"
    property int pane: 0
    property bool paneTitles: false
    property string overlay
    property string overlayVariant
    // Each line is a list of [color name, text]. An empty line is a gap.
    property var lines: [[["rose", "❯ "], ["text", "cmake --build build"]], [["cyan", "[128/128] "], ["text", "Linking phosphor-storybook"]], [], [["rose", "❯ "], ["text", "ctest --preset standalone"]], [["green", "✓ "], ["muted", "prose"]], [["green", "✓ "], ["muted", "stories-render-dark"]], [["green", "✓ "], ["muted", "stories-render-light"]], [], [["cyan", "100% tests passed"]], [], [["rose", "❯ "]]]

    signal tabPicked(int index)

    readonly property var _tabs: tabs.map(entry => typeof entry === "string" ? ({
                "text": entry
            }) : entry)
    readonly property bool _many: _tabs.length > 1
    readonly property var _boxes: panes === "three" ? [[0, 0, 0.5, 1], [0.5, 0, 0.5, 0.5], [0.5, 0.5, 0.5, 0.5]] : panes === "two" ? [[0, 0, 0.5, 1], [0.5, 0, 0.5, 1]] : [[0, 0, 1, 1]]
    readonly property var _paneNames: [
        {
            "title": "nvim",
            "status": ""
        },
        {
            "title": "cmake",
            "status": "working"
        },
        {
            "title": "prod-db",
            "status": "blocked",
            "chip": "ssh",
            "chipTone": "warning"
        }
    ]
    readonly property var _links: [[["rose", "❯ "], ["text", "gh pr list"]], [["muted", "#32  "], ["cyan", "github.com/phosphor-works/phosphor-components/pull/32", "A"]], [["muted", "#41  "], ["cyan", "github.com/phosphor-works/phosphor-shell-libs/pull/41", "S"]], [["muted", "docs "], ["cyan", "phosphor-works.org/afterglow", "D"]], [], [["rose", "❯ "]]]
    readonly property var commands: [
        {
            "text": "New tab",
            "icon": "tabNew",
            "keys": ["Ctrl", "Shift", "T"]
        },
        {
            "text": "Split to the right",
            "icon": "paneRight",
            "keys": ["Ctrl", "Shift", "D"]
        },
        {
            "text": "Split down",
            "icon": "paneDown",
            "keys": ["Ctrl", "Shift", "E"]
        },
        {
            "text": "Find",
            "icon": "search",
            "keys": ["Ctrl", "Shift", "F"]
        },
        {
            "text": "Change the name of the tab",
            "icon": "edit"
        },
        {
            "text": "Open the settings file",
            "icon": "file",
            "keys": ["Ctrl", "Shift", ","]
        },
        {
            "text": "Deploy to staging",
            "icon": "script",
            "detail": "Script"
        },
        {
            "text": "Split with the same width",
            "icon": "equalize"
        }
    ]

    implicitWidth: 560
    implicitHeight: 340
    icon: "terminal"
    title: strip ? "Afterglow" : _many ? "" : _tabs[0].text
    tools: [
        IconButton {
            visible: !root._many
            iconName: "plus"
            text: "New tab"
        }
    ]

    // With more than one tab, the tabs replace the title.
    TabStrip {
        parent: root
        x: Metrics.padCard + Metrics.iconSmall + Metrics.iconGap
        y: (root.titleHeight - height) / 2 + root.border.width
        visible: root._many && !root.strip
        width: root.width - x - 116
        model: root._tabs
        current: root.tab
        onPicked: index => root.tabPicked(index)
    }

    // The desktop draws the title bar, so the tabs are a row of the window.
    Rectangle {
        id: stripRow

        width: parent.width
        height: visible ? Metrics.controlHeight + Metrics.space8 : 0
        visible: root.strip && root._many
        color: Theme.sidebar

        TabStrip {
            x: Metrics.space8
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width - 2 * Metrics.space8
            model: root._tabs
            current: root.tab
            onPicked: index => root.tabPicked(index)
        }
    }

    Item {
        id: area

        y: stripRow.height
        width: parent.width
        height: parent.height - y

        Repeater {
            model: root._boxes

            TerminalPane {
                required property int index
                required property var modelData

                x: Math.round(modelData[0] * area.width)
                y: Math.round(modelData[1] * area.height)
                width: Math.round(modelData[2] * area.width) - (modelData[0] + modelData[2] < 1 ? 1 : 0)
                height: Math.round(modelData[3] * area.height) - (modelData[1] + modelData[3] < 1 ? 1 : 0)
                lines: root.overlay === "hints" ? root._links : index === 0 ? root.lines : root.lines.slice(3)
                hints: root.overlay === "hints"
                active: index === root.pane && root.focused
                title: root.paneTitles && root._boxes.length > 1 ? root._paneNames[index].title : ""
                status: root._paneNames[index].status
                chip: root._paneNames[index].chip ?? ""
                chipTone: root._paneNames[index].chipTone ?? "neutral"
            }
        }

        // The line between two panes is the space that the panes leave.
        Rectangle {
            anchors.fill: parent
            z: -1
            color: Theme.line
        }

        // The mode of the keys, at the bottom right. It names the mode and shows the keys that the
        // user pressed. The list of shortcuts has the keys of each mode.
        Osd {
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: Metrics.space12
            visible: root.overlay === "mode"
            color: Theme.card
            iconName: "keyboard"
            text: root.overlayVariant === "copy" ? "Copy" : root.overlayVariant === "panes" ? "Panes" : "Resize"

            trailing: Row {
                spacing: Metrics.space4

                Repeater {
                    model: root.overlayVariant === "" ? ["Ctrl", "Space"] : []

                    Keycap {
                        required property string modelData

                        text: modelData
                    }
                }
            }
        }

        // The state that a script gives, at the bottom left.
        Osd {
            anchors.left: parent.left
            anchors.bottom: parent.bottom
            anchors.margins: Metrics.space12
            visible: root.overlay === "mode" && root.overlayVariant === ""
            color: Theme.card
            text: "deploy"

            trailing: Chip {
                text: "3 of 5"
            }
        }

        // The field for a character that the user gives by its number.
        Surface {
            x: Metrics.padCard + 20
            y: 46
            visible: root.overlay === "unicode"
            color: Theme.card
            padding: Metrics.space8
            radius: Metrics.radiusControl

            Row {
                spacing: Metrics.space10

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    text: "U+2318"
                    color: Theme.text
                    font.family: Metrics.fontMono
                    font.pixelSize: Metrics.textRow
                }

                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    text: "⌘"
                    color: Theme.focus
                    font.pixelSize: Metrics.textHeading
                }
            }
        }

        FindBar {
            anchors.right: parent.right
            anchors.rightMargin: Metrics.space8
            y: Metrics.space8
            visible: root.overlay === "find"
            width: Math.min(460, parent.width - 2 * Metrics.space8)
            query: root.overlayVariant === "empty" ? "" : root.overlayVariant === "none" ? "zed" : "stories"
            count: root.overlayVariant === "none" || root.overlayVariant === "stale" ? 0 : 2
            index: 1
            busy: root.overlayVariant === "busy"
            stale: root.overlayVariant === "stale"
            regex: root.overlayVariant === "regex"
        }

        // The menu of a pane. It has the actions for the text below the pointer. Each other action
        // is in the list of commands.
        Surface {
            x: 150
            y: 60
            visible: root.overlay === "menu" || root.overlay === "tabmenu"
            color: Theme.card
            padding: Metrics.space4
            radius: Metrics.radiusControl + Metrics.space4

            Column {
                width: 250

                Repeater {
                    model: root.overlay === "tabmenu" ? [
                        {
                            "text": "Change the name"
                        },
                        {
                            "text": "Move to a new window"
                        },
                        {
                            "line": true
                        },
                        {
                            "text": "Close",
                            "keys": ["Ctrl", "Shift", "W"]
                        },
                        {
                            "text": "Close the other tabs"
                        },
                        {
                            "text": "Close the tabs to the right",
                            "off": true
                        }
                    ] : (root.overlayVariant === "link" ? [
                            {
                                "text": "Open the link"
                            },
                            {
                                "text": "Copy the address"
                            },
                            {
                                "line": true
                            }
                        ] : []).concat([
                        {
                            "text": "Copy",
                            "keys": ["Ctrl", "Shift", "C"],
                            "off": root.overlayVariant !== "selection"
                        },
                        {
                            "text": "Paste",
                            "keys": ["Ctrl", "Shift", "V"]
                        },
                        {
                            "text": "Find",
                            "keys": ["Ctrl", "Shift", "F"]
                        },
                        {
                            "line": true
                        },
                        {
                            "text": "Split to the right",
                            "keys": ["Ctrl", "Shift", "D"]
                        },
                        {
                            "text": "Split down",
                            "keys": ["Ctrl", "Shift", "E"]
                        },
                        {
                            "text": "Close the pane",
                            "off": root.panes === "one"
                        },
                        {
                            "line": true
                        },
                        {
                            "text": "Commands",
                            "keys": ["Ctrl", "Shift", "P"]
                        }
                    ])

                    Column {
                        id: entry

                        required property var modelData

                        width: parent.width

                        MenuSeparator {
                            width: parent.width
                            visible: entry.modelData.line === true
                        }

                        MenuItem {
                            width: parent.width
                            visible: entry.modelData.line !== true
                            enabled: entry.modelData.off !== true
                            text: entry.modelData.text ?? ""

                            Row {
                                anchors.right: parent.right
                                anchors.rightMargin: Metrics.space8
                                anchors.verticalCenter: parent.verticalCenter
                                spacing: Metrics.space4
                                opacity: parent.enabled ? 1 : Theme.disabled

                                Repeater {
                                    model: entry.modelData.keys ?? []

                                    Keycap {
                                        required property string modelData

                                        text: modelData
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        // The shade is below a surface that takes the keys.
        Rectangle {
            anchors.fill: parent
            visible: ["palette", "select", "confirm", "link", "title", "paste", "clipboard"].includes(root.overlay)
            color: Theme.shade
        }

        // The list of commands, and the list from which a script lets the user select. They are
        // the same surface as the launcher of the shell.
        Surface {
            anchors.horizontalCenter: parent.horizontalCenter
            y: Math.round(parent.height * 0.1)
            visible: root.overlay === "palette" || root.overlay === "select"
            color: Theme.card
            width: Math.min(520, parent.width - 2 * Metrics.space16)
            height: list.implicitHeight + 2 * padding

            Palette {
                id: list

                width: parent.width
                height: implicitHeight
                rows: 6
                placeholderText: root.overlay === "select" ? "Session" : "Command"
                query: root.overlayVariant === "search" ? "split" : root.overlayVariant === "none" ? "zed" : ""
                current: root.overlayVariant === "search" ? 1 : 0
                model: root.overlay === "select" ? [
                    {
                        "text": "prod-db",
                        "icon": "cloud",
                        "detail": "ssh"
                    },
                    {
                        "text": "staging",
                        "icon": "cloud",
                        "detail": "ssh"
                    },
                    {
                        "text": "local",
                        "icon": "terminal"
                    }
                ] : root.commands.filter(command => command.text.toLowerCase().includes(query.toLowerCase()))
            }
        }

        PzDialog {
            anchors.horizontalCenter: parent.horizontalCenter
            y: Math.round(parent.height * 0.14)
            visible: ["confirm", "link", "title", "paste", "clipboard"].includes(root.overlay)
            width: Math.min(440, parent.width - 2 * Metrics.space16)
            title: ({
                    "confirm": "Close 2 tabs?",
                    "link": "Open this link?",
                    "title": "Name of the tab",
                    "paste": "Paste 3 lines?",
                    "clipboard": "Let nvim read the clipboard?"
                })[root.overlay] ?? ""
            acceptText: ({
                    "confirm": "Close",
                    "link": "Open",
                    "title": "Save",
                    "paste": "Paste",
                    "clipboard": "Deny"
                })[root.overlay] ?? ""
            cancelText: root.overlay === "clipboard" ? "Allow one time" : "Cancel"

            extra: Button {
                visible: root.overlay === "clipboard"
                flat: true
                text: "Allow always"
            }

            Column {
                width: parent.width
                spacing: Metrics.space12

                Text {
                    width: parent.width
                    visible: text !== ""
                    text: ({
                            "confirm": "cmake and ssh run in them. They stop when the tabs close.",
                            "link": "The link opens with the app for mailto.",
                            "paste": "The program does not expect a paste, so each line runs when it arrives."
                        })[root.overlay] ?? ""
                    wrapMode: Text.Wrap
                    color: Theme.muted
                    font.family: Metrics.fontUi
                    font.pixelSize: Metrics.textBody
                    font.weight: Metrics.weightBody
                    lineHeight: Metrics.lineBody
                    lineHeightMode: Text.FixedHeight
                }

                TextField {
                    width: parent.width
                    visible: root.overlay === "title"
                    text: "build"
                    Accessible.name: "Name of the tab"
                }

                // The text that the paste holds, or the target of the link.
                Rectangle {
                    width: parent.width
                    height: preview.height + 2 * Metrics.space10
                    visible: root.overlay === "paste" || root.overlay === "link"
                    radius: Metrics.radiusControl
                    color: Theme.field

                    Text {
                        id: preview

                        x: Metrics.space12
                        y: Metrics.space10
                        width: parent.width - 2 * Metrics.space12
                        text: root.overlay === "link" ? "mailto:team@phosphor-works.org" : "cd build\nrm -rf CMakeCache.txt\ncmake .."
                        wrapMode: Text.WrapAnywhere
                        color: Theme.text
                        font.family: Metrics.fontMono
                        font.pixelSize: Metrics.textLabel
                        lineHeight: Metrics.lineBody
                        lineHeightMode: Text.FixedHeight
                    }
                }
            }
        }
    }
}
