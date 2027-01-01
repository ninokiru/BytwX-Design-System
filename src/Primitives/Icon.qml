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
    // Declared via alias: a property literally named `color` of type `color`
    // is rejected by the Qt 6.10 QML compiler ("color is not a type").
    // Use Q.color since QtQuick is imported as Q.
    property Q.color iconColor: Theme.textPrimary
    property alias color: root.iconColor

    width: size
    height: size
    opacity: image.status === Q.Image.Ready ? 1 : 0

    Q.Image {
        id: image
        anchors.fill: parent
        // Icons are bundled as qt_add_qml_module RESOURCES with relative paths
        // ("icons/src/*.svg"), so they live at the module qrc root:
        // /BytwX/Primitives/icons/src/<name>.svg. This file sits two levels
        // deeper (src/Primitives/), hence "../../" (M2.6).
        source: root.name !== ""
                ? Qt.resolvedUrl("../../icons/src/" + root.name + ".svg") : ""
        sourceSize: Qt.size(root.size * 2, root.size * 2)
        fillMode: Q.Image.PreserveAspectFit
        asynchronous: true
    }

    FX.MultiEffect {
        anchors.fill: parent
        source: image
        colorizationColor: root.iconColor
        colorization: 1.0
    }
}
