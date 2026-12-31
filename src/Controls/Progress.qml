import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core

// BytwX.Controls.Progress (M2.7) — determinate bar; indeterminate when
// `indeterminate` is set (value ignored).
C.ProgressBar {
    id: root

    implicitWidth: 200
    implicitHeight: 6

    background: Q.Rectangle {
        radius: 3
        color: Theme.surfaceSunken
        border.width: 1
        border.color: Theme.border
    }

    contentItem: Q.Item {
        clip: true

        Q.Rectangle {
            width: root.indeterminate
                   ? parent.width / 3
                   : root.position * parent.width
            height: parent.height
            radius: 3
            color: Theme.accent

            Q.SequentialAnimation on x {
                running: root.indeterminate && root.visible
                loops: Q.Animation.Infinite
                Q.NumberAnimation { from: -root.width / 3; to: root.width; duration: 900 }
            }
        }
    }
}
