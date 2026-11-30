// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Templates as T
import Phosphor.Design

// The panel of one app: its windows as pictures, and the actions of the app. It opens from the
// icon of the app, in the bar or in the dock.
//
// `app` is { name, icon, titles, pinned }. An app that is not pinned has Pin in the place of Unpin.
Column {
    id: root

    property var app: null

    padding: Metrics.pad
    topPadding: Metrics.space8
    spacing: Metrics.gap

    Row {
        spacing: Metrics.gap

        Repeater {
            model: root.app ? root.app.titles ?? [] : []

            WindowThumb {
                required property string modelData
                required property int index

                width: 150
                height: Math.round(width * 0.62) + Metrics.lineRow + Metrics.space8
                text: modelData
                iconName: root.app.icon ?? ""
                down: index === 0
            }
        }
    }

    Row {
        spacing: Metrics.space4

        Repeater {
            model: [["plus", "New window"], ["pin", root.app && root.app.pinned === false ? "Pin" : "Unpin"], ["close", "Quit"]]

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
