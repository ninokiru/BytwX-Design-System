import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.Tab (M2.7) — a single tab for QtQuick.Controls TabBar.
// Usage: TabBar { Tab { text: "One" } Tab { text: "Two"; closable: true } }
C.TabButton {
    id: tab

    property bool closable: false
    signal requestClose()

    implicitWidth: Math.max(label.implicitWidth + Theme.space4 * 2, 96)
    implicitHeight: 36

    hoverEnabled: true

    font.family: Theme.fontFamily
    font.pixelSize: Theme.sizeBody
    font.weight: checked ? Q.Font.Medium : Q.Font.Normal

    background: Q.Rectangle {
        color: "transparent"

        Q.Rectangle {
            anchors.fill: parent
            color: tab.hovered && !tab.checked ? Theme.interactiveHover : "transparent"
        }

        // Accent underline for the active tab (M2.5: hairline + accent).
        Q.Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            width: parent.width - Theme.space4
            height: 2
            radius: 1
            color: tab.checked ? Theme.accent : "transparent"
            Behavior on color { Q.ColorAnimation { duration: Theme.durationFast } }
        }
    }

    contentItem: Q.Row {
        spacing: Theme.space1

        Q.Text {
            id: label
            text: tab.text
            font: tab.font
            color: tab.checked ? Theme.textPrimary : Theme.textSecondary
            verticalAlignment: Q.Text.AlignVCenter
            elide: Q.Text.ElideRight
        }

        Icon {
            visible: tab.closable && (tab.hovered || tab.checked)
            name: "nav-close"
            size: 14
            color: Theme.textSecondary
            anchors.verticalCenter: parent.verticalCenter

            Q.MouseArea {
                anchors.fill: parent
                anchors.margins: -4
                cursorShape: Qt.PointingHandCursor
                onClicked: tab.requestClose()
            }
        }
    }
}
