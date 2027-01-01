import QtQuick as Q
import QtQuick.Controls as C
import QtQuick.Layouts as L
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.Dialog (M2.7) — modal, elevation 3, destructive styling.
// Show standard buttons via standardButtons; mark one as destructive with
// destructiveButton ("Ok" | "Yes" | "Apply") to apply error coloring.
C.Dialog {
    id: root

    property string destructiveButton: ""

    anchors.centerIn: parent
    modal: true
    dim: true
    closePolicy: C.Popup.CloseOnEscape

    implicitWidth: Math.max(implicitContentWidth + Theme.space6 * 2, 360)
    padding: Theme.space6

    background: Surface {
        elevation: 3
        radius: Theme.radiusLg
    }

    header: Text {
        variant: "heading2"
        text: root.title
        color: Theme.textPrimary
        leftPadding: root.padding
        topPadding: Theme.space6
    }

    footer: L.RowLayout {
        spacing: Theme.space3
        anchors.margins: root.padding

        Q.Item { L.Layout.fillWidth: true }

        Button {
            visible: root.standardButtons & C.Dialog.Ok
            text: qsTr("OK")
            kind: root.destructiveButton === "Ok" ? "destructive" : "filled"
            onClicked: root.click(C.Dialog.Ok)
        }
        Button {
            visible: root.standardButtons & C.Dialog.Yes
            text: qsTr("Yes")
            kind: root.destructiveButton === "Yes" ? "destructive" : "filled"
            onClicked: root.click(C.Dialog.Yes)
        }
        Button {
            visible: root.standardButtons & C.Dialog.Apply
            text: qsTr("Apply")
            kind: root.destructiveButton === "Apply" ? "destructive" : "outlined"
            onClicked: root.click(C.Dialog.Apply)
        }
        Button {
            visible: root.standardButtons & C.Dialog.No
            text: qsTr("No")
            kind: "outlined"
            onClicked: root.click(C.Dialog.No)
        }
        Button {
            visible: root.standardButtons & C.Dialog.Cancel
            text: qsTr("Cancel")
            kind: "outlined"
            onClicked: root.click(C.Dialog.Cancel)
        }
        Button {
            visible: root.standardButtons & C.Dialog.Close
            text: qsTr("Close")
            kind: "outlined"
            onClicked: root.click(C.Dialog.Close)
        }
    }

    // Activate a standard button programmatically (footer buttons and tests
    // both route through this). Accept-affirmative buttons emit accepted(),
    // dismissive ones emit rejected(), then the dialog closes (M2.7).
    function click(button: int): void {
        switch (button) {
        case C.Dialog.Ok:
        case C.Dialog.Yes:
        case C.Dialog.Apply:
            root.accept()
            break
        case C.Dialog.Cancel:
        case C.Dialog.No:
        case C.Dialog.Close:
            root.reject()
            break
        }
    }
}
