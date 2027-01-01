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

    onOpened: console.log("[Menu] opened count=" + root.count
        + " w=" + root.width + " h=" + root.height
        + " ci.w=" + (contentItem ? contentItem.width : -1)
        + " ci.h=" + (contentItem ? contentItem.height : -1)
        + " ci.iw=" + (contentItem ? contentItem.implicitWidth : -1))

    padding: Theme.space2
    leftPadding: Theme.space2
    rightPadding: Theme.space2
    topPadding: Theme.space2
    bottomPadding: Theme.space2

    background: Surface {
        elevation: 2
        radius: Theme.radiusMd
    }

    // Standard model-driven Menu contentItem (Qt Basic style pattern): a
    // ListView over contentModel positions and shows the Instantiator-inserted
    // items; implicitWidth from the widest child so the menu sizes to content.
    contentItem: Q.ListView {
        implicitHeight: contentHeight
        implicitWidth: {
            let maxWidth = 0
            const kids = contentItem ? contentItem.children : []
            for (let i = 0; i < kids.length; ++i)
                maxWidth = Math.max(maxWidth, kids[i].implicitWidth)
            return maxWidth
        }
        model: root.contentModel
        interactive: root.count > 8
        clip: true
        spacing: 2
    }

    Q.Instantiator {
        id: instantiator

        delegate: C.MenuItem {
            id: item

            required property var modelData
            required property int index

            // Raw element: ListModel.get(index) returns only the keys the
            // element defines, so omitted optional keys read as undefined.
            // (modelData fills type defaults for missing roles, e.g. a row
            // elsewhere defining `enabled: false` would make every row read
            // enabled === false.) Falls back to modelData for array models.
            readonly property var _el: root.model && root.model.get
                                       ? root.model.get(index) : modelData

            height: _el.separator ? 9 : 32
            // Disabled items stay visible with a dimmed state (M2.7 rule 3:
            // every control exposes all four states).
            enabled: _el.separator ? true : (_el.enabled !== false)
            opacity: enabled ? 1.0 : 0.4

            font.family: Theme.fontFamily
            font.pixelSize: Theme.sizeBody
            leftPadding: Theme.space2
            rightPadding: Theme.space2

            background: Q.Rectangle {
                radius: Theme.radiusSm
                color: item.hovered && item.enabled && !item._el.separator
                       ? Theme.interactiveHover : "transparent"

                Divider {
                    anchors.centerIn: parent
                    width: parent.width
                    visible: item._el.separator
                }
            }

            contentItem: Q.Row {
                spacing: Theme.space2

                Icon {
                    visible: item._el.iconName !== undefined
                    name: item._el.iconName ?? ""
                    size: 16
                    color: item._el.destructive ? Theme.error : Theme.textSecondary
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text {
                    variant: "body"
                    text: item._el.separator ? "" : (item._el.label ?? "")
                    color: item._el.destructive ? Theme.error : Theme.textPrimary
                    verticalAlignment: Q.Text.AlignVCenter
                }
            }

            onTriggered: {
                if (!item._el.separator)
                    root.activated(item.index)
            }

            // TEMP debug (remove once menu tests green)
            Q.Component.onCompleted: console.log("[Menu] done idx=" + index
                + " el=" + JSON.stringify(_el)
                + " enabled=" + enabled + " visible=" + visible
                + " w=" + width + " h=" + height)
            onVisibleChanged: console.log("[Menu] vis idx=" + index + " -> " + visible)
            onEnabledChanged: console.log("[Menu] ena idx=" + index + " -> " + enabled)
        }

        onObjectAdded: (index, object) => root.insertItem(index, object)
        onObjectRemoved: (index, object) => root.removeItem(object)
    }
}
