import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core

// BytwX.Controls.Radio (M2.7) — circle indicator with accent dot;
// group-managed via autoExclusive.
C.RadioButton {
    id: root

    implicitHeight: Theme.controlHeight
    hoverEnabled: true

    font.family: Theme.fontFamily
    font.pixelSize: Theme.sizeBody

    indicator: Q.Rectangle {
        implicitWidth: 16
        implicitHeight: 16
        y: (root.height - height) / 2
        radius: Theme.radiusFull
        color: root.checked ? Theme.accent : Theme.surface
        border.width: root.checked || root.hovered ? 0 : 1
        border.color: root.hovered ? Theme.borderStrong : Theme.border
        opacity: root.enabled ? 1.0 : 0.4

        Q.Rectangle {
            anchors.centerIn: parent
            width: 6
            height: 6
            radius: Theme.radiusFull
            color: Theme.textOnAccent
            visible: root.checked
        }
    }

    contentItem: Q.Text {
        text: root.text
        font: root.font
        color: root.enabled ? Theme.textPrimary : Theme.textDisabled
        verticalAlignment: Q.Text.AlignVCenter
        leftPadding: root.text !== "" ? Theme.space2 : 0
    }
}
