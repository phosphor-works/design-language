// SPDX-FileCopyrightText: 2026 Phosphor Works Team
// SPDX-License-Identifier: LGPL-2.1-or-later

import QtQuick
import QtQuick.Controls
import Phosphor.Design
import Phosphor.Storybook

Story {
    Variant {
        name: "A question, with the action as the name of the button"

        Item {
            width: 420
            height: 170

            Dialog {
                width: parent.width
                visible: true
                dim: false
                closePolicy: Popup.NoAutoClose
                title: "Delete the layout Wide left?"

                Text {
                    width: parent.width
                    text: "3 screens use this layout. They change to the default layout."
                    wrapMode: Text.Wrap
                    color: Theme.muted
                    font.family: Metrics.fontUi
                    font.pixelSize: Metrics.textBody
                    font.weight: Metrics.weightBody
                }

                footer: DialogButtonBox {
                    Button {
                        text: "Cancel"
                        DialogButtonBox.buttonRole: DialogButtonBox.RejectRole
                    }

                    Button {
                        text: "Delete"
                        DialogButtonBox.buttonRole: DialogButtonBox.AcceptRole
                    }
                }
            }
        }
    }

    Variant {
        name: "Opens above the page"

        Button {
            text: "Discard changes"
            onClicked: discard.open()

            Dialog {
                id: discard

                anchors.centerIn: Overlay.overlay
                modal: true
                title: "Discard the changes to Tiling?"
                standardButtons: Dialog.Cancel | Dialog.Discard
            }
        }
    }
}
