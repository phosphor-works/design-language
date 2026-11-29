// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design

// The tabs of a column that shows one window at a time. The compositor draws them at the edge of
// the column, so this file is the reference for their look and not a component.
//
// "bar" shows one segment for each window. "chips" shows the title of each window. The current
// tab has the accent color, and a tab whose window needs the user has the danger color. `edge` is
// "left" or "top".
Item {
    id: root

    property string style: "bar"
    property string edge: "left"
    property var tabs: ["Shell.qml", "Firefox", "Afterglow"]
    property int current: 0
    // The tab whose window needs the user, from 0. A value below 0 is no tab.
    property int urgent: -1

    readonly property bool vertical: edge === "left"
    readonly property real thickness: style === "bar" ? 4 : 28
    // The part of the edge of the column that the tabs use.
    property real fraction: 0.5
    readonly property real extent: (vertical ? height : width) * fraction

    Grid {
        id: tabsGrid

        x: root.vertical ? 0 : (root.width - width) / 2
        y: root.vertical ? (root.height - height) / 2 : 0
        columns: root.vertical ? 1 : root.tabs.length
        spacing: Metrics.space4

        Repeater {
            model: root.tabs

            Rectangle {
                id: tab

                required property int index
                required property string modelData
                readonly property bool isCurrent: index === root.current
                readonly property bool isUrgent: index === root.urgent
                readonly property real along: (root.extent - (root.tabs.length - 1) * Metrics.space4) / root.tabs.length

                width: root.vertical ? root.thickness : along
                height: root.vertical ? along : root.thickness
                radius: root.style === "bar" ? root.thickness / 2 : Metrics.radiusInner
                color: isUrgent ? Theme.danger : isCurrent ? Theme.accent : root.style === "bar" ? Theme.tint(Theme.text, 0.35) : Theme.shellSurface
                border.width: root.style === "chips" && !isCurrent && !isUrgent ? Metrics.lineWidth : 0
                border.color: Theme.line

                Text {
                    anchors.centerIn: parent
                    visible: root.style === "chips"
                    width: (root.vertical ? parent.height : parent.width) - 2 * Metrics.space8
                    rotation: root.vertical ? -90 : 0
                    horizontalAlignment: Text.AlignHCenter
                    text: tab.modelData
                    elide: Text.ElideRight
                    color: tab.isCurrent || tab.isUrgent ? Theme.ink : Theme.muted
                    font.family: Metrics.fontUi
                    font.pixelSize: Metrics.textLabel
                    font.weight: Metrics.weightStrong
                }
            }
        }
    }
}
