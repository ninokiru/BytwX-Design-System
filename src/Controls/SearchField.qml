import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.SearchField (M2.7) — TextField with leading search icon;
// Esc clears and returns focus to the field.
TextField {
    id: root

    leftPadding: 32

    Q.Keys.onEscapePressed: {
        root.clear()
        root.forceActiveFocus()
    }

    Icon {
        name: "nav-search"
        size: 16
        color: Theme.textSecondary
        x: Theme.space3
        anchors.verticalCenter: parent.verticalCenter
    }
}
