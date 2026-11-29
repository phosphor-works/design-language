// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// The frame of a dialog in the settings mockup: a title, the content and the buttons. `extra` is
// for one action at the left of the buttons.
Rectangle {
    id: root

    property string title
    property string acceptText: "OK"
    property string cancelText: "Cancel"
    property alias extra: extraSlot.data
    default property alias content: body.data

    width: 520
    height: column.height + 2 * Metrics.space20
    radius: Metrics.radiusSurface
    color: Theme.surface
    border.width: Metrics.lineWidth
    border.color: Theme.line

    Column {
        id: column

        x: Metrics.space20
        y: Metrics.space20
        width: parent.width - 2 * Metrics.space20
        spacing: Metrics.gapLoose

        Text {
            width: parent.width
            elide: Text.ElideRight
            text: root.title
            color: Theme.text
            font.family: Metrics.fontUi
            font.pixelSize: Metrics.textHeading
            font.weight: Metrics.weightStrong
        }

        Column {
            id: body

            width: parent.width
            spacing: Metrics.space12
        }

        Item {
            width: parent.width
            height: accept.height

            Row {
                id: extraSlot

                anchors.verticalCenter: parent.verticalCenter
            }

            Row {
                anchors.right: parent.right
                spacing: Metrics.gap

                Button {
                    visible: root.cancelText !== ""
                    flat: true
                    text: root.cancelText
                }

                Button {
                    id: accept

                    highlighted: true
                    text: root.acceptText
                }
            }
        }
    }
}
