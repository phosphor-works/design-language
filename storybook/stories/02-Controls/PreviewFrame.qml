// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "Ready"

        PreviewFrame {
            width: 240
            height: 136

            Rectangle {
                anchors.centerIn: parent
                width: 120
                height: 68
                radius: Metrics.radiusControl
                color: Theme.surface
                border.width: 2
                border.color: Theme.accent
            }
        }
    }

    Variant {
        name: "Loading"

        PreviewFrame {
            width: 240
            height: 136
            status: "loading"
        }
    }

    Variant {
        name: "Not available"

        PreviewFrame {
            width: 240
            height: 136
            status: "unavailable"
        }
    }

    Variant {
        name: "Error, with the text of the app"

        PreviewFrame {
            width: 240
            height: 136
            status: "error"
            text: "The shader of this pack did not compile"
        }
    }
}
