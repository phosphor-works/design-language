// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import Phosphor.Design

// The release notes in Facet, as a page that opens from About. The list has the releases of each
// app that has a module, the newest first. A release that is new for the user has the badge.
//
// The variant "search" shows a search, and "none" shows a search with no result. "fixed" shows
// one kind of change. "failed" shows a release file that the app cannot read.
Item {
    id: root

    property string variant
    property var modules: ["placement", "plasmazones"]

    ReleaseNotes {
        width: Math.min(parent.width, Metrics.pageWidth)
        height: parent.height - Metrics.space20
        releases: root.modules.includes("lambent") ? ReleaseSamples.all(3) : ReleaseSamples.unseen(ReleaseSamples.plasmazones, 2)
        query: root.variant === "search" ? "editor" : root.variant === "none" ? "zed" : ""
        kind: root.variant === "fixed" ? "fixed" : ""
        failed: root.variant === "failed"
    }
}
