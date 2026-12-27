import QtQuick as Q
import BytwX.Core
import BytwX.Primitives

// Primitives page — Text/Icon/Divider/Surface specimens (M2.7).
Q.Column {
    spacing: Theme.space4

    Text { variant: "heading1"; text: "Primitives" }

    // Surface elevation stack
    Text { variant: "heading2"; text: "Surface — elevation" }
    Q.Row {
        spacing: Theme.space4
        Repeater {
            model: [0, 1, 2, 3]
            delegate: Surface {
                required property int modelData
                width: 140
                height: 90
                radius: Theme.radiusMd
                elevation: modelData
                Text {
                    anchors.centerIn: parent
                    variant: "label"
                    text: "e" + parent.modelData
                    color: Theme.textSecondary
                }
            }
        }
    }

    Divider { width: 400; orientation: Qt.Horizontal }

    // Divider samples
    Text { variant: "heading2"; text: "Divider" }
    Surface {
        width: 400
        height: 80
        radius: Theme.radiusMd
        elevation: 0
        Column {
            anchors.centerIn: parent
            spacing: Theme.space2
            width: parent.width - Theme.space8
            Text { variant: "body"; text: "Above divider" }
            Divider { width: parent.width }
            Text { variant: "body"; text: "Below divider" }
        }
    }

    // Icon samples
    Text { variant: "heading2"; text: "Icon — sizes" }
    Q.Row {
        spacing: Theme.space4
        Repeater {
            model: [16, 20, 24, 32, 48]
            delegate: Q.Column {
                required property int modelData
                spacing: Theme.space1
                Icon { name: "st-success"; size: modelData; anchors.horizontalCenter: parent.horizontalCenter }
                Text { variant: "captionSmall"; text: modelData + "px"; color: Theme.textSecondary }
            }
        }
    }
}
