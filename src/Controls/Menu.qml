import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.Menu (M2.7) — action model per item:
//   { label, iconName?, destructive?, enabled?, separator? }
// Single-tier, max 8 visible + "More…" submenu is the consumer's duty (M1.5 §2).
// Model-driven via Instantiator (standard Qt pattern for model-backed menus):
// items are created from `model` and inserted into the menu; `activated(index)`
// carries the tapped action index. Disabled items stay visible (M2.7 rule 3).
C.Menu {
    id: root

    // Action model; each entry: { label, iconName?, destructive?, enabled?, separator? }
    property alias model: instantiator.model
    signal activated(int index)

    padding: Theme.space2
    leftPadding: Theme.space2
    rightPadding: Theme.space2
    topPadding: Theme.space2
    bottomPadding: Theme.space2

    background: Surface {
        elevation: 2
        radius: Theme.radiusMd
    }

    Q.Instantiator {
        id: instantiator

        delegate: C.MenuItem {
            id: item

            required property var modelData
            required property int index

            height: modelData.separator ? 9 : 32
            // Disabled items stay visible with a dimmed state (M2.7 rule 3:
            // every control exposes all four states).
            enabled: modelData.separator ? true : (modelData.enabled !== false)
            opacity: enabled ? 1.0 : 0.4

            font.family: Theme.fontFamily
            font.pixelSize: Theme.sizeBody
            leftPadding: Theme.space2
            rightPadding: Theme.space2

            background: Q.Rectangle {
                radius: Theme.radiusSm
                color: item.hovered && item.enabled && !item.modelData.separator
                       ? Theme.interactiveHover : "transparent"

                Divider {
                    anchors.centerIn: parent
                    width: parent.width
                    visible: item.modelData.separator
                }
            }

            contentItem: Q.Row {
                spacing: Theme.space2

                Icon {
                    visible: item.modelData.iconName !== undefined
                    name: item.modelData.iconName ?? ""
                    size: 16
                    color: item.modelData.destructive ? Theme.error : Theme.textSecondary
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    variant: "body"
                    text: item.modelData.separator ? "" : (item.modelData.label ?? "")
                    color: item.modelData.destructive ? Theme.error : Theme.textPrimary
                    verticalAlignment: Q.Text.AlignVCenter
                }
            }

            onTriggered: {
                if (!item.modelData.separator)
                    root.activated(item.index)
            }
        }

        onObjectAdded: (index, object) => root.insertItem(index, object)
        onObjectRemoved: (index, object) => root.removeItem(object)
    }
}
