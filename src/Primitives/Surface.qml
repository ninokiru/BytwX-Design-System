import QtQuick as Q
import QtQuick.Effects as FX
import BytwX.Core

// BytwX.Primitives.Surface — elevation container (Phase-2/M2.5 §3).
// elevation: 0 base (surface) · 1 raised (popover/tooltip) ·
//            2 flyout (menus/panels) · 3 overlay (dialogs/OSD)
Q.Rectangle {
    id: root

    property int elevation: 0
    property bool bordered: false

    radius: 0
    color: {
        switch (elevation) {
        case 3: return Theme.surfaceOverlay
        case 2:
        case 1: return Theme.surfaceRaised
        default: return Theme.surface
        }
    }
    border.width: bordered ? 1 : 0
    border.color: Theme.border

    // Soft ambient shadow per M2.5 §3; skipped at e0.
    layer.enabled: elevation > 0
    FX.MultiEffect {
        anchors.fill: parent
        source: root
        shadowEnabled: root.elevation > 0
        shadowBlur: root.elevation === 3 ? 0.9 : root.elevation === 2 ? 0.7 : 0.5
        shadowColor: root.darkShadowColor
        shadowVerticalOffset: root.elevation * 2 + 2
    }

    // Dark theme deepens shadows (M2.5 §3).
    readonly property Q.color darkShadowColor: Theme.dark
        ? Qt.rgba(0, 0, 0, 0.30 + root.elevation * 0.06)
        : Qt.rgba(0, 0, 0, 0.24 + root.elevation * 0.06)
}
