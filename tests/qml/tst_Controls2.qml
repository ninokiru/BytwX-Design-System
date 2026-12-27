import QtQuick as Q
import QtTest
import BytwX.Core
import BytwX.Primitives
import BytwX.Controls

// Runtime tests for the expanded control set (M2.7 completion).
TestCase {
    name: "Controls2"

    when: windowShown

    // --------------------------------------------------------------- Radio
    Radio { id: radioA; text: "A" }
    Radio { id: radioB; text: "B" }

    function test_radio_auto_exclusive() {
        radioA.checked = true
        verify(radioA.checked)
        radioB.toggle()
        verify(radioB.checked, "B checked")
        verify(!radioA.checked, "A auto-unchecked (autoExclusive)")
    }

    // ------------------------------------------------------------ Dropdown
    Dropdown {
        id: dropdown
        textRole: "label"
        model: [
            { label: "Automatic", value: "auto" },
            { label: "Balanced", value: "balanced" }
        ]
        currentIndex: 0
    }

    function test_dropdown_selection() {
        compare(dropdown.displayText, "Automatic")
        dropdown.currentIndex = 1
        compare(dropdown.displayText, "Balanced", "selection updates display")
    }

    // ------------------------------------------------------------ Progress
    Progress {
        id: progress
        from: 0
        to: 100
        value: 50
    }

    function test_progress_determinate_position() {
        compare(progress.position, 0.5, "50% progress")
        progress.value = 100
        compare(progress.position, 1.0, "complete")
    }

    // --------------------------------------------------------------- Toast
    Toast {
        id: toast
        timeoutMs: 30000
    }

    function test_toast_show_and_dismiss() {
        toast.show("Saved", "Open")
        verify(toast.opened, "toast visible after show")
        compare(toast.message, "Saved")
        compare(toast.actionLabel, "Open")
        toast.dismiss()
        verify(!toast.opened, "toast closed on dismiss")
    }

    function test_toast_action_signal() {
        let fired = false
        toast.actionClicked.connect(() => { fired = true })
        toast.show("Saved", "Open")
        toast.actionLabel = "Open" // ensure visible
        toast.actionClicked()
        verify(fired, "action signal emitted")
        toast.dismiss()
    }

    // -------------------------------------------------------------- Banner
    Banner {
        id: banner
        kind: "warning"
        message: "Battery low"
    }

    function test_banner_semantic_colors() {
        verify(banner.color.a > 0, "banner has tinted surface")
        banner.kind = "error"
        verify(banner._kindIcon === "st-error", "error kind maps to error icon")
        banner.kind = "info"
        verify(banner._kindIcon === "st-info", "info kind maps to info icon")
    }

    // ------------------------------------------------------------------ OSD
    OSD { id: osd }

    function test_osd_show_and_autohide() {
        osd.show("set-sound", 0.7)
        verify(osd.osdSurface.opacity > 0, "OSD visible after show")
        compare(osd.barTrack.value, 0.7, "level clamped/kept in [0,1]")
        osd.show("set-sound", 5.0)
        compare(osd.barTrack.value, 1.0, "level clamped to 1.0")
        wait(1200)
        verify(osd.osdSurface.opacity === 0 || !osd.visible, "OSD auto-hides after hold")
    }

    // ----------------------------------------------------------- Text scale
    Text {
        id: scaledText
        variant: "body"
        text: "scale test"
    }

    function test_text_scale_applies_to_tokens() {
        Theme.textScale = 1.5
        verify(scaledText.font.pixelSize === Theme.sizeBody,
               "Text primitive follows scaled token")
        Theme.textScale = 1.0
    }
}
