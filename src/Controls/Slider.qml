import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core

// BytwX.Controls.Slider (M2.7) — used by volume/brightness (M1.2).
C.Slider {
    id: root

    implicitHeight: 28
    hoverEnabled: true

    background: Q.Rectangle {
        x: root.leftPadding
        y: (root.height - height) / 2
        width: root.availableWidth
        height: 4
        radius: 2
        color: Theme.surfaceSunken
        border.width: 1
        border.color: Theme.border

        Q.Rectangle {
            width: root.visualPosition * parent.width
            height: parent.height
            radius: 2
            color: root.pressed ? Theme.accentStrong : Theme.accent
        }
    }

    handle: Q.Rectangle {
        x: root.leftPadding + root.visualPosition * root.availableWidth - width / 2
        y: (root.height - height) / 2
        width: 16
        height: 16
        radius: Theme.radiusFull
        color: Theme.surfaceRaised
        border.width: root.hovered || root.pressed ? 2 : 1
        border.color: root.pressed ? Theme.accentStrong : Theme.accent
    }
}
