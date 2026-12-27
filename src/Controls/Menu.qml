import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.Menu (M2.7) — action model per item:
//   { label, iconName?, destructive?, enabled?, separator? }
// Single-tier, max 8 visible + "More…" submenu is the consumer's duty (M1.5 §2).
C.Menu {
    id: root

    padding: Theme.space2
    leftPadding: Theme.space2
    rightPadding: Theme.space2
    topPadding: Theme.space2
    bottomPadding: Theme.space2

    delegate: C.MenuItem {
        id: item

        required property var modelData
        required property int index

        height: modelData.separator ? 1 : 32
        visible: modelData.separator || (modelData.enabled !== false)
        enabled: modelData.enabled !== false

        font.family: Theme.fontFamily
        font.pixelSize: Theme.sizeBody

        background: Q.Rectangle {
            radius: Theme.radiusSm
            color: item.modelData.separator
                   ? "transparent"
                   : (item.hovered || item.highlighted
                      ? Theme.interactiveHover : "transparent")
            opacity: item.enabled ? 1.0 : 0.4

            Divider {
                anchors.centerIn: parent
                width: parent.width
                visible: item.modelData.separator
            }
        }

        contentItem: Q.Row {
            spacing: Theme.space2
            leftPadding: Theme.space2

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
    }

    contentItem: C.ListView {
        implicitHeight: contentHeight
        model: root.contentModel
        interactive: root.count > 8
        clip: true
        spacing: 2
    }

    background: Surface {
        elevation: 2
        radius: Theme.radiusMd
    }
}
