// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Shell

// What the pages of the quick settings show when something is wrong. A problem is one message in
// the row of the item, with the one action that solves it.
Story {
    Variant {
        name: "Wi-Fi, a wrong password"

        PanelFrame {
            QuickPanel {
                page: "wifi"
                asking: "Studio"
                wifiState: "wrong"
            }
        }
    }

    Variant {
        name: "Wi-Fi, a network did not join"

        PanelFrame {
            QuickPanel {
                page: "wifi"
                wifiState: "failed"
            }
        }
    }

    Variant {
        name: "Wi-Fi, the network has a page where the user signs in"

        PanelFrame {
            QuickPanel {
                page: "wifi"
                wifiState: "signin"
            }
        }
    }

    Variant {
        name: "Wi-Fi, connected with no internet"

        PanelFrame {
            QuickPanel {
                page: "wifi"
                wifiState: "limited"
            }
        }
    }

    Variant {
        name: "Wi-Fi, the values of the connection"

        PanelFrame {
            QuickPanel {
                page: "wifi"
                wifiState: "details"
            }
        }
    }

    Variant {
        name: "Wi-Fi, a network that does not show its name"

        PanelFrame {
            QuickPanel {
                page: "wifi"
                wifiState: "hidden"
            }
        }
    }

    Variant {
        name: "Wi-Fi, the search runs"

        PanelFrame {
            QuickPanel {
                page: "wifi"
                wifiState: "searching"
            }
        }
    }

    Variant {
        name: "Wi-Fi, no network"

        PanelFrame {
            QuickPanel {
                page: "wifi"
                wifiState: "none"
            }
        }
    }

    Variant {
        name: "Wi-Fi, a switch on the computer turns it off"

        PanelFrame {
            QuickPanel {
                page: "wifi"
                wifiState: "blocked"
            }
        }
    }

    Variant {
        name: "Bluetooth, the user types the code on the device"

        PanelFrame {
            QuickPanel {
                page: "bluetooth"
                pairing: "Keyboard"
                bluetoothState: "pin"
                devices: [
                    {
                        "name": "Buds",
                        "icon": "headphones",
                        "battery": 80,
                        "connected": true
                    },
                    {
                        "name": "Keyboard",
                        "icon": "keyboard",
                        "battery": 0,
                        "connected": false
                    }
                ]
            }
        }
    }

    Variant {
        name: "Bluetooth, a device did not connect"

        PanelFrame {
            QuickPanel {
                page: "bluetooth"
                bluetoothState: "failed"
            }
        }
    }

    Variant {
        name: "Bluetooth, a device that the computer knows"

        PanelFrame {
            QuickPanel {
                page: "bluetooth"
                bluetoothState: "forget"
            }
        }
    }

    Variant {
        name: "Bluetooth, the search finds no device"

        PanelFrame {
            QuickPanel {
                page: "bluetooth"
                bluetoothState: "searching"
            }
        }
    }

    Variant {
        name: "Bluetooth, the computer has none"

        PanelFrame {
            QuickPanel {
                page: "bluetooth"
                bluetoothState: "unavailable"
            }
        }
    }

    Variant {
        name: "Sound, no device"

        PanelFrame {
            QuickPanel {
                page: "sound"
                soundState: "none"
            }
        }
    }

    Variant {
        name: "Sound, the sound service does not run"

        PanelFrame {
            QuickPanel {
                page: "sound"
                soundState: "unavailable"
            }
        }
    }
}
