import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core
import BytwX.Primitives

// BytwX.Layout.Sidebar (M2.7) — navigation sidebar with sections,
// collapsible per M2.4 §5 breakpoints.
//
// model: [{ title, iconName?, section? }] — rows with a section title render
// as non-interactive headers. currentIndex selects the active row.
C.Control {
    id: root

    property var model: []
    property int currentIndex: -1
    property bool collapsed: false
    property int explicitWidth: 240

    signal activated(int index)

    implicitWidth: collapsed ? 56 : explicitWidth
    implicitHeight: 400

    background: Surface {
        elevation: 0
        bordered: true
        radius: 0
    }

    contentItem: C.ListView {
        id: list
        clip: true
        model: root.model
        spacing: 2
        currentIndex: root.currentIndex

        delegate: Q.ItemDelegate {
            id: row

            required property var modelData
            required property int index
            readonly property bool isSection: modelData.section === true

            width: list.width
            height: isSection ? 32 : 36
            enabled: !isSection

            background: Q.Rectangle {
                radius: Theme.radiusSm
                color: row.index === root.currentIndex
                       ? Theme.accentMuted
                       : (row.hovered ? Theme.interactiveHover : "transparent")
                visible: !row.isSection
                Behavior on color { Q.ColorAnimation { duration: Theme.durationFast } }
            }

            contentItem: Q.Row {
                spacing: Theme.space2

                Icon {
                    visible: !row.isSection && row.modelData.iconName !== undefined && !root.collapsed
                    name: row.modelData.iconName ?? ""
                    size: 16
                    color: row.index === root.currentIndex ? Theme.accent : Theme.textSecondary
                    anchors.verticalCenter: parent.verticalCenter
                }

                Text {
                    variant: row.isSection ? "label" : "body"
                    text: row.isSection ? row.modelData.title : row.modelData.title
                    color: row.isSection ? Theme.textDisabled : Theme.textPrimary
                    elide: Q.Text.ElideRight
                    width: root.collapsed ? 0 : undefined
                    visible: !root.collapsed
                    verticalAlignment: Q.Text.AlignVCenter
                }

                Icon {
                    visible: root.collapsed && !row.isSection
                    name: row.modelData.iconName ?? ""
                    size: 20
                    color: row.index === root.currentIndex ? Theme.accent : Theme.textSecondary
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            onClicked: {
                if (!row.isSection) {
                    root.currentIndex = row.index
                    root.activated(row.index)
                }
            }
        }

        Q.ScrollBar.vertical: C.ScrollBar {}
    }
}
