// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "A name"

        Osd {
            iconName: "sync"
            text: "Rotated"
        }
    }

    Variant {
        name: "A name and a value"

        Osd {
            iconName: "tiling"
            text: "Main windows"

            trailing: Chip {
                text: "2"
            }
        }
    }

    Variant {
        name: "A level"

        Osd {
            iconName: "volume"

            trailing: Meter {
                width: 140
                value: 0.62
            }
        }
    }

    Variant {
        name: "A small picture in the place of the icon"

        Osd {
            text: "Zone 2"

            leading: LayoutPreview {
                width: 50
                height: 28
                windowColor: Theme.field
                windows: [
                    {
                        "x": 0,
                        "y": 0,
                        "w": 0.5,
                        "h": 1
                    },
                    {
                        "x": 0.5,
                        "y": 0,
                        "w": 0.5,
                        "h": 1,
                        "selected": true
                    }
                ]
            }
        }
    }

    Variant {
        name: "A large picture above the name"

        Osd {
            text: "Halves"

            LayoutPreview {
                width: 220
                height: 124
                windowColor: Theme.field
                windows: [
                    {
                        "x": 0,
                        "y": 0,
                        "w": 0.5,
                        "h": 1,
                        "label": "1"
                    },
                    {
                        "x": 0.5,
                        "y": 0,
                        "w": 0.5,
                        "h": 1,
                        "label": "2"
                    }
                ]
            }
        }
    }

    Variant {
        name: "An action that the app did not do"

        Osd {
            kind: "error"
            iconName: "warning"
            text: "The window did not move."
        }
    }

    Variant {
        name: "With no edge: a surface pack draws the corners, the border and the glow"

        Osd {
            edge: false
            iconName: "sync"
            text: "Rotated"
        }
    }
}
