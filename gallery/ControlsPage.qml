import QtQuick as Q
import QtQuick.Layouts as L
import BytwX.Core
import BytwX.Primitives
import BytwX.Controls

// Controls page — state matrix for the P0 control set (M2.7, M2.11).
Q.Column {
    spacing: Theme.space4

    Text { variant: "heading1"; text: "Controls" }

    Text { variant: "heading2"; text: "Button — kinds" }
    L.RowLayout {
        spacing: Theme.space3
        Button { text: "Filled" }
        Button { text: "Outlined"; kind: "outlined" }
        Button { text: "Ghost"; kind: "ghost" }
        Button { text: "Delete"; kind: "destructive" }
        Button { text: "Disabled"; enabled: false }
    }

    Text { variant: "heading2"; text: "Switch" }
    L.RowLayout {
        spacing: Theme.space4
        Column {
            spacing: 2
            Switch { checked: true }
            Text { variant: "captionSmall"; text: "checked"; color: Theme.textSecondary }
        }
        Column {
            spacing: 2
            Switch { checked: false }
            Text { variant: "captionSmall"; text: "unchecked"; color: Theme.textSecondary }
        }
        Column {
            spacing: 2
            Switch { enabled: false }
            Text { variant: "captionSmall"; text: "disabled"; color: Theme.textSecondary }
        }
    }

    Text { variant: "heading2"; text: "Checkbox" }
    L.RowLayout {
        spacing: Theme.space4
        Checkbox { text: "Checked"; checked: true }
        Checkbox { text: "Unchecked" }
        Checkbox { text: "Disabled"; enabled: false }
    }

    Text { variant: "heading2"; text: "TextField" }
    L.RowLayout {
        spacing: Theme.space4
        Column {
            spacing: 2
            TextField { placeholderText: "Enter text…" }
            Text { variant: "captionSmall"; text: "default"; color: Theme.textSecondary }
        }
        Column {
            spacing: 2
            TextField { placeholderText: "With value"; text: "Hello BytwX" }
            Text { variant: "captionSmall"; text: "clear button"; color: Theme.textSecondary }
        }
        Column {
            spacing: 2
            TextField { placeholderText: "Error state"; errorText: "Required" }
            Text { variant: "captionSmall"; text: "error: " + "Required"; color: Theme.error }
        }
    }

    Text { variant: "heading2"; text: "Slider" }
    Slider {
        width: 320
        from: 0
        to: 100
        value: 60
    }
}
