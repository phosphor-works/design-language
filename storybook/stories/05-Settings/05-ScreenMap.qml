// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

Story {
    Variant {
        name: "The map shows the layout of each screen. The rows below are for the selected screen."

        PlasmaZonesSettings {
            page: "screens"
        }
    }
}
