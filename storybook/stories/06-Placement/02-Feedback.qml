// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Placement
import Phosphor.Storybook.Shell

// The display that answers a key which moves a window. The result has one of six forms. A result
// that has a position shows a picture of it. A result that has a level shows a meter. Only a key
// that did nothing shows a sentence, because the screen does not show the reason.
Story {
    Variant {
        name: "On the screen: the window went to zone 3"

        ScreenScene {
            focused: 2

            FeedbackOsd {
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.bottom: parent.bottom
                anchors.bottomMargin: Metrics.space24 * 2
                form: "zone"
                selected: [3]
                text: "Zone 3"
            }
        }
    }

    Variant {
        name: "A position: move, snap, push, focus, two zones for a swap, many zones for a span"

        Column {
            spacing: Metrics.gapLoose

            FeedbackOsd {
                form: "zone"
                selected: [3]
                text: "Zone 3"
            }

            FeedbackOsd {
                form: "zone"
                selected: [1, 2]
                iconName: "sync"
                text: "Zones 1 and 2"
            }

            FeedbackOsd {
                form: "zone"
                selected: [2, 3]
                text: "Zones 2 to 3"
            }

            FeedbackOsd {
                form: "zone"
                zones: PlacementSamples.layout("main").zones
                selected: [1]
                text: "Main window"
            }
        }
    }

    Variant {
        name: "A level: the meter shows the limit, so the limit has no message"

        Column {
            spacing: Metrics.gapLoose

            FeedbackOsd {
                form: "level"
                iconName: "tiling"
                text: "Main area"
                value: 0.6
                number: "60 %"
            }

            FeedbackOsd {
                form: "level"
                iconName: "tiling"
                text: "Main area"
                value: 1
                number: "90 %"
            }

            Osd {
                iconName: "tiling"
                text: "Main windows"

                trailing: Chip {
                    text: "2"
                }
            }
        }
    }

    Variant {
        name: "A state of the window that is on or off"

        Column {
            spacing: Metrics.gapLoose

            FeedbackOsd {
                form: "state"
                iconName: "maximize"
                text: "Full column"
            }

            FeedbackOsd {
                form: "state"
                iconName: "file"
                text: "Tabs"
                on: false
            }

            Osd {
                iconName: "drop"
                text: "Floating"
            }

            Osd {
                iconName: "tiling"
                text: "Tiled"
            }
        }
    }

    Variant {
        name: "An action with no value: the name of the result"

        Column {
            spacing: Metrics.gapLoose

            Osd {
                iconName: "sync"
                text: "Rotated"
            }

            Osd {
                iconName: "scrolling"
                text: "Columns have the same width"
            }

            Osd {
                iconName: "restart"
                text: "Restored"
            }
        }
    }

    Variant {
        name: "The key did nothing: one sentence gives the reason. It is not an error."

        Column {
            spacing: Metrics.gapLoose

            Osd {
                iconName: "info"
                text: "No window is in that direction."
            }

            Osd {
                iconName: "info"
                text: "No window has the focus."
            }

            Osd {
                iconName: "info"
                text: "This screen has no layout."
            }

            Osd {
                iconName: "lock"
                text: "The layout is locked."
            }
        }
    }

    Variant {
        name: "The app did not complete the action: the danger color"

        Column {
            spacing: Metrics.gapLoose

            FeedbackOsd {
                form: "failed"
                iconName: "warning"
                text: "The window did not move."
            }

            FeedbackOsd {
                form: "failed"
                iconName: "warning"
                text: "The virtual screens did not change places."
            }
        }
    }
}
