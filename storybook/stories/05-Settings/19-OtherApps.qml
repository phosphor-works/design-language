// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Storybook
import Phosphor.Storybook.Apps

// The pages that the other apps of the suite add to Facet. They show where the settings of each
// app go. The rows of Lambent and Afterglow are from the settings that these apps have. The rows
// of Phosphor are examples, because no document lists its settings.
Story {
    Variant {
        name: "Lambent: Wallpaper"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "wallpaper"
        }
    }

    Variant {
        name: "Lambent: Style, Look"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "style"
            tab: "Look"
        }
    }

    Variant {
        name: "Lambent: Style, Presets"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "style"
            tab: "Presets"
        }
    }

    Variant {
        name: "Lambent: Bar"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "bar"
        }
    }

    Variant {
        name: "Lambent: Notifications"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "notifications"
        }
    }

    Variant {
        name: "Lambent: Lock screen"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "lock-screen"
        }
    }

    Variant {
        name: "Lambent: Night light"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "night-light"
        }
    }

    Variant {
        name: "Phosphor: Keyboard"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "keyboard"
        }
    }

    Variant {
        name: "Phosphor: Pointer"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "pointer"
        }
    }

    Variant {
        name: "Afterglow: Font"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "terminal-font"
        }
    }

    Variant {
        name: "Afterglow: Colors"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "terminal-colors"
        }
    }

    Variant {
        name: "Afterglow: Window"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "terminal-window"
        }
    }

    Variant {
        name: "Afterglow: Behavior"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "terminal-behavior"
        }
    }

    Variant {
        name: "Afterglow: Keys"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "terminal-keys"
        }
    }

    Variant {
        name: "Afterglow: Mouse"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "terminal-mouse"
        }
    }

    Variant {
        name: "Afterglow: Links"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "terminal-links"
        }
    }

    Variant {
        name: "Afterglow: Notifications"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "terminal-notifications"
        }
    }

    Variant {
        name: "Afterglow: Quick terminal"

        FacetSettings {
            modules: ["placement", "phosphor", "lambent", "afterglow"]
            page: "terminal-quick"
        }
    }
}
