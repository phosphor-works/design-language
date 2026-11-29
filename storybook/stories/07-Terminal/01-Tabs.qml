// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Apps

// The tabs of the terminal. A tab shows the state of its task with a mark, and where the session
// runs with a chip. The tab has no number and no separator.
Story {
    id: story

    readonly property var tabs: [
        {
            "text": "shell-design"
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
        name: "The tabs are in the title bar. The mark is the state of the task in the tab."

        TerminalWindow {
            implicitWidth: 760
            focused: true
            tabs: story.tabs
            onTabPicked: index => tab = index
        }
    }

    Variant {
        name: "The desktop draws the title bar: the tabs are a row of the window"

        TerminalWindow {
            implicitWidth: 760
            focused: true
            strip: true
            tabs: story.tabs
            tab: 1
            onTabPicked: index => tab = index
        }
    }

    Variant {
        name: "Many tabs: the row scrolls, and the current tab stays in view"

        TerminalWindow {
            implicitWidth: 760
            focused: true
            tabs: ["shell", "build", "logs", "deploy", "notes", "docs", "nvim", "htop", "git"]
            tab: 7
            onTabPicked: index => tab = index
        }
    }

    Variant {
        name: "One tab: the name is the title of the window"

        TerminalWindow {
            tabs: ["shell-design"]
        }
    }

    Variant {
        name: "The states of a tab: a task that failed, a session as root, a session of an agent"

        TabStrip {
            width: 620
            current: 1
            model: [
                {
                    "text": "tests",
                    "status": "failed"
                },
                {
                    "text": "system",
                    "chip": "root",
                    "chipTone": "danger"
                },
                {
                    "text": "refactor",
                    "status": "working",
                    "chip": "agent",
                    "chipTone": "accent"
                }
            ]
        }
    }
}
