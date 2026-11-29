// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "The current match and the number of matches"

        FindBar {
            query: "stories"
            count: 12
            index: 3
        }
    }

    Variant {
        name: "No match"

        FindBar {
            query: "zed"
        }
    }

    Variant {
        name: "A regular expression, and a search that runs"

        Column {
            spacing: Metrics.gapLoose

            FindBar {
                query: "stor.*"
                regex: true
                count: 4
                index: 2
            }

            FindBar {
                query: "stories"
                busy: true
            }
        }
    }

    Variant {
        name: "The content changed after the search"

        FindBar {
            query: "stories"
            stale: true
        }
    }

    Variant {
        name: "With no regular expression"

        FindBar {
            regexVisible: false
            query: "stories"
            count: 2
            index: 1
        }
    }
}
