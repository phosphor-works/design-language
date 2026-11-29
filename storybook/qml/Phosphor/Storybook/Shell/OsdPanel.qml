// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design

// The on-screen display for a key that changes a level: volume, brightness. It opens from the
// status chip of the bar and closes again. The icon names the level, the meter shows it and the
// number gives its value.
//
// A key that turns something on or off has no level. Set `text` to its name, and `on` shows its
// state: the microphone, Caps Lock.
Row {
    id: root

    property string icon: "volume"
    property real value: 0.62
    property string text
    property bool on: true

    width: 240
    height: implicitHeight
    padding: Metrics.pad
    topPadding: Metrics.space8
    spacing: Metrics.gapLoose

    Icon {
        id: glyph

        anchors.verticalCenter: parent.verticalCenter
        name: root.icon
    }

    Text {
        anchors.verticalCenter: parent.verticalCenter
        visible: root.text !== ""
        width: root.width - 2 * Metrics.pad - glyph.width - state.width - 2 * root.spacing
        text: root.text
        color: Theme.text
        font.family: Metrics.fontUi
        font.pixelSize: Metrics.textBody
        font.weight: Metrics.weightStrong
    }

    Chip {
        id: state

        anchors.verticalCenter: parent.verticalCenter
        visible: root.text !== ""
        text: root.on ? "On" : "Off"
        tone: root.on ? "accent" : "neutral"
    }

    Meter {
        visible: root.text === ""
        anchors.verticalCenter: parent.verticalCenter
        width: root.width - 2 * Metrics.pad - glyph.width - number.width - 2 * root.spacing
        value: root.value
    }

    Text {
        id: number

        anchors.verticalCenter: parent.verticalCenter
        visible: root.text === ""
        width: 26
        horizontalAlignment: Text.AlignRight
        text: Math.round(root.value * 100)
        color: Theme.text
        font.family: Metrics.fontMono
        font.pixelSize: Metrics.textLabel
    }
}
