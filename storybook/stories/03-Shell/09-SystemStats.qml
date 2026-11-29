// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Shell

Story {
    Variant {
        name: "In the bar: numbers, meters, traces"
        surface: true

        Row {
            spacing: Metrics.space4

            StatsChip {}
            StatsChip {
                style: "meters"
            }
            StatsChip {
                style: "traces"
            }
        }
    }

    Variant {
        name: "All resources"

        PanelFrame {
            StatsPanel {}
        }
    }

    Variant {
        name: "A resource with a history, open"

        PanelFrame {
            StatsPanel {
                open: "cpu"
            }
        }
    }

    Variant {
        name: "A resource with a level, open"

        PanelFrame {
            StatsPanel {
                open: "storage"
            }
        }
    }

    Variant {
        name: "A drive that is almost full has the danger color"

        PanelFrame {
            StatsPanel {
                patch: ({
                        "storage": {
                            "value": "806 GB",
                            "level": 0.96,
                            "alert": true
                        }
                    })
            }
        }
    }

    Variant {
        name: "A computer with no graphics card has no row for it"

        PanelFrame {
            StatsPanel {
                without: ["gpu"]
            }
        }
    }

    Variant {
        name: "No network connection"

        PanelFrame {
            StatsPanel {
                patch: ({
                        "network": {
                            "value": "0 MB/s",
                            "history": [0.3, 0.2, 0.1, 0, 0, 0, 0, 0, 0, 0, 0, 0]
                        }
                    })
            }
        }
    }
}
