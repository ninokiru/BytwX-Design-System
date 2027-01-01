import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core

// BytwX.Controls.Button (M2.7) — kind: filled | outlined | ghost | destructive
C.Button {
    id: root

    property string kind: "filled"

    implicitHeight: Theme.controlHeight
    implicitWidth: Math.max(label.implicitWidth + Theme.space5 * 2, 96)
    hoverEnabled: true

    font.family: Theme.fontFamily
    font.pixelSize: Theme.sizeButton
    font.weight: Q.Font.Medium

    readonly property bool _isFilled: kind === "filled"
    readonly property Q.color _fill: Theme.accent
    readonly property Q.color _hoverFill: Theme.accentStrong
    readonly property Q.color _text: _isFilled
        ? Theme.textOnAccent
        : (kind === "destructive" ? Theme.error : Theme.textPrimary)

    background: Q.Rectangle {
        radius: Theme.radiusSm
        color: root._isFilled
               ? (root.hovered || root.pressed ? root._hoverFill : root._fill)
               : "transparent"
        border.width: root.kind === "outlined" || root.kind === "destructive" ? 1 : 0
        border.color: root.kind === "destructive" ? Theme.error : Theme.borderStrong
        opacity: root.enabled ? 1.0 : 0.4

        // hover / press washes on non-filled kinds (M2.8 §3)
        Q.Rectangle {
            anchors.fill: parent
            radius: parent.radius
            color: root.pressed ? Theme.interactivePress : Theme.interactiveHover
            visible: !root._isFilled && (root.hovered || root.pressed)
        }
    }

    contentItem: Q.Text {
        id: label
        text: root.text
        font: root.font
        color: root._text
        horizontalAlignment: Q.Text.AlignHCenter
        verticalAlignment: Q.Text.AlignVCenter
        elide: Q.Text.ElideRight
    }
}
