// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

// One screen, as the place for a surface of the placement engine. `zones` are the positions of
// the windows, and `count` is the number of windows that the screen has. Put the surface inside:
// it is above the windows. `shade` puts the shade below the surface, for a surface that takes the
// pointer.
Rectangle {
    id: root

    property var zones: PlacementSamples.layout("main").zones
    property int count: zones.length
    // The window that has the focus, from 0. A value below 0 gives no window the focus.
    property int focused: 0
    property bool shade: false
    default property alias overlay: slot.data

    readonly property real gap: Metrics.space8

    implicitWidth: 880
    implicitHeight: 495
    radius: Metrics.radiusControl
    color: Theme.desktop
    border.width: Metrics.lineWidth
    border.color: Theme.line
    clip: true

    Repeater {
        model: Math.min(root.count, root.zones.length)

        Rectangle {
            id: frame

            required property int index
            readonly property var zone: root.zones[index]
            readonly property var sample: PlacementSamples.windows[index % PlacementSamples.windows.length]

            x: Math.round(zone[0] * root.width) + root.gap / 2
            y: Math.round(zone[1] * root.height) + root.gap / 2
            width: Math.round(zone[2] * root.width) - root.gap
            height: Math.round(zone[3] * root.height) - root.gap
            radius: Metrics.radiusControl
            color: Theme.surface
            border.width: index === root.focused ? Metrics.focusWidth : Metrics.lineWidth
            border.color: index === root.focused ? Theme.focus : Theme.line

            Row {
                x: Metrics.space12
                y: Metrics.space10
                spacing: Metrics.space8

                Icon {
                    name: frame.sample.icon
                    size: Metrics.iconSmall
                    color: Theme.muted
                }

                Text {
                    text: frame.sample.title
                    color: Theme.muted
                    font.family: Metrics.fontUi
                    font.pixelSize: Metrics.textLabel
                    font.weight: Metrics.weightStrong
                }
            }
        }
    }

    Rectangle {
        anchors.fill: parent
        radius: parent.radius
        visible: root.shade
        color: Theme.shade
    }

    Item {
        id: slot

        anchors.fill: parent
    }
}
