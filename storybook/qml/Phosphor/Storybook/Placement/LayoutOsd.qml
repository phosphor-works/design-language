// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design

// The answer to a change of layout: the picture of the layout and its name. The picture shows
// the kind of the layout, so the display has no label for the kind.
//
// A lock before the name shows a layout that the user cannot change. An open lock shows the layout
// that the user unlocked. `axis` is for the strip of a scrolling screen.
Osd {
    id: root

    property var zones: []
    property bool numbers: true
    property string axis
    property real ratio: 16 / 9
    // "locked" or "unlocked". No text shows no lock.
    property string lock

    iconName: lock === "locked" ? "lock" : lock === "unlocked" ? "unlock" : ""

    Rectangle {
        width: 232
        height: Math.round(width / root.ratio)
        radius: Metrics.radiusControl
        color: Theme.desktop

        LayoutPreview {
            anchors.fill: parent
            anchors.margins: Metrics.space2
            windowColor: Theme.field
            windows: PlacementSamples.preview(root.zones, [], root.numbers)
            axis: root.axis
        }

        // A strip with no window. The arrows show the direction of the strip.
        Icon {
            anchors.centerIn: parent
            visible: root.zones.length === 0
            name: "scrolling"
            size: Metrics.iconLarge
            color: Theme.muted
            opacity: 0.5
        }
    }
}
