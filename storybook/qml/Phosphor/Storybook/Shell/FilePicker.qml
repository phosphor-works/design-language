// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design

// The file picker of the shell. An app asks the shell for a file, and the shell shows this dialog.
// Thus each app has the same picker, and no app draws one.
//
// `mode` is "open" for a file that the app reads, "save" for a file that the app writes, and
// "folder" for a folder. `title` is what the app asks for. `places` is the list for the sidebar,
// and `path` is the list of the folders from a place to the open folder.
//
// An entry of `entries` is { name, kind, value }. `kind` is "folder", "file" or "picture". An
// entry with `off` is a file that the app cannot take: it is dim and the user cannot select it.
// `selected` is the list of the names that the user selected. With `grid`, the entries are
// pictures in a grid, for a folder of pictures.
Rectangle {
    id: root

    property string mode: "open"
    property string title: "Open a file"
    property var path: ["Home", "Documents"]
    property var entries: []
    property var selected: []
    property bool many: false
    property bool grid: false
    property string name
    property string query
    property var filters: []
    property string place: "documents"
    property var places: [
        {
            "heading": true,
            "text": "Places"
        },
        {
            "id": "home",
            "text": "Home",
            "icon": "home"
        },
        {
            "id": "documents",
            "text": "Documents",
            "icon": "file"
        },
        {
            "id": "downloads",
            "text": "Downloads",
            "icon": "download"
        },
        {
            "id": "pictures",
            "text": "Pictures",
            "icon": "image"
        },
        {
            "heading": true,
            "text": "Devices"
        },
        {
            "id": "backup",
            "text": "Backup",
            "icon": "disk"
        }
    ]

    readonly property bool saving: mode === "save"
    readonly property var shown: entries.filter(entry => query === "" || entry.name.toLowerCase().includes(query.toLowerCase()))
    // A file with the name that the user typed is in the folder. The button then says what a
    // save does to that file.
    readonly property bool exists: saving && name !== "" && entries.some(entry => entry.name === name)
    readonly property string acceptText: mode === "folder" ? "Select" : saving ? (exists ? "Replace" : "Save") : selected.length > 1 ? "Open " + selected.length : "Open"
    readonly property bool acceptable: mode === "folder" || (saving ? name !== "" : selected.length > 0)

    function pick(entry: var, add: bool) {
        if (entry.off === true)
            return;
        if (saving) {
            if (entry.kind !== "folder")
                name = entry.name;
            return;
        }
        if (many && add)
            selected = selected.includes(entry.name) ? selected.filter(item => item !== entry.name) : selected.concat([entry.name]);
        else
            selected = [entry.name];
    }

    implicitWidth: 780
    implicitHeight: 520
    radius: Metrics.radiusSurface
    color: Theme.surface
    border.width: Metrics.lineWidth
    border.color: Theme.line
    clip: true

    // The places: the folders that the user opens most, and the devices.
    Rectangle {
        id: side

        width: 196
        height: parent.height
        radius: parent.radius
        color: Theme.sidebar

        // The right corners of the sidebar are square.
        Rectangle {
            anchors.right: parent.right
            width: parent.radius
            height: parent.height
            color: parent.color
        }

        NavList {
            x: Metrics.space8
            y: Metrics.space12
            width: parent.width - 2 * Metrics.space8
            model: root.places
            current: root.place
            onPicked: id => root.place = id
        }
    }

    Rectangle {
        anchors.left: side.right
        width: Metrics.lineWidth
        height: parent.height
        color: Theme.line
    }

    Column {
        id: main

        anchors.left: side.right
        anchors.leftMargin: Metrics.space16
        anchors.right: parent.right
        anchors.rightMargin: Metrics.space16
        y: Metrics.space16
        spacing: Metrics.space12

        // What the app asks for, and the search in the open folder.
        Item {
            width: parent.width
            height: search.height

            Text {
                anchors.verticalCenter: parent.verticalCenter
                width: parent.width - search.width - Metrics.space12
                elide: Text.ElideRight
                text: root.title
                color: Theme.text
                font.family: Metrics.fontUi
                font.pixelSize: Metrics.textHeading
                font.weight: Metrics.weightStrong
            }

            SearchField {
                id: search

                anchors.right: parent.right
                width: 190
                text: root.query
                placeholderText: "Search in " + root.path[root.path.length - 1]
                Accessible.name: placeholderText
                onTextEdited: root.query = text
            }
        }

        // The path. Each folder of the path is a button that opens that folder.
        Row {
            height: Metrics.controlHeight
            spacing: Metrics.space2

            Repeater {
                model: root.path

                Row {
                    id: step

                    required property int index
                    required property string modelData
                    readonly property bool last: index === root.path.length - 1

                    anchors.verticalCenter: parent.verticalCenter
                    spacing: Metrics.space2

                    Icon {
                        anchors.verticalCenter: parent.verticalCenter
                        visible: step.index > 0
                        name: "chevronRight"
                        size: Metrics.iconSmall
                        color: Theme.muted
                    }

                    Button {
                        anchors.verticalCenter: parent.verticalCenter
                        flat: true
                        text: step.modelData
                        font.weight: step.last ? Metrics.weightStrong : Metrics.weightBody
                    }
                }
            }

            IconButton {
                anchors.verticalCenter: parent.verticalCenter
                visible: root.mode !== "open"
                iconName: "plus"
                text: "New folder"
            }
        }
    }

    // The entries of the open folder: the folders first.
    Rectangle {
        id: well

        anchors.left: main.left
        anchors.right: main.right
        anchors.top: main.bottom
        anchors.topMargin: Metrics.space8
        anchors.bottom: foot.top
        anchors.bottomMargin: Metrics.space12
        radius: Metrics.radiusCard
        color: Theme.card
        clip: true

        Flickable {
            anchors.fill: parent
            anchors.margins: Metrics.space6
            contentHeight: root.grid ? tiles.height : rows.height
            visible: root.shown.length > 0
            clip: true
            boundsBehavior: Flickable.StopAtBounds

            ScrollBar.vertical: ScrollBar {}

            Column {
                id: rows

                width: parent.width
                visible: !root.grid

                Repeater {
                    model: root.grid ? [] : root.shown

                    ListRow {
                        required property var modelData

                        width: rows.width
                        enabled: modelData.off !== true
                        opacity: enabled ? 1 : 0.4
                        icon: modelData.kind === "folder" ? "folder" : modelData.kind === "picture" ? "image" : "file"
                        text: modelData.name
                        value: modelData.value ?? ""
                        selected: !root.saving && root.selected.includes(modelData.name)
                        highlighted: root.saving && modelData.name === root.name
                        onClicked: root.pick(modelData, true)
                    }
                }
            }

            Grid {
                id: tiles

                visible: root.grid
                columns: 4
                spacing: Metrics.space8

                Repeater {
                    model: root.grid ? root.shown : []

                    Item {
                        id: tile

                        required property var modelData
                        readonly property bool picked: root.selected.includes(modelData.name)

                        width: (well.width - 2 * Metrics.space6 - 3 * Metrics.space8) / 4
                        height: Math.round(width * 10 / 16) + Metrics.space20 + Metrics.space4

                        Rectangle {
                            id: thumb

                            width: parent.width
                            height: Math.round(width * 10 / 16)
                            radius: Metrics.radiusControl
                            border.width: tile.picked ? Metrics.focusWidth : Metrics.lineWidth
                            border.color: tile.picked ? Theme.accent : Theme.line

                            gradient: Gradient {
                                GradientStop {
                                    position: 0
                                    color: Theme.tint(tile.modelData.tone ?? Theme.accent, 0.75)
                                }

                                GradientStop {
                                    position: 1
                                    color: Theme.tint(tile.modelData.tone2 ?? Theme.purple, 0.35)
                                }
                            }

                            Icon {
                                anchors.centerIn: parent
                                visible: tile.modelData.kind === "folder"
                                name: "folder"
                                size: Metrics.iconLarge
                                color: Theme.text
                            }
                        }

                        Text {
                            anchors.top: thumb.bottom
                            anchors.topMargin: Metrics.space4
                            width: parent.width
                            elide: Text.ElideMiddle
                            text: tile.modelData.name
                            color: tile.picked ? Theme.accent : Theme.text
                            font.family: Metrics.fontUi
                            font.pixelSize: Metrics.textLabel
                        }

                        TapHandler {
                            onTapped: root.pick(tile.modelData, true)
                        }
                    }
                }
            }
        }

        Loader {
            anchors.fill: parent
            active: root.shown.length === 0

            sourceComponent: EmptyState {
                iconName: root.query !== "" ? "search" : "folder"
                text: root.query !== "" ? "No match" : "No files"
            }
        }
    }

    // The name of the file for a save, the kind of file for an open, and the two answers.
    Item {
        id: foot

        anchors.left: main.left
        anchors.right: main.right
        anchors.bottom: parent.bottom
        anchors.bottomMargin: Metrics.space16
        height: Metrics.controlHeight

        TextField {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.saving
            width: parent.width - answers.width - Metrics.space12
            text: root.name
            placeholderText: "Name of the file"
            Accessible.name: placeholderText
            onTextEdited: root.name = text
        }

        ComboBox {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.mode === "open" && root.filters.length > 1
            width: 190
            model: root.filters
            Accessible.name: "Kind of file"
        }

        Row {
            id: answers

            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            spacing: Metrics.gap

            Button {
                flat: true
                text: "Cancel"
            }

            Button {
                highlighted: true
                enabled: root.acceptable
                text: root.acceptText
            }
        }
    }
}
