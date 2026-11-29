// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook

// The settings window of PlasmaZones in the Phosphor design language. It is a mockup: the values
// are fixed and no control changes a real setting. It shows the navigation tree of
// phosphor-works/workspace#96 and one page for each kind of page that the app has.
//
// The sidebar has two levels at most. A parent with an arrow shows a list of its own. A page that
// has parts shows them as tabs below its name.
WindowFrame {
    id: root

    property string page: "snapping-general"
    property string tab
    property string filter
    // The state that a page shows: "", or a name that the page knows, for example "empty".
    property string variant
    property bool dirty: false
    // The dialog on top of the page: "curve", "pack" or "picker", or no text for no dialog. `dialogVariant` goes to it.
    property string dialog
    property string dialogVariant

    readonly property var nav: [
        {
            "id": "screens",
            "text": "Screens",
            "icon": "screen",
            "tabs": ["Overview", "Virtual screens"]
        },
        {
            "id": "profiles",
            "text": "Profiles",
            "icon": "user"
        },
        {
            "divider": true
        },
        {
            "text": "Snapping",
            "icon": "zones",
            "drill": true,
            "children": [
                {
                    "id": "snapping-general",
                    "text": "General",
                    "icon": "tune"
                },
                {
                    "id": "snapping-layouts",
                    "text": "Layouts",
                    "icon": "zones"
                },
                {
                    "id": "snapping-overlay",
                    "text": "Zone overlay",
                    "icon": "drop"
                },
                {
                    "id": "snapping-selector",
                    "text": "Zone selector",
                    "icon": "bar"
                },
                {
                    "id": "snapping-windows",
                    "text": "Windows",
                    "icon": "terminal"
                }
            ]
        },
        {
            "text": "Tiling",
            "icon": "tiling",
            "drill": true,
            "children": [
                {
                    "id": "tiling-general",
                    "text": "General",
                    "icon": "tune"
                },
                {
                    "id": "tiling-algorithms",
                    "text": "Algorithms",
                    "icon": "tiling"
                },
                {
                    "id": "tiling-windows",
                    "text": "Windows",
                    "icon": "terminal"
                }
            ]
        },
        {
            "text": "Scrolling",
            "icon": "scrolling",
            "drill": true,
            "children": [
                {
                    "id": "scrolling-general",
                    "text": "General",
                    "icon": "tune"
                },
                {
                    "id": "scrolling-templates",
                    "text": "Templates",
                    "icon": "scrolling"
                },
                {
                    "id": "scrolling-columns",
                    "text": "Columns",
                    "icon": "bar"
                },
                {
                    "id": "scrolling-tabs",
                    "text": "Tabs",
                    "icon": "file"
                },
                {
                    "id": "scrolling-windows",
                    "text": "Windows",
                    "icon": "terminal"
                },
                {
                    "id": "scrolling-selector",
                    "text": "Strip selector",
                    "icon": "bar"
                }
            ]
        },
        {
            "id": "workspaces",
            "text": "Workspaces",
            "icon": "tray",
            "tabs": ["Behavior", "Named workspaces"]
        },
        {
            "divider": true
        },
        {
            "id": "windows",
            "text": "Windows",
            "icon": "terminal"
        },
        {
            "id": "surfaces",
            "text": "Surfaces",
            "icon": "image",
            "tabs": ["Windows", "OSDs", "Popups", "Shell", "Pointer"]
        },
        {
            "id": "overlays",
            "text": "Overlays",
            "icon": "drop",
            "tabs": ["Look", "Layouts"]
        },
        {
            "text": "Animations",
            "icon": "play",
            "drill": true,
            "children": [
                {
                    "id": "animations-general",
                    "text": "General",
                    "icon": "tune"
                },
                {
                    "id": "animations-transitions",
                    "text": "Transitions",
                    "icon": "play",
                    "tabs": ["Windows", "OSDs", "Overlays", "Desktop", "Shell"]
                },
                {
                    "id": "animations-motion",
                    "text": "Motion",
                    "icon": "sync",
                    "tabs": ["Windows", "Dragging", "Scrolling", "Side panels", "Widgets", "Editor"]
                }
            ]
        },
        {
            "id": "library",
            "text": "Library",
            "icon": "folder",
            "tabs": ["Effects", "Decorations", "Overlays", "Curves", "Sets"]
        },
        {
            "divider": true
        },
        {
            "id": "shortcuts",
            "text": "Shortcuts",
            "icon": "keyboard"
        },
        {
            "id": "priority",
            "text": "Priority",
            "icon": "tune"
        },
        {
            "id": "rules",
            "text": "Rules",
            "icon": "edit"
        },
        {
            "divider": true
        },
        {
            "id": "general",
            "text": "General",
            "icon": "tune"
        },
        {
            "id": "editor",
            "text": "Editor",
            "icon": "edit"
        },
        {
            "id": "about",
            "text": "About",
            "icon": "info"
        }
    ]

    // The entry of the current page, with `parent` set to the name of its drill parent.
    readonly property var entry: {
        for (const item of nav) {
            if (item.id === page)
                return item;
            for (const child of item.children ?? []) {
                if (child.id === page)
                    return Object.assign({
                        "parent": item.text
                    }, child);
            }
        }
        return ({
                "text": ""
            });
    }
    readonly property var tabs: entry.tabs ?? []
    // A task that starts from a page has its own name, after the name of the page.
    readonly property string task: page === "rules" && variant === "wizard" ? "New rule" : ""
    readonly property string currentTab: tab !== "" ? tab : tabs[0] ?? ""

    implicitWidth: 1040
    implicitHeight: 730
    icon: "facet"
    title: "PlasmaZones"
    focused: true

    Rectangle {
        id: side

        width: Metrics.sidebarWidth
        height: parent.height
        color: Theme.sidebar

        SearchField {
            id: search

            x: Metrics.pad
            y: Metrics.space4
            width: parent.width - 2 * Metrics.pad
            text: root.filter
        }

        NavList {
            x: Metrics.space8
            y: search.y + search.height + Metrics.gap
            width: parent.width - 2 * Metrics.space8
            height: parent.height - y - Metrics.space8
            filter: search.text
            current: root.page
            model: root.nav
            onPicked: id => {
                root.page = id;
                root.tab = "";
            }
        }
    }

    Item {
        id: pageArea

        anchors.left: side.right
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: applyBar.top
        clip: true

        Row {
            id: heading

            x: Metrics.pageMargin
            y: Metrics.space8
            spacing: Metrics.space8

            Text {
                visible: text !== " /"
                text: (root.task !== "" ? root.entry.text : root.entry.parent ?? "") + " /"
                color: Theme.muted
                font.family: Metrics.fontUi
                font.pixelSize: Metrics.textTitle
                font.weight: Metrics.weightBody
            }

            Text {
                text: root.task !== "" ? root.task : root.entry.text
                color: Theme.text
                font.family: Metrics.fontUi
                font.pixelSize: Metrics.textTitle
                font.weight: Metrics.weightStrong
            }
        }

        TabBar {
            id: tabBar

            x: Metrics.pageMargin
            y: heading.y + heading.height + Metrics.space12
            visible: root.tabs.length > 0
            currentIndex: Math.max(0, root.tabs.indexOf(root.currentTab))

            Repeater {
                model: root.tabs

                TabButton {
                    required property string modelData

                    width: implicitWidth
                    text: modelData
                    onClicked: root.tab = modelData
                }
            }
        }

        Loader {
            id: body

            x: Metrics.pageMargin
            y: (tabBar.visible ? tabBar.y + tabBar.height : heading.y + heading.height) + Metrics.space20
            width: pageArea.width - 2 * Metrics.pageMargin
            height: pageArea.height - y
            source: ({
                    "screens": root.currentTab === "Virtual screens" ? "PzVirtualScreensPage.qml" : "PzScreensPage.qml",
                    "tiling-general": "PzTilingPage.qml",
                    "profiles": "PzProfilesPage.qml",
                    "snapping-general": "PzFormPage.qml",
                    "snapping-layouts": "PzGalleryPage.qml",
                    "animations-transitions": "PzCardListPage.qml",
                    "surfaces": "PzSurfacesPage.qml",
                    "library": "PzLibraryPage.qml",
                    "snapping-overlay": "PzSettingsPage.qml",
                    "snapping-selector": "PzSettingsPage.qml",
                    "snapping-windows": "PzSettingsPage.qml",
                    "tiling-windows": "PzSettingsPage.qml",
                    "scrolling-general": "PzSettingsPage.qml",
                    "scrolling-columns": "PzSettingsPage.qml",
                    "scrolling-tabs": "PzSettingsPage.qml",
                    "scrolling-windows": "PzSettingsPage.qml",
                    "scrolling-selector": "PzSettingsPage.qml",
                    "animations-general": "PzSettingsPage.qml",
                    "general": "PzSettingsPage.qml",
                    "editor": "PzSettingsPage.qml",
                    "tiling-algorithms": "PzGalleryPage.qml",
                    "scrolling-templates": "PzGalleryPage.qml",
                    "animations-motion": "PzCardListPage.qml",
                    "windows": "PzWindowsPage.qml",
                    "overlays": "PzOverlaysPage.qml",
                    "workspaces": "PzWorkspacesPage.qml",
                    "about": "PzAboutPage.qml",
                    "shortcuts": "PzShortcutsPage.qml",
                    "priority": "PzPriorityPage.qml",
                    "rules": root.variant === "wizard" ? "PzWizardPage.qml" : "PzRulesPage.qml"
                })[root.page] ?? ""
            onLoaded: {
                if (item.page !== undefined)
                    item.page = Qt.binding(() => root.page);
                if (item.variant !== undefined)
                    item.variant = Qt.binding(() => root.variant);
                if (item.tab !== undefined)
                    item.tab = Qt.binding(() => root.currentTab);
            }

            EmptyState {
                anchors.centerIn: parent
                visible: body.status !== Loader.Ready
                iconName: root.entry.icon ?? ""
                text: "This page is not in the mockup"
            }
        }
    }

    // The bar for a change that the user did not apply. It has no sentence: the two buttons tell
    // what the user can do.
    Rectangle {
        id: applyBar

        anchors.left: side.right
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: root.dirty ? Metrics.barHeight + Metrics.space12 : 0
        color: Theme.card
        clip: true

        Behavior on height {
            enabled: !Session.capture

            FlowSpring {}
        }

        Row {
            anchors.right: parent.right
            anchors.rightMargin: Metrics.pageMargin
            y: (Metrics.barHeight + Metrics.space12 - height) / 2
            spacing: Metrics.gap

            Button {
                flat: true
                text: "Discard"
                onClicked: root.dirty = false
            }

            Button {
                highlighted: true
                text: "Apply"
                onClicked: root.dirty = false
            }
        }
    }

    // A dialog covers the window with the shade and is in the center.
    Rectangle {
        anchors.fill: parent
        visible: root.dialog !== ""
        color: Theme.shade

        Loader {
            anchors.centerIn: parent
            source: ({
                    "curve": "PzCurveDialog.qml",
                    "pack": "PzPackDialog.qml",
                    "picker": "PzPickerDialogs.qml"
                })[root.dialog] ?? ""
            onLoaded: {
                if (root.dialogVariant !== "")
                    item.variant = Qt.binding(() => root.dialogVariant);
            }
        }
    }
}
