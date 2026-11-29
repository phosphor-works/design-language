// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design
import Phosphor.Storybook
import Phosphor.Storybook.Shell

Story {
    Variant {
        name: "Main page"

        PanelFrame {
            QuickPanel {}
        }
    }

    Variant {
        name: "Wi-Fi"

        PanelFrame {
            QuickPanel {
                page: "wifi"
            }
        }
    }

    Variant {
        name: "Wi-Fi, a network asks for its password"

        PanelFrame {
            QuickPanel {
                page: "wifi"
                asking: "Studio"
            }
        }
    }

    Variant {
        name: "Wi-Fi, a network connects"

        PanelFrame {
            QuickPanel {
                page: "wifi"
                connecting: "Cafe guest"
            }
        }
    }

    Variant {
        name: "Wi-Fi off"

        PanelFrame {
            QuickPanel {
                page: "wifi"
                wifiOn: false
            }
        }
    }

    Variant {
        name: "Bluetooth"

        PanelFrame {
            QuickPanel {
                page: "bluetooth"
            }
        }
    }

    Variant {
        name: "Bluetooth, a device pairs"

        PanelFrame {
            QuickPanel {
                page: "bluetooth"
                pairing: "Phone"
            }
        }
    }

    Variant {
        name: "Sound, output"

        PanelFrame {
            QuickPanel {
                page: "sound"
            }
        }
    }

    Variant {
        name: "Sound, input"

        PanelFrame {
            QuickPanel {
                page: "sound"
                soundTab: "input"
            }
        }
    }

    Variant {
        name: "Sound, apps"

        PanelFrame {
            QuickPanel {
                page: "sound"
                soundTab: "apps"
            }
        }
    }

    Variant {
        name: "Main page, with a track that plays"

        PanelFrame {
            QuickPanel {
                track: "Halcyon, Orbital"
            }
        }
    }

    Variant {
        name: "A computer with no Bluetooth: the tile stays and it is dim"

        PanelFrame {
            QuickPanel {
                bluetoothState: "unavailable"
            }
        }
    }

    Variant {
        name: "Night light"

        PanelFrame {
            QuickPanel {
                page: "night"
            }
        }
    }

    Variant {
        name: "Night light, with the hours of the user"

        PanelFrame {
            QuickPanel {
                page: "night"
                nightSchedule: "hours"
            }
        }
    }

    Variant {
        name: "Night light off"

        PanelFrame {
            QuickPanel {
                page: "night"
                nightOn: false
            }
        }
    }

    Variant {
        name: "Power: the battery and the power mode"

        PanelFrame {
            QuickPanel {
                page: "power"
            }
        }
    }

    Variant {
        name: "Power, with a low battery. The full power is not available."

        PanelFrame {
            QuickPanel {
                page: "power"
                battery: 0.12
                powerMode: "saver"
            }
        }
    }

    Variant {
        name: "Power, while the battery charges"

        PanelFrame {
            QuickPanel {
                page: "power"
                battery: 0.64
                charging: true
            }
        }
    }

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
