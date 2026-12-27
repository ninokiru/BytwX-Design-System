import QtQuick as Q
import QtQuick.Controls as C
import QtQuick.Layouts as L
import BytwX.Core
import BytwX.Primitives
import BytwX.Controls

// Overlays page — Dialog / Menu / Popover specimens (M2.7).
Q.Column {
    id: pageRoot

    spacing: Theme.space4

    Text { variant: "heading1"; text: "Overlays" }

    Text { variant: "heading2"; text: "Dialog" }
    L.Row {
        spacing: Theme.space3
        Button {
            text: "Confirm dialog"
            onClicked: confirmDialog.open()
        }
        Button {
            text: "Destructive dialog"
            onClicked: deleteDialog.open()
        }
    }

    Dialog {
        id: confirmDialog
        title: "Restart required"
        standardButtons: C.Dialog.Yes | C.Dialog.No
        Text {
            variant: "body"
            text: "Apply the new theme now?"
            color: Theme.textPrimary
            width: parent.implicitWidth - Theme.space6 * 2
        }
    }

    Dialog {
        id: deleteDialog
        title: "Delete file?"
        standardButtons: C.Dialog.Yes | C.Dialog.Cancel
        destructiveButton: "Yes"
        Text {
            variant: "body"
            text: "\"report-final-v2.pdf\" will be permanently deleted."
            color: Theme.textPrimary
            width: parent.implicitWidth - Theme.space6 * 2
        }
    }

    Text { variant: "heading2"; text: "Menu (with destructive item + separator)" }
    Button {
        text: "Open context menu"
        onClicked: contextMenu.popup()
    }

    Menu {
        id: contextMenu

        Q.ListModel {
            id: menuModel
            ListElement { label: "Open"; iconName: "nav-forward" }
            ListElement { label: "Rename"; iconName: "act-edit" }
            ListElement { separator: true }
            ListElement { label: "Delete"; iconName: "act-remove"; destructive: true }
            ListElement { label: "Disabled action"; enabled: false }
        }
        model: menuModel
    }

    Text { variant: "heading2"; text: "Popover" }
    Button {
        id: popoverButton
        text: "Open popover"
        onClicked: {
            // Anchor above the invoking button (M2.5 §5).
            popover.x = popoverButton.x
            popover.y = popoverButton.y - popover.height - Theme.space2
            popover.open()
        }
    }

    Popover {
        id: popover
        width: 260
        height: contentColumn.implicitHeight + Theme.space4 * 2

        Q.Column {
            id: contentColumn
            anchors.centerIn: parent
            spacing: Theme.space2
            width: parent.width - Theme.space4 * 2

            Text { variant: "heading3"; text: "Popover title"; color: Theme.textPrimary }
            Text {
                variant: "body"
                text: "Anchored floating surface. Dismisses on Esc or outside click."
                color: Theme.textSecondary
                wrapMode: Q.Text.WordWrap
                width: parent.width
            }
        }

    }
}
