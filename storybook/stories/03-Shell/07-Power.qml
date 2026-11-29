// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Shell

Story {
    Variant {
        name: "Actions"

        PanelFrame {
            PowerPanel {}
        }
    }

    Variant {
        name: "An action that stops work: the first press lights its row, and the second press does it"

        PanelFrame {
            PowerPanel {
                asking: "Restart"
            }
        }
    }

    Variant {
        name: "Volume key"

        PanelFrame {
            OsdPanel {}
        }
    }

    Variant {
        name: "Brightness key"

        PanelFrame {
            OsdPanel {
                icon: "sun"
                value: 0.8
            }
        }
    }

    Variant {
        name: "Muted"

        PanelFrame {
            OsdPanel {
                icon: "volumeMute"
                value: 0
            }
        }
    }

    Variant {
        name: "A computer that cannot hibernate has no row for it"

        PanelFrame {
            PowerPanel {
                without: ["Hibernate"]
            }
        }
    }

    Variant {
        name: "The microphone key"

        Column {
            spacing: Metrics.gapLoose

            PanelFrame {
                OsdPanel {
                    icon: "micOff"
                    text: "Microphone"
                    on: false
                }
            }

            PanelFrame {
                OsdPanel {
                    icon: "microphone"
                    text: "Microphone"
                }
            }
        }
    }

    Variant {
        name: "Caps Lock"

        Column {
            spacing: Metrics.gapLoose

            PanelFrame {
                OsdPanel {
                    icon: "capsLock"
                    text: "Caps Lock"
                }
            }

            PanelFrame {
                OsdPanel {
                    icon: "capsLock"
                    text: "Caps Lock"
                    on: false
                }
            }
        }
    }
}
