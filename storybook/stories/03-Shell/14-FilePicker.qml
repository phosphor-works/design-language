// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Shell

// An app asks the shell for a file, and the shell shows this picker. Each app then has the same
// picker: the layout editor for an import, the settings for a wallpaper or a pack.
Story {
    id: story

    readonly property var layouts: [
        {
            "name": "Archive",
            "kind": "folder",
            "value": "12 items"
        },
        {
            "name": "Shared",
            "kind": "folder",
            "value": "3 items"
        },
        {
            "name": "coding.json",
            "kind": "file",
            "value": "2 kB"
        },
        {
            "name": "priority.json",
            "kind": "file",
            "value": "1 kB"
        },
        {
            "name": "ultrawide.json",
            "kind": "file",
            "value": "3 kB"
        },
        {
            "name": "notes.txt",
            "kind": "file",
            "value": "640 B",
            "off": true
        },
        {
            "name": "preview.png",
            "kind": "picture",
            "value": "84 kB",
            "off": true
        }
    ]
    readonly property var pictures: [
        {
            "name": "Seasons",
            "kind": "folder",
            "tone": Theme.muted,
            "tone2": Theme.muted
        },
        {
            "name": "after-hours.jpg",
            "kind": "picture",
            "tone": Theme.purple,
            "tone2": Theme.blue
        },
        {
            "name": "first-light.jpg",
            "kind": "picture",
            "tone": Theme.amber,
            "tone2": Theme.rose
        },
        {
            "name": "glacier.jpg",
            "kind": "picture",
            "tone": Theme.cyan,
            "tone2": Theme.blue
        },
        {
            "name": "moss.jpg",
            "kind": "picture",
            "tone": Theme.green,
            "tone2": Theme.cyan
        },
        {
            "name": "signal.png",
            "kind": "picture",
            "tone": Theme.rose,
            "tone2": Theme.purple
        },
        {
            "name": "tide.jpg",
            "kind": "picture",
            "tone": Theme.blue,
            "tone2": Theme.cyan
        }
    ]

    Variant {
        name: "Open: the check is on the file. A file that the app cannot take is dim."

        FilePicker {
            title: "Import a layout"
            path: ["Home", "Documents", "Layouts"]
            entries: story.layouts
            selected: ["priority.json"]
            filters: ["Layouts", "All files"]
        }
    }

    Variant {
        name: "Save: the field has the name of the file"

        FilePicker {
            mode: "save"
            title: "Export the layout"
            path: ["Home", "Documents", "Layouts"]
            entries: story.layouts
            name: "focus.json"
        }
    }

    Variant {
        name: "Save, with the name of a file that is in the folder: the button says Replace"

        FilePicker {
            mode: "save"
            title: "Export the layout"
            path: ["Home", "Documents", "Layouts"]
            entries: story.layouts
            name: "priority.json"
        }
    }

    Variant {
        name: "More than one file: the button has the number"

        FilePicker {
            title: "Add shader packs"
            path: ["Home", "Downloads"]
            place: "downloads"
            many: true
            entries: [
                {
                    "name": "aurora.pack",
                    "kind": "file",
                    "value": "210 kB"
                },
                {
                    "name": "ember.pack",
                    "kind": "file",
                    "value": "96 kB"
                },
                {
                    "name": "glass.pack",
                    "kind": "file",
                    "value": "148 kB"
                },
                {
                    "name": "invoice.pdf",
                    "kind": "file",
                    "value": "1.2 MB",
                    "off": true
                }
            ]
            selected: ["aurora.pack", "glass.pack"]
        }
    }

    Variant {
        name: "A folder of pictures shows the pictures"

        FilePicker {
            title: "Wallpaper"
            path: ["Home", "Pictures", "Wallpapers"]
            place: "pictures"
            grid: true
            entries: story.pictures
            selected: ["glacier.jpg"]
        }
    }

    Variant {
        name: "A folder: the button takes the open folder"

        FilePicker {
            mode: "folder"
            title: "Folder for the screenshots"
            path: ["Home", "Pictures", "Screenshots"]
            place: "pictures"
            entries: [
                {
                    "name": "2026",
                    "kind": "folder",
                    "value": "148 items"
                },
                {
                    "name": "Work",
                    "kind": "folder",
                    "value": "31 items"
                }
            ]
        }
    }

    Variant {
        name: "A folder with no files"

        FilePicker {
            title: "Import a layout"
            path: ["Home", "Documents", "New folder"]
        }
    }

    Variant {
        name: "A search with no match"

        FilePicker {
            title: "Import a layout"
            path: ["Home", "Documents", "Layouts"]
            entries: story.layouts
            query: "wide screen"
        }
    }
}
