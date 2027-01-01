import QtQuick as Q
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.OSD (M2.7 / M2.8 §4) — volume/brightness/workspace overlay.
// show(iconName, level01): layer-6 overlay, fades in base, holds, fades out.
// showText(text) renders a text OSD (e.g. workspace name).
// Reduced motion: transitions are instant (Theme durations collapse).
Q.Item {
    id: root

    anchors.fill: parent
    visible: osdSurface.opacity > 0.01
    z: 999

    // Exposed for tests / consumers that need to inspect OSD internals.
    property alias osdSurface: osdSurface
    property alias barTrack: barTrack

    readonly property int _holdMs: 800

    function show(iconName: string, level01: real): void {
        icon.name = iconName
        label.visible = false
        barTrack.visible = true
        barTrack.value = Math.min(1, Math.max(0, level01))
        applyOpacity(1)
        hideTimer.restart()
    }

    function showText(text: string): void {
        icon.name = ""
        label.text = text
        label.visible = true
        barTrack.visible = false
        applyOpacity(1)
        hideTimer.restart()
    }

    // Show must be synchronous (OSD reflects state changes immediately);
    // the hide path animates through the opacity Behavior (M2.8 §4).
    function applyOpacity(value: real): void {
        fadeBehavior.enabled = false
        osdSurface.opacity = value
        fadeBehavior.enabled = true
    }

    Surface {
        id: osdSurface
        anchors.centerIn: parent
        width: 140
        height: 140
        radius: Theme.radiusLg
        elevation: 3
        color: Theme.surfaceOverlay

        opacity: 0
        Q.Behavior on opacity {
            id: fadeBehavior
            Q.NumberAnimation {
                duration: Theme.reducedMotion ? 0 : Theme.durationBase
            }
        }

        Q.Column {
            anchors.centerIn: parent
            spacing: Theme.space3

            Icon {
                id: icon
                anchors.horizontalCenter: parent.horizontalCenter
                name: ""
                size: 40
                color: Theme.textPrimary
                visible: name !== ""
            }

            Text {
                id: label
                variant: "heading3"
                anchors.horizontalCenter: parent.horizontalCenter
                color: Theme.textPrimary
                visible: false
            }

            Q.Rectangle {
                id: barTrack
                visible: false
                width: 100
                height: 6
                radius: 3
                color: Theme.surfaceSunken
                border.width: 1
                border.color: Theme.border
                anchors.horizontalCenter: parent.horizontalCenter

                property real value: 0

                Q.Rectangle {
                    width: Math.max(0, Math.min(1, barTrack.value)) * barTrack.width
                    height: parent.height
                    radius: 3
                    color: Theme.accent
                    Q.Behavior on width {
                        Q.NumberAnimation { duration: Theme.durationFast }
                    }
                }
            }
        }
    }

    Q.Timer {
        id: hideTimer
        interval: root._holdMs
        onTriggered: osdSurface.opacity = 0
    }
}
