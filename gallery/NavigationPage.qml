import QtQuick as Q
import QtQuick.Layouts as L
import BytwX.Core
import BytwX.Primitives
import BytwX.Controls
import BytwX.Layout

// Navigation page — Sidebar + Tab + NavigationBar specimens (M2.7).
Q.Column {
    spacing: Theme.space4

    Text { variant: "heading1"; text: "Navigation" }

    Text { variant: "heading2"; text: "Sidebar (collapsible)" }
    Q.Row {
        spacing: Theme.space4

        Sidebar {
            id: sidebar
            height: 260
            model: [
                { title: "System", section: true },
                { title: "Displays", iconName: "set-display" },
                { title: "Sound", iconName: "set-sound" },
                { title: "Power", iconName: "set-power" },
                { title: "Network", section: true },
                { title: "Wi-Fi", iconName: "set-network" },
                { title: "Bluetooth", iconName: "st-info" }
            ]
            currentIndex: 1
        }

        Column {
            spacing: Theme.space2
            Button {
                text: sidebar.collapsed ? "Expand" : "Collapse"
                onClicked: sidebar.collapsed = !sidebar.collapsed
            }
            Text {
                variant: "caption"
                color: Theme.textSecondary
                text: "selected: " + (sidebar.currentIndex >= 0 ? sidebar.currentIndex : "none")
            }
        }
    }

    Text { variant: "heading2"; text: "Tabs (closable)" }
    C.TabBar {
        id: tabBar
        Tab { text: "Editor" }
        Tab { text: "Terminal"; closable: true }
        Tab { text: "Docs"; closable: true }
    }

    Text { variant: "heading2"; text: "Navigation bar (compact mode)" }
    NavigationBar {
        width: 480
        model: [
            { title: "Home", iconName: "nav-home" },
            { title: "Files", iconName: "app-files" },
            { title: "Photos", iconName: "app-photos" },
            { title: "Settings", iconName: "app-settings" }
        ]
        currentIndex: 0
    }
}
