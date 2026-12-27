import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core
import BytwX.Primitives
import BytwX.Controls

// Gallery shell: sidebar navigation + page loader (M2.11).
// Uses QtQuick.Controls for gallery chrome only — specimens are pure BytwX.
C.ApplicationWindow {

    readonly property var pages: [
        { "title": "Colors", "source": Qt.resolvedUrl("ColorsPage.qml") },
        { "title": "Typography", "source": Qt.resolvedUrl("TypographyPage.qml") },
        { "title": "Spacing", "source": Qt.resolvedUrl("SpacingPage.qml") },
        { "title": "Primitives", "source": Qt.resolvedUrl("PrimitivesPage.qml") },
        { "title": "Icons", "source": Qt.resolvedUrl("IconsPage.qml") },
        { "title": "Controls", "source": Qt.resolvedUrl("ControlsPage.qml") },
        { "title": "Overlays", "source": Qt.resolvedUrl("OverlaysPage.qml") },
        { "title": "Navigation", "source": Qt.resolvedUrl("NavigationPage.qml") },
        { "title": "Themes", "source": Qt.resolvedUrl("ThemesPage.qml") }
    ]

    id: galleryRoot

    visible: true
    width: 1100
    height: 720
    title: "BytwX Gallery"
    color: Theme.background

    Q.Row {
        anchors.fill: parent

        // Sidebar
        Rectangle {
            width: 220
            color: Theme.surface
            Q.Column {
                anchors.fill: parent
                anchors.margins: Theme.space4
                spacing: Theme.space2

                Text {
                    variant: "heading3"
                    text: "BytwX Gallery"
                    color: Theme.textPrimary
                }
                Text {
                    variant: "caption"
                    text: "Design System preview"
                    color: Theme.textSecondary
                }
                Q.Item { width: 1; height: Theme.space2 }
                Repeater {
                    model: galleryRoot.pages
                    delegate: C.Button {
                        required property var modelData
                        required property int index
                        width: parent.width
                        text: modelData.title
                        onClicked: content.source = modelData.source
                    }
                }
                Q.Item { width: 1; height: Theme.space4 }
                C.Button {
                    text: Theme.mode === "light" ? "Switch to Dark" : "Switch to Light"
                    onClicked: Theme.mode = (Theme.mode === "light" ? "dark" : "light")
                }
            }
        }

        // Content
        Rectangle {
            width: parent.width - 220
            color: Theme.background
            Q.Flickable {
                id: flick
                anchors.fill: parent
                contentWidth: width
                contentHeight: content.height + Theme.space8
                clip: true
                Loader {
                    id: content
                    x: Theme.space6
                    y: Theme.space6
                    width: flick.width - Theme.space12
                    source: galleryRoot.pages[0].source
                }
            }
            C.ScrollBar.vertical: C.ScrollBar {}
        }
    }
}
