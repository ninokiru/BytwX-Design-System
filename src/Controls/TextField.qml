import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.TextField (M2.7) — surface-sunken input, error slot,
// clear button (nav-close icon).
C.TextField {
    id: root

    property string errorText: ""

    implicitHeight: Theme.controlHeight
    implicitWidth: 220
    hoverEnabled: true
    selectByMouse: true

    font.family: Theme.fontFamily
    font.pixelSize: Theme.sizeBody
    color: enabled ? Theme.textPrimary : Theme.textDisabled
    placeholderTextColor: Theme.textDisabled
    selectionColor: Theme.accent
    selectedTextColor: Theme.textOnAccent

    background: Q.Rectangle {
        radius: Theme.radiusSm
        color: Theme.surfaceSunken
        border.width: 1
        border.color: {
            if (root.errorText !== "") return Theme.error
            if (root.activeFocus) return Theme.accent
            if (root.hovered) return Theme.borderStrong
            return Theme.border
        }
    }

    Icon {
        id: clearButton
        visible: root.text !== "" && root.enabled
        name: "nav-close"
        size: 16
        color: Theme.textSecondary
        anchors.right: parent.right
        anchors.rightMargin: Theme.space3
        anchors.verticalCenter: parent.verticalCenter

        Q.MouseArea {
            anchors.fill: parent
            anchors.margins: -Theme.space2
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                root.clear()
                root.forceActiveFocus()
            }
        }
    }
}
