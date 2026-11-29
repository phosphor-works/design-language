// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

Story {
    id: story

    readonly property var releases: [
        {
            "version": "2.1.0",
            "date": "2026-11-20",
            "unseen": true,
            "highlights": ["New: A slider sets the opacity of the background (#161)", "New: The list of layouts has a search", "Changed: The editor opens on the screen of the pointer (#158)", "Fixed: A window keeps its size after a restart (#172)", "Fixed: The settings file is safe when the disk is full"]
        },
        {
            "version": "2.0.3",
            "date": "2026-10-02",
            "highlights": ["Fixed: The shortcut for the next layout works on each screen (#149)"]
        },
        {
            "version": "2.0.2",
            "date": "2025-12-11",
            "highlights": ["Changed: A new window opens in the last zone", "Fixed: The overlay shows on a screen in portrait (#131)"]
        }
    ]

    Variant {
        name: "The kind is at its first highlight. The badge marks a release that is new for the user."

        ReleaseNotes {
            width: 600
            height: 400
            releases: story.releases
        }
    }

    Variant {
        name: "One kind"

        ReleaseNotes {
            width: 600
            height: 300
            releases: story.releases
            kind: "fixed"
        }
    }

    Variant {
        name: "A search in the text and in the versions"

        ReleaseNotes {
            width: 600
            height: 220
            releases: story.releases
            query: "2.0.2"
        }
    }

    Variant {
        name: "No result"

        ReleaseNotes {
            width: 600
            height: 160
            releases: story.releases
            query: "zed"
        }
    }

    Variant {
        name: "Narrow, with no filter, and kinds of its own"

        ReleaseNotes {
            width: 320
            height: 240
            filterVisible: false
            kinds: [
                {
                    "id": "added",
                    "text": "Added"
                },
                {
                    "id": "removed",
                    "text": "Removed"
                }
            ]
            releases: [
                {
                    "version": "0.9.2",
                    "date": "2026-11-20",
                    "highlights": ["Added: Each part of the bar has a largest width", "Removed: The old socket name", "A highlight with no kind"]
                }
            ]
        }
    }

    Variant {
        name: "The app cannot read its release file"

        ReleaseNotes {
            width: 600
            height: 80
            failed: true
        }
    }
}
