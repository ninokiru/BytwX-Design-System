import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.Popover (M2.7) — anchored floating surface, elevation 2,
// dismisses on focus loss / Esc (M2.5 §5 layering contract).
//
// Positioning: use openAbove()/openBelow(anchorItem). Coordinates are mapped
// to the window overlay, which is the coordinate space of a parentless
// Popup — direct anchorItem.x/y would be wrong for nested layouts.
C.Popup {
    id: root

    padding: Theme.space4
    closePolicy: C.Popup.CloseOnEscape | C.Popup.CloseOnPressOutside

    background: Surface {
        elevation: 2
        radius: Theme.radiusMd
        bordered: true
    }

    function openAbove(anchorItem: Q.Item): void {
        const p = anchorItem.mapToItem(null, 0, 0)
        x = p.x
        y = p.y - height - Theme.space2
        open()
    }

    function openBelow(anchorItem: Q.Item): void {
        const p = anchorItem.mapToItem(null, 0, 0)
        x = p.x
        y = p.y + anchorItem.height + Theme.space2
        open()
    }
}
