import QtQuick as Q
import BytwX.Core
import BytwX.Primitives

// Spacing page — scale visualization + control heights (M2.4).
Q.Column {
    spacing: Theme.space4

    Text { variant: "heading1"; text: "Spacing & Layout" }

    Repeater {
        model: [
            { "t": "space1", "v": Theme.space1 },
            { "t": "space2", "v": Theme.space2 },
            { "t": "space3", "v": Theme.space3 },
            { "t": "space4", "v": Theme.space4 },
            { "t": "space5", "v": Theme.space5 },
            { "t": "space6", "v": Theme.space6 },
            { "t": "space8", "v": Theme.space8 },
            { "t": "space10", "v": Theme.space10 },
            { "t": "space12", "v": Theme.space12 },
            { "t": "space16", "v": Theme.space16 }
        ]
        delegate: Q.Row {
            required property var modelData
            spacing: Theme.space3
            Text {
                variant: "label"
                text: modelData.t + " = " + modelData.v + "px"
                width: 140
                color: Theme.textSecondary
            }
            Q.Rectangle {
                width: modelData.v
                height: 16
                radius: 2
                color: Theme.accent
            }
        }
    }

    Divider { width: 400 }

    Q.Row {
        spacing: Theme.space4
        Q.Rectangle {
            width: 160; height: Theme.controlHeight
            radius: Theme.radiusSm
            color: Theme.surfaceRaised
            border.width: 1; border.color: Theme.border
            Text { anchors.centerIn: parent; variant: "button"; text: "control " + Theme.controlHeight }
        }
        Q.Rectangle {
            width: 160; height: Theme.panelHeight
            radius: Theme.radiusSm
            color: Theme.surfaceRaised
            border.width: 1; border.color: Theme.border
            Text { anchors.centerIn: parent; variant: "button"; text: "panel " + Theme.panelHeight }
        }
    }
}
