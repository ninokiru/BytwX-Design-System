import QtQuick as Q
import BytwX.Core
import BytwX.Primitives

// Colors page — all semantic tokens (M2.2) rendered as swatches.
Q.Column {
    spacing: Theme.space4

    Text { variant: "heading1"; text: Theme.dark ? "Colors — Dark" : "Colors — Light" }

    Q.Grid {
        columns: 4
        columnSpacing: Theme.space3
        rowSpacing: Theme.space3

        Repeater {
            model: [
                "background", "surface", "surfaceSunken", "surfaceRaised",
                "surfaceOverlay", "textPrimary", "textSecondary", "textDisabled",
                "border", "borderStrong", "accent", "accentStrong",
                "accentMuted", "focusRing", "success", "warning",
                "error", "info"
            ]
            delegate: Q.Rectangle {
                id: swatch
                required property string modelData
                width: 200
                height: 88
                radius: Theme.radiusMd
                color: {
                    switch (modelData) {
                    case "background": return Theme.background
                    case "surface": return Theme.surface
                    case "surfaceSunken": return Theme.surfaceSunken
                    case "surfaceRaised": return Theme.surfaceRaised
                    case "surfaceOverlay": return Theme.surfaceOverlay
                    case "textPrimary": return Theme.textPrimary
                    case "textSecondary": return Theme.textSecondary
                    case "textDisabled": return Theme.textDisabled
                    case "border": return Theme.border
                    case "borderStrong": return Theme.borderStrong
                    case "accent": return Theme.accent
                    case "accentStrong": return Theme.accentStrong
                    case "accentMuted": return Theme.accentMuted
                    case "focusRing": return Theme.focusRing
                    case "success": return Theme.success
                    case "warning": return Theme.warning
                    case "error": return Theme.error
                    default: return Theme.info
                    }
                }
                border.width: 1
                border.color: Theme.border

                Column {
                    anchors.left: parent.left
                    anchors.bottom: parent.bottom
                    anchors.margins: Theme.space2
                    Text {
                        variant: "label"
                        text: swatch.modelData
                        color: Theme.dark ? Theme.textPrimary : "#FFFFFF"
                    }
                }
            }
        }
    }

    Text {
        variant: "caption"
        color: Theme.textSecondary
        text: "Raw hex values exist only in BytwX.Core (M2.2 rule 5)."
    }
}
