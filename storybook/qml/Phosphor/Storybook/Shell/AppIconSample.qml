// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design

// An icon of an app, for a mockup. A real app has an icon with its own colors and its own shape,
// not a line drawing in the color of the interface. These samples have that look, and they are
// the icons of no real app. `kind` selects one: "terminal", "browser", "files", "chat", "music"
// or "editor".
//
// The colors are the colors of the icon. They are not states of the interface.
Item {
    id: root

    property string kind: "browser"
    property real size: 24

    readonly property var _looks: ({
            "terminal": ["#2f3547", "#141821", "#7ee787", "terminal", 0.26],
            "browser": ["#ff8a3d", "#8b3dff", "#ffffff", "globe", 0.5],
            "files": ["#5aa9ff", "#2a6fdb", "#ffffff", "folder", 0.26],
            "chat": ["#3ddc84", "#12a15a", "#ffffff", "chat", 0.34],
            "music": ["#ff5d8f", "#d81b60", "#ffffff", "music", 0.5],
            "editor": ["#ffd166", "#f29d38", "#3a2a00", "edit", 0.22]
        })
    readonly property var _look: _looks[kind] ?? _looks.browser

    implicitWidth: size
    implicitHeight: size

    Rectangle {
        anchors.fill: parent
        radius: root.size * root._look[4]

        gradient: Gradient {
            GradientStop {
                position: 0
                color: root._look[0]
            }

            GradientStop {
                position: 1
                color: root._look[1]
            }
        }
    }

    Icon {
        anchors.centerIn: parent
        name: root._look[3]
        size: root.size * 0.62
        color: root._look[2]
    }
}
