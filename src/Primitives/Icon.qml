import QtQuick as Q
import QtQuick.Effects as FX
import BytwX.Core

// BytwX.Primitives.Icon — renders a bytwx-icons asset by name (Phase-2/M2.6).
// The SVG set is monochrome; `color` is applied via colorization so icons
// follow text tokens (currentColor behavior).
Q.Item {
    id: root

    // Icon id per M2.6 naming, e.g. "nav-close", "st-success".
    property string name: ""
    property int size: 24
    property color color: Theme.textPrimary

    width: size
    height: size
    opacity: image.status === Q.Image.Ready ? 1 : 0

    Q.Image {
        id: image
        anchors.fill: parent
        source: root.name !== ""
                ? Qt.resolvedUrl("icons/src/" + root.name + ".svg") : ""
        sourceSize: Qt.size(root.size * 2, root.size * 2)
        fillMode: Q.Image.PreserveAspectFit
        asynchronous: true
    }

    FX.MultiEffect {
        anchors.fill: parent
        source: image
        colorizationColor: root.color
        colorization: 1.0
    }
}
