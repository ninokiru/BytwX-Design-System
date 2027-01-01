import QtQuick as Q
import BytwX.Core

// BytwX.Controls.Loading (M2.7) — spinner for >300 ms work (M2.8 §1).
// Reduced motion: static ring with pulsing opacity instead of rotation.
Q.Item {
    id: root

    property int size: 24
    property int lineWidth: 2

    width: size
    height: size

    Q.Item {
        id: ring
        anchors.centerIn: parent
        width: parent.size
        height: parent.size
        rotation: 0

        Q.Canvas {
            id: arc
            anchors.fill: parent
            onPaint: {
                var ctx = getContext("2d")
                ctx.clearRect(0, 0, width, height)
                ctx.strokeStyle = Theme.accent.toString()
                ctx.lineWidth = root.lineWidth
                ctx.lineCap = "round"
                ctx.beginPath()
                ctx.arc(width / 2, height / 2,
                        width / 2 - root.lineWidth,
                        -Math.PI / 2, -Math.PI / 2 + Math.PI * 1.25)
                ctx.stroke()
            }
        }

        Q.Rectangle {
            // Track ring (full circle, subtle).
            anchors.centerIn: parent
            width: parent.width - root.lineWidth * 2
            height: width
            radius: Theme.radiusFull
            color: "transparent"
            border.width: root.lineWidth
            border.color: Theme.surfaceSunken
            z: -1
        }

        RotationAnimation on rotation {
            from: 0
            to: 360
            duration: 900
            loops: Q.Animation.Infinite
            running: root.visible && !Theme.reducedMotion
        }

        Q.SequentialAnimation on opacity {
            running: root.visible && Theme.reducedMotion
            loops: Q.Animation.Infinite
            Q.NumberAnimation { from: 1.0; to: 0.4; duration: 600 }
            Q.NumberAnimation { from: 0.4; to: 1.0; duration: 600 }
        }
    }

    onVisibleChanged: arc.requestPaint()
    Q.Component.onCompleted: arc.requestPaint()
}
