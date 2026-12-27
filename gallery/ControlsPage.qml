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

    Text { variant: "heading2"; text: "Radio (auto-exclusive)" }
    Q.Column {
        spacing: 0
        Radio { text: "Wireless"; checked: true }
        Radio { text: "Wired" }
        Radio { text: "Off" }
    }

    Text { variant: "heading2"; text: "Dropdown" }
    Dropdown {
        textRole: "label"
        model: [
            { label: "Automatic", value: "auto" },
            { label: "Balanced", value: "balanced" },
            { label: "Performance", value: "performance" },
            { label: "Power saver", value: "saver" }
        ]
        currentIndex: 0
    }

    Text { variant: "heading2"; text: "Card & Group" }
    Q.Row {
        spacing: Theme.space4
        Card {
            width: 240
            title: "Card title"
            Text {
                variant: "body"
                text: "Bordered surface with header and content slots."
                color: Theme.textSecondary
                wrapMode: Q.Text.WordWrap
                width: parent.width
            }
        }
        Group {
            width: 240
            title: "GROUP LABEL"
            Text {
                variant: "body"
                text: "Sunken surface for settings sections."
                color: Theme.textSecondary
                wrapMode: Q.Text.WordWrap
                width: parent.width
            }
        }
    }

    Text { variant: "heading2"; text: "Progress & Loading" }
    Q.Column {
        spacing: Theme.space3
        Progress { width: 320; value: 0.7 }
        Progress { width: 320; indeterminate: true }
        L.RowLayout {
            spacing: Theme.space3
            Loading { size: 24 }
            Text { variant: "body"; text: "Working…"; color: Theme.textSecondary }
        }
    }

    Text { variant: "heading2"; text: "Toast & Banner" }
    Q.Column {
        spacing: Theme.space3
        L.RowLayout {
            spacing: Theme.space3
            Button {
                text: "Show toast"
                onClicked: galleryToast.show("File saved to Documents", "Open")
            }
            Button {
                text: "Show OSD"
                onClicked: galleryOsd.show("set-sound", 0.7)
            }
        }
        Banner { width: 420; kind: "info"; message: "Updates available — restart to apply." }
        Banner { width: 420; kind: "warning"; message: "Battery below 15%." }
        Banner { width: 420; kind: "error"; message: "Update failed — checksum mismatch."; dismissible: false }
    }

    Toast {
        id: galleryToast
        anchors.centerIn: parent
    }

    OSD {
        id: galleryOsd
    }
}
