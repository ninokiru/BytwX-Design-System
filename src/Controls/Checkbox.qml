import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core

// BytwX.Controls.Checkbox (M2.7) — 16px indicator, radius-xs, check drawn on Canvas.
C.CheckBox {
    id: root

    implicitHeight: Theme.controlHeight
    hoverEnabled: true

    font.family: Theme.fontFamily
    font.pixelSize: Theme.sizeBody

    indicator: Q.Rectangle {
        implicitWidth: 16
        implicitHeight: 16
        y: (root.height - height) / 2
        radius: Theme.radiusXs
        color: root.checked ? Theme.accent : Theme.surface
        border.width: root.checked || root.hovered ? 0 : 1
        border.color: root.hovered ? Theme.borderStrong : Theme.border
        opacity: root.enabled ? 1.0 : 0.4

        Q.Canvas {
            anchors.fill: parent
            visible: root.checked
            onPaint: {
                var ctx = getContext("2d")
                ctx.clearRect(0, 0, width, height)
                ctx.strokeStyle = Theme.textOnAccent.toString()
                ctx.lineWidth = 2
                ctx.lineCap = "round"
                ctx.lineJoin = "round"
                ctx.beginPath()
                ctx.moveTo(4, 8.5)
                ctx.lineTo(7, 11.5)
                ctx.lineTo(12.5, 5)
                ctx.stroke()
            }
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
