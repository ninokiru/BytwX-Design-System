import QtQuick as Q
import BytwX.Core

// BytwX.Primitives.Text — type-scale token wrapper (Phase-2/M2.3).
// variant: display | heading1 | heading2 | heading3 | body | bodyStrong |
//          label | caption | captionSmall | button | mono
Q.Text {
    id: root

    property string variant: "body"

    font.family: variant === "mono" ? Theme.fontFamilyMono : Theme.fontFamily
    font.pixelSize: {
        switch (variant) {
        case "display": return Theme.sizeDisplay
        case "heading1": return Theme.sizeHeading1
        case "heading2": return Theme.sizeHeading2
        case "heading3": return Theme.sizeHeading3
        case "label": return Theme.sizeLabel
        case "caption": return Theme.sizeCaption
        case "captionSmall": return Theme.sizeCaptionSmall
        case "button": return Theme.sizeButton
        case "mono": return Theme.sizeMono
        default: return Theme.sizeBody
        }
    }
    font.weight: {
        switch (variant) {
        case "display":
        case "heading1":
        case "heading2":
        case "heading3": return Q.Font.DemiBold
        case "bodyStrong":
        case "label":
        case "button": return Q.Font.Medium
        default: return Q.Font.Normal
        }
    }
    color: Theme.textPrimary
}
