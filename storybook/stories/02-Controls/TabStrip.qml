// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

Story {
    id: story

    readonly property var tabs: [
        {
            "text": "shell"
        },
        {
            "text": "build",
            "status": "working",
            "value": 0.6
        },
        {
            "text": "deploy",
            "status": "blocked",
            "chip": "ssh",
            "chipTone": "warning"
        },
        {
            "text": "tests",
            "status": "done"
        }
    ]

    Variant {
        name: "Tabs with the state of their task"
        surface: true

        TabStrip {
            width: 640
            model: story.tabs
            onPicked: index => current = index
        }
    }

    Variant {
        name: "The tabs do not fit: the row scrolls to the current tab"
        surface: true

        TabStrip {
            width: 420
            current: 4
            model: ["one", "two", "three", "four", "five", "six"].map(name => ({
                        "text": name
                    }))
            onPicked: index => current = index
        }
    }

    Variant {
        name: "One tab: current, with a task that failed, with a session as root"
        surface: true

        Row {
            spacing: Metrics.gap

            WindowTab {
                text: "shell"
                current: true
            }

            WindowTab {
                text: "tests"
                status: "failed"
            }

            WindowTab {
                text: "system"
                chip: "root"
                chipTone: "danger"
            }
        }
    }

    Variant {
        name: "The states of a task: working, a known part, waiting for the user, done, failed"

        Row {
            spacing: Metrics.gapLoose

            StatusMark {
                status: "working"
            }

            StatusMark {
                status: "working"
                value: 0.4
            }

            StatusMark {
                status: "blocked"
            }

            StatusMark {
                status: "done"
            }

            StatusMark {
                status: "failed"
            }
        }
    }
}
