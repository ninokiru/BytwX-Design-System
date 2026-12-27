import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core

// BytwX.Controls.Switch (M2.7) — pill toggle, radius-full per M2.5 §1.
C.Switch {
    id: root

    implicitHeight: Theme.controlHeight
    hoverEnabled: true

    indicator: Q.Rectangle {
        implicitWidth: 40
        implicitHeight: 20
        y: (root.height - height) / 2
        radius: Theme.radiusFull
        color: root.checked
               ? (root.pressed ? Theme.accentStrong : Theme.accent)
               : Theme.surfaceSunken
        border.width: root.checked ? 0 : 1
        border.color: root.hovered && !root.checked ? Theme.borderStrong : Theme.border
        opacity: root.enabled ? 1.0 : 0.4
        Behavior on color { Q.ColorAnimation { duration: Theme.durationFast } }

        Q.Rectangle {
            x: root.checked ? parent.width - width - 2 : 2
            y: (parent.height - height) / 2
            width: 16
            height: 16
            radius: Theme.radiusFull
            color: root.checked ? Theme.textOnAccent : Theme.textSecondary
            Behavior on x { Q.NumberAnimation { duration: Theme.durationFast } }
        }
    }
}
