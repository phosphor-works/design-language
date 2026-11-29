// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Shell

Story {
    Variant {
        name: "No text: the pinned apps, then the windows of the workspace"

        PanelFrame {
            LauncherPanel {}
        }
    }

    Variant {
        name: "A query, with the second match current"

        PanelFrame {
            LauncherPanel {
                query: "f"
                index: 1
            }
        }
    }

    Variant {
        name: "No match"

        PanelFrame {
            LauncherPanel {
                query: "zed"
            }
        }
    }

    Variant {
        name: "One list for apps, windows and actions. The kind is at the right."

        PanelFrame {
            LauncherPanel {
                query: "fl"
            }
        }
    }

    Variant {
        name: "No pinned app and no window: the field only"

        PanelFrame {
            LauncherPanel {
                pinned: []
                windows: []
            }
        }
    }
}
