// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// The canvas for a template of a scrolling strip. The frame is the screen, and the columns start
// at its left edge. A strip that is wider than the screen continues past the frame: position
// shows which columns are on the screen at the start.
//
// A column is { w, tabbed }, with the width as a share of the screen. The number in a column is
// its width. The icon in its corner shows how it holds its windows: one above the other, or as
// tabs.
Item {
    id: root

    property var columns: []
    property int selected: -1

    signal picked(int index)
    signal changed(var columns)

    readonly property real gap: Metrics.space8
    readonly property rect frame: Qt.rect(Metrics.space20, (height - _frameHeight) / 2 + 24, _frameWidth, _frameHeight)
    readonly property real _frameWidth: Math.round(width * 0.62)
    readonly property real _frameHeight: Math.round(_frameWidth * 9 / 16)
    readonly property var _starts: {
        const starts = [];
        let at = 0;
        for (const column of columns) {
            starts.push(at);
            at += column.w;
        }
        return starts;
    }

    function _set(index, change) {
        const next = columns.slice();
        next[index] = Object.assign({}, next[index], change);
        changed(next);
    }

    function _move(index, by) {
        const to = index + by;
        if (to < 0 || to >= columns.length)
            return;
        const next = columns.slice();
        const column = next.splice(index, 1)[0];
        next.splice(to, 0, column);
        changed(next);
        picked(to);
    }

    function _act(index, id) {
        if (id === "start")
            _move(index, -1);
        else if (id === "end")
            _move(index, 1);
        else if (id === "mode")
            _set(index, {
                "tabbed": !columns[index].tabbed
            });
        else if (id === "remove") {
            changed(columns.filter((column, at) => at !== index));
            picked(-1);
        }
    }

    TapHandler {
        onTapped: root.picked(-1)
    }

    // The screen.
    Rectangle {
        x: root.frame.x
        y: root.frame.y
        width: root.frame.width
        height: root.frame.height
        radius: Metrics.radiusControl
        color: Theme.tint(Theme.surface, 0.35)
        border.width: Metrics.lineWidth
        border.color: Theme.tint(Theme.text, 0.4)
    }

    Icon {
        x: root.frame.x + Metrics.space4
        y: root.frame.y - height - Metrics.space6
        name: "screen"
        size: Metrics.iconSmall
        color: Theme.muted
    }

    Loader {
        x: root.frame.x
        y: root.frame.y
        width: root.frame.width
        height: root.frame.height
        active: root.columns.length === 0

        sourceComponent: EmptyState {
            iconName: "scrolling"
            text: "No columns"

            Button {
                text: "Add a column"
                icon.name: "plus"
            }
        }
    }

    Repeater {
        model: root.columns.length

        ZoneFrame {
            id: column

            required property int index
            readonly property var entry: root.columns[index] ?? ({})
            readonly property bool picked: index === root.selected
            // A column that starts past the edge of the screen is not on the screen at the start.
            readonly property bool later: root._starts[index] >= 0.999

            x: root.frame.x + Math.round(root._starts[index] * root.frame.width) + root.gap / 2
            y: root.frame.y + root.gap / 2
            width: Math.round(entry.w * root.frame.width) - root.gap
            height: root.frame.height - root.gap
            label: Math.round(entry.w * 100) + " %"
            active: picked
            opacity: later ? 0.5 : 1

            TapHandler {
                onTapped: root.picked(column.index)
            }

            Icon {
                x: Metrics.space12
                y: Metrics.space12
                name: column.entry.tabbed ? "tabs" : "layers"
                size: Metrics.iconSmall
                color: column.picked ? Theme.accent : Theme.muted
            }

            // The divider after the column. It changes the width of this column only.
            Loader {
                anchors.left: parent.right
                anchors.leftMargin: -width / 2 + root.gap / 2
                anchors.verticalCenter: parent.verticalCenter
                active: column.picked

                sourceComponent: SplitHandle {
                    label: "Width of column " + (column.index + 1)
                    onMoved: delta => root._set(column.index, {
                            "w": Math.max(0.1, Math.min(1, column.entry.w + delta / root.frame.width))
                        })
                    onNudged: direction => root._set(column.index, {
                            "w": Math.max(0.1, Math.min(1, column.entry.w + direction * 0.01))
                        })
                }
            }

            Loader {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: Metrics.space12
                active: column.picked

                sourceComponent: ZoneTools {
                    tools: [
                        {
                            "id": "start",
                            "icon": "chevronLeft",
                            "text": "Move toward the start"
                        },
                        {
                            "id": "end",
                            "icon": "chevronRight",
                            "text": "Move toward the end"
                        },
                        {
                            "line": true
                        },
                        {
                            "id": "mode",
                            "icon": column.entry.tabbed ? "layers" : "tabs",
                            "text": column.entry.tabbed ? "Put the windows one above the other" : "Show the windows as tabs"
                        },
                        {
                            "id": "remove",
                            "icon": "trash",
                            "text": "Remove the column"
                        }
                    ]
                    onPicked: id => root._act(column.index, id)
                }
            }
        }
    }
}
