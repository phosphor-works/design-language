// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Templates as T
import Phosphor.Design

// The bar of the shell with its widgets, for a story that shows one state of the bar.
//
// `edge` is the edge of the screen: at the bottom, a panel opens above the bar. `panel` opens the
// quick settings. `app` is the name of the app that has the focus, and it shows in a chip of its
// own. A bar that is not wide hides the names and keeps the icons. When the widgets do not fit,
// the last widgets go into one chip, and that chip opens them as a panel.
//
// `apps` is the widget for the apps: the apps that the user pinned and the apps that run, in one
// row of icons. An app is { icon, name, running, focused, attention, windows }. The icon of a
// real app has its own colors, so the row does not tint it. `sample` is the kind of
// AppIconSample, and `image` is the file of an icon. An icon with no dot is a pinned app that does
// not run. The row does not make it dim, because a dark icon on a dark bar then goes away. A dot
// is an app that runs. The accent pill is the app that has
// the focus, and the badge is an app that needs the user. `appOpen` is the app whose windows the
// drawer shows. `appsCenter` puts the widget in the center of the bar, and the clock at the left.
Item {
    id: root

    property string edge: "top"
    property bool panel: false
    property string app
    property string appIcon: "terminal"
    // The widgets of the right part that the bar has no space for.
    property var hidden: []
    property var apps: []
    property string appOpen
    property bool appsCenter: false
    property Item _appItem: null
    readonly property var _openApp: apps.find(app => app.name === appOpen) ?? null

    // Below this width, the bar hides the names of the app and of the track.
    readonly property bool narrow: width < 760
    readonly property var widgets: [
        {
            "id": "media",
            "icons": ["music"],
            "text": "Media"
        },
        {
            "id": "tray",
            "icons": ["tray"],
            "text": "Background apps"
        },
        {
            "id": "numbers",
            "icons": ["chip"],
            "text": "System numbers"
        },
        {
            "id": "status",
            "icons": ["wifi", "volume", "battery"],
            "text": "Quick settings"
        },
        {
            "id": "bell",
            "icons": ["bell"],
            "text": "Notifications"
        },
        {
            "id": "power",
            "icons": ["power"],
            "text": "Power"
        }
    ]

    implicitWidth: 900
    implicitHeight: panel ? 420 : appOpen !== "" ? 250 : Metrics.barHeight + 20

    // The row of the apps. It is in the left part of the bar, or in the center.
    Component {
        id: appsRow

        Row {
            spacing: Metrics.space2

            Repeater {
                model: root.apps

                Item {
                    id: app

                    required property var modelData
                    readonly property bool isOpen: modelData.name === root.appOpen

                    readonly property bool colored: modelData.sample !== undefined || modelData.image !== undefined

                    width: 36
                    height: 32
                    onIsOpenChanged: if (isOpen)
                        root._appItem = app
                    Component.onCompleted: if (isOpen)
                        root._appItem = app

                    Accessible.role: Accessible.Button
                    Accessible.name: modelData.name

                    // The app that has the focus has the pill of the current item.
                    Rectangle {
                        anchors.fill: parent
                        radius: height / 2
                        color: app.modelData.focused === true || app.isOpen ? Theme.selected : "transparent"
                    }

                    Icon {
                        anchors.centerIn: parent
                        anchors.verticalCenterOffset: app.modelData.running === true ? -2 : 0
                        visible: !app.colored
                        name: app.modelData.icon
                        size: Metrics.iconSize
                        color: app.modelData.focused === true || app.isOpen ? Theme.accent : app.modelData.running === true ? Theme.text : Theme.muted
                        opacity: app.modelData.running === true ? 1 : 0.7
                    }

                    // The icon of the app, with its own colors and at its full strength.
                    Item {
                        anchors.centerIn: parent
                        anchors.verticalCenterOffset: app.modelData.running === true ? -2 : 0
                        visible: app.colored
                        width: 22
                        height: 22

                        AppIconSample {
                            anchors.fill: parent
                            visible: app.modelData.sample !== undefined
                            kind: app.modelData.sample ?? "browser"
                            size: parent.width
                        }

                        Image {
                            anchors.fill: parent
                            visible: app.modelData.image !== undefined
                            source: app.modelData.image ?? ""
                            sourceSize.width: 96
                            sourceSize.height: 96
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                            mipmap: true
                        }
                    }

                    // An app that runs has a dot. An app with more windows has a wider dot.
                    Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: 2
                        visible: app.modelData.running === true
                        width: (app.modelData.windows ?? 1) > 1 ? 10 : 4
                        height: 3
                        radius: height / 2
                        color: app.modelData.focused === true ? Theme.accent : Theme.muted
                    }

                    Badge {
                        anchors.right: parent.right
                        anchors.rightMargin: 3
                        y: 3
                        visible: app.modelData.attention === true
                    }
                }
            }
        }
    }

    ShellBody {
        id: body

        anchors.fill: parent
        edge: root.edge
        open: root.panel || root.appOpen !== ""
        source: root.appOpen !== "" && root._appItem ? root._appItem : root.hidden.length > 0 ? moreChip : statusChip.item
        contentWidth: content.width
        contentHeight: content.implicitHeight

        barContent: [
            Row {
                x: Metrics.space8
                height: parent.height
                spacing: Metrics.space4

                BarChip {
                    anchors.verticalCenter: parent.verticalCenter
                    text: "Launcher"

                    Icon {
                        anchors.verticalCenter: parent.verticalCenter
                        name: "phosphor"
                        size: Metrics.iconLarge - 2
                        color: Theme.cyan
                    }
                }

                WorkspaceStrip {
                    anchors.verticalCenter: parent.verticalCenter
                    count: 4
                    occupied: [0, 1, 3]
                }

                // With the apps in the center, the clock is in the left part.
                BarChip {
                    anchors.verticalCenter: parent.verticalCenter
                    visible: root.appsCenter
                    text: "Calendar"
                    label: "10:24"
                }

                Loader {
                    anchors.verticalCenter: parent.verticalCenter
                    active: root.apps.length > 0 && !root.appsCenter
                    visible: active
                    sourceComponent: appsRow
                }

                // The app that has the focus: its icon, and its name when the bar has space.
                BarChip {
                    anchors.verticalCenter: parent.verticalCenter
                    visible: root.app !== ""
                    text: root.app
                    icons: [root.appIcon]
                    label: root.narrow ? "" : root.app
                }
            },
            BarChip {
                anchors.centerIn: parent
                visible: !root.appsCenter
                text: "Calendar"
                label: "10:24"
            },
            Loader {
                anchors.centerIn: parent
                active: root.appsCenter
                sourceComponent: appsRow
            },
            Row {
                anchors.right: parent.right
                anchors.rightMargin: Metrics.space8
                height: parent.height
                spacing: Metrics.space4

                Repeater {
                    model: root.widgets.filter(widget => !root.hidden.includes(widget.id) && widget.id !== "status")

                    BarChip {
                        required property var modelData

                        anchors.verticalCenter: parent.verticalCenter
                        text: modelData.text
                        icons: modelData.icons
                    }
                }

                Loader {
                    id: statusChip

                    anchors.verticalCenter: parent.verticalCenter
                    active: !root.hidden.includes("status")

                    sourceComponent: BarChip {
                        text: "Quick settings"
                        icons: ["wifi", "volume", "battery"]
                        active: root.panel && root.hidden.length === 0
                    }
                }

                // The widgets that do not fit.
                BarChip {
                    id: moreChip

                    anchors.verticalCenter: parent.verticalCenter
                    visible: root.hidden.length > 0
                    text: "More widgets"
                    icons: ["more"]
                    active: root.panel
                }
            }
        ]

        Item {
            id: content

            width: root.appOpen !== "" ? windows.width : root.hidden.length > 0 ? rest.width : quick.width
            implicitHeight: root.appOpen !== "" ? windows.height : root.hidden.length > 0 ? rest.height : quick.implicitHeight

            QuickPanel {
                id: quick

                visible: root.hidden.length === 0 && root.appOpen === ""
            }

            // The windows of one app, and the actions of the app.
            Column {
                id: windows

                visible: root.appOpen !== ""
                padding: Metrics.pad
                topPadding: Metrics.space8
                spacing: Metrics.gap

                Row {
                    spacing: Metrics.gap

                    Repeater {
                        model: root._openApp ? root._openApp.titles ?? [] : []

                        WindowThumb {
                            required property string modelData
                            required property int index

                            width: 150
                            height: Math.round(width * 0.62) + Metrics.lineRow + Metrics.space8
                            text: modelData
                            iconName: root._openApp.icon
                            down: index === 0
                        }
                    }
                }

                Row {
                    spacing: Metrics.space4

                    Repeater {
                        model: [["plus", "New window"], ["pin", root._openApp && root._openApp.pinned === false ? "Pin" : "Unpin"], ["close", "Quit"]]

                        T.AbstractButton {
                            id: act

                            required property var modelData

                            implicitHeight: Metrics.controlHeight
                            implicitWidth: label.implicitWidth + Metrics.iconSmall + Metrics.space8 + 2 * Metrics.space10
                            hoverEnabled: true

                            Accessible.name: modelData[1]

                            background: Rectangle {
                                radius: Metrics.radiusControl
                                color: act.hovered ? Theme.hover : "transparent"
                            }

                            contentItem: Item {
                                Icon {
                                    id: glyph

                                    x: Metrics.space10
                                    anchors.verticalCenter: parent.verticalCenter
                                    name: act.modelData[0]
                                    size: Metrics.iconSmall
                                    color: Theme.muted
                                }

                                Text {
                                    id: label

                                    anchors.left: glyph.right
                                    anchors.leftMargin: Metrics.space8
                                    anchors.verticalCenter: parent.verticalCenter
                                    text: act.modelData[1]
                                    color: Theme.text
                                    font.family: Metrics.fontUi
                                    font.pixelSize: Metrics.textBody
                                    font.weight: Metrics.weightStrong
                                }
                            }
                        }
                    }
                }
            }

            // The hidden widgets, each with its name.
            Column {
                id: rest

                visible: root.hidden.length > 0 && root.appOpen === ""
                width: 240
                padding: Metrics.space8

                Repeater {
                    model: root.widgets.filter(widget => root.hidden.includes(widget.id))

                    ListRow {
                        required property var modelData

                        width: rest.width - 2 * Metrics.space8
                        icon: modelData.icons[0]
                        text: modelData.text
                    }
                }
            }
        }
    }
}
