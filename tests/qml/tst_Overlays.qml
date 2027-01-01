import QtQuick as Q
import QtQuick.Controls as C
import QtTest
import BytwX.Core
import BytwX.Primitives
import BytwX.Controls

// Runtime interaction tests for overlay components (review issue #5).
// Runs under qmltestrunner with QT_QPA_PLATFORM=offscreen in CI.
TestCase {
    name: "Overlays"

    when: windowShown

    // ------------------------------------------------------------------ Menu
    // JS array model: omitted optional keys read as undefined, so
    // `enabled: false` is distinguishable from "not set" (ListModel fills
    // bool-role type defaults for every row, which would erase this).
    property var menuModel: [
        { label: "Open" },
        { separator: true },
        { label: "Delete", destructive: true },
        { label: "Disabled action", enabled: false }
    ]

    Menu {
        id: menu
        model: menuModel
    }

    function test_menu_disabled_items_stay_visible() {
        menu.open()
        verify(menu.opened, "menu should be open")
        compare(menu.count, 4, "all model entries render, disabled included")

        const disabledItem = menu.itemAt(3)
        verify(disabledItem, "disabled item exists")
        verify(disabledItem.visible, "disabled item must be VISIBLE, not hidden")
        verify(!disabledItem.enabled, "disabled item must not be interactive")

        const normalItem = menu.itemAt(0)
        verify(normalItem.visible && normalItem.enabled, "normal item active")
        menu.close()
    }

    function test_menu_enabled_click_closes_and_activates() {
        let fired = ""
        menu.activated.connect((index) => { fired = menu.model[index].label })

        menu.open()
        verify(menu.opened)
        mouseClick(menu.itemAt(0), menu.itemAt(0).width / 2, menu.itemAt(0).height / 2)
        compare(fired, "Open", "activation signal carries the right action")
        verify(!menu.opened, "clicking an enabled item closes the menu")
    }

    function test_menu_disabled_click_does_not_close() {
        menu.open()
        mouseClick(menu.itemAt(3), menu.itemAt(3).width / 2, menu.itemAt(3).height / 2)
        verify(menu.opened, "clicking a disabled item must not close or activate")
        menu.close()
    }

    // --------------------------------------------------------------- Dialog
    Dialog {
        id: dialog
        title: "Test"
        standardButtons: C.Dialog.Yes | C.Dialog.Cancel
        destructiveButton: "Yes"
    }

    function test_dialog_accept() {
        let accepted = false
        dialog.accepted.connect(() => { accepted = true })
        dialog.open()
        verify(dialog.opened)
        dialog.click(C.Dialog.Yes)
        verify(accepted, "Yes triggers accepted")
        verify(!dialog.opened, "dialog closes after accept")
    }

    // -------------------------------------------------------------- Popover
    Popover {
        id: popover
        width: 200
        height: 100
    }

    Button {
        id: anchorButton
        text: "anchor"
        visible: true
        x: 50
        y: 300
    }

    function test_popover_open_above_dismiss_on_escape() {
        popover.openAbove(anchorButton)
        verify(popover.opened, "popover opened via openAbove")
        // Mapped position must be above the anchor (window coordinates).
        const anchorY = anchorButton.mapToItem(null, 0, 0).y
        verify(popover.y < anchorY, "popover sits above anchor")
        keyClick(Qt.Key_Escape)
        verify(!popover.opened, "Escape dismisses popover")
    }
}
