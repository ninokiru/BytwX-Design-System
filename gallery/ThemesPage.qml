import QtQuick as Q
import QtQuick.Layouts as L
import BytwX.Core
import BytwX.Primitives
import BytwX.Controls

// Themes page — live theme engine controls (M2.9 §4).
Q.Column {
    spacing: Theme.space4

    Text { variant: "heading1"; text: "Themes" }

    Text { variant: "heading2"; text: "Mode" }
    L.RowLayout {
        spacing: Theme.space4
        Radio {
            text: "Light"
            checked: Theme.mode === "light"
            onClicked: Theme.mode = "light"
        }
        Radio {
            text: "Dark"
            checked: Theme.mode === "dark"
            onClicked: Theme.mode = "dark"
        }
        Radio {
            text: "System (currently " + (Theme.systemPrefersDark ? "dark" : "light") + ")"
            checked: Theme.mode === "system"
            onClicked: Theme.mode = "system"
        }
    }

    Text { variant: "heading2"; text: "Accent" }
    Q.Grid {
        columns: 6
        columnSpacing: Theme.space2
        rowSpacing: Theme.space2

        Repeater {
            model: ["teal", "blue", "violet", "green", "amber", "red",
                    "pink", "cyan", "lime", "orange", "indigo", "slate"]

            delegate: Q.Rectangle {
                id: accentSwatch
                required property string modelData
                width: 88
                height: 48
                radius: Theme.radiusMd
                color: Theme.accentName === modelData ? Theme.accent : Theme.surfaceRaised
                border.width: Theme.accentName === modelData ? 2 : 1
                border.color: Theme.accentName === modelData ? Theme.textPrimary : Theme.border

                Text {
                    anchors.centerIn: parent
                    variant: "caption"
                    text: accentSwatch.modelData
                    color: Theme.textPrimary
                }

                Q.MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: Theme.accentName = accentSwatch.modelData
                }
            }
        }
    }

    Text { variant: "heading2"; text: "Density" }
    L.RowLayout {
        spacing: Theme.space4
        Radio {
            text: "Compact (32px)"
            checked: Theme.density === "compact"
            onClicked: Theme.density = "compact"
        }
        Radio {
            text: "Comfortable (40px)"
            checked: Theme.density === "comfortable"
            onClicked: Theme.density = "comfortable"
        }
    }

    Text { variant: "heading2"; text: "Text scale — " + Theme.textScale.toFixed(2) + "×" }
    Slider {
        width: 320
        from: 0.9
        to: 1.5
        stepSize: 0.05
        value: Theme.textScale
        onMoved: Theme.textScale = value
    }

    Text { variant: "heading2"; text: "Accessibility (M2.10)" }
    Checkbox {
        text: "Reduced motion"
        checked: Theme.reducedMotion
        onClicked: Theme.reducedMotion = !Theme.reducedMotion
    }
    Checkbox {
        text: "High contrast"
        checked: Theme.highContrast
        onClicked: Theme.highContrast = !Theme.highContrast
    }

    Divider { width: 400 }

    Text {
        variant: "caption"
        color: Theme.textSecondary
        text: "Hosts bind these to org.bytwx.Settings keys theme.* (M2.9 §4). Contrast is verified in runtime tests."
    }
}
