// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "An area for files, with a button for a user who does not drag"

        DropZone {
            width: 420
            text: "Drop a shader pack"

            Button {
                text: "Browse"
            }
        }
    }
}
