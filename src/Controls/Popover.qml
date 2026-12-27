import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.Popover (M2.7) — anchored floating surface, elevation 2,
// dismisses on focus loss / Esc (M2.5 §5 layering contract).
C.Popup {
    id: root

    padding: Theme.space4
    closePolicy: C.Popup.CloseOnEscape | C.Popup.CloseOnPressOutside

    background: Surface {
        elevation: 2
        radius: Theme.radiusMd
        bordered: true
    }
}
