import QtQuick as Q
import QtTest
import BytwX.Core
import BytwX.Primitives
import BytwX.Controls

// Theme engine tests (M2.9), contrast verification (M2.2/M2.10 §3),
// motion reduced-mode behavior (M2.8 §5) and text scaling (M2.10 §5).
TestCase {
    name: "Theme"

    // WCAG relative luminance of a QML color.
    function luminance(c: color): real {
        function lin(v: real): real {
            return v <= 0.03928 ? v / 12.92 : Math.pow((v + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * lin(c.r) + 0.7152 * lin(c.g) + 0.0722 * lin(c.b)
    }

    function contrastRatio(a: color, b: color): real {
        const la = luminance(a)
        const lb = luminance(b)
        const lighter = Math.max(la, lb)
        const darker = Math.min(la, lb)
        return (lighter + 0.05) / (darker + 0.05)
    }

    // ------------------------------------------------------------- contrast
    function test_contrast_dark_tokens() {
        Theme.highContrast = false
        Theme.mode = "dark"
        verify(contrastRatio(Theme.textPrimary, Theme.background) >= 4.5,
               "textPrimary/background dark >= 4.5:1")
        verify(contrastRatio(Theme.textSecondary, Theme.background) >= 4.5,
               "textSecondary/background dark >= 4.5:1 (M2.2 rule 3 minimum)")
        verify(contrastRatio(Theme.textOnAccent, Theme.accent) >= 3.0,
               "textOnAccent/accent dark >= 3:1 (UI component level)")
    }

    function test_contrast_light_tokens() {
        Theme.highContrast = false
        Theme.mode = "light"
        verify(contrastRatio(Theme.textPrimary, Theme.background) >= 4.5,
               "textPrimary/background light >= 4.5:1")
        verify(contrastRatio(Theme.textSecondary, Theme.background) >= 4.5,
               "textSecondary/background light >= 4.5:1")
        verify(contrastRatio(Theme.textOnAccent, Theme.accent) >= 3.0,
               "textOnAccent/accent light >= 3:1")
    }

    function test_contrast_high_contrast_mode() {
        Theme.mode = "dark"
        Theme.highContrast = true
        verify(contrastRatio(Theme.textPrimary, Theme.background) >= 7.0,
               "high contrast dark text >= 7:1 (M2.10 §3)")
        Theme.mode = "light"
        verify(contrastRatio(Theme.textPrimary, Theme.background) >= 7.0,
               "high contrast light text >= 7:1")
        Theme.highContrast = false
    }

    // --------------------------------------------------------- theme engine
    function test_mode_light_dark_system() {
        Theme.mode = "light"
        verify(!Theme.dark, "light mode is not dark")
        Theme.mode = "dark"
        verify(Theme.dark, "dark mode is dark")
        Theme.mode = "system"
        Theme.systemPrefersDark = false
        verify(!Theme.dark, "system follows systemPrefersDark=false")
        Theme.systemPrefersDark = true
        verify(Theme.dark, "system follows systemPrefersDark=true")
    }

    function test_accent_presets_apply() {
        Theme.mode = "dark"
        Theme.accentName = "blue"
        verify(Theme.accent !== Theme._accentPresets.teal.dark, "accent follows preset")
        Theme.accentName = "teal"
        compare(Theme.accent.toString().toUpperCase(), "#3FD2C7", "teal dark preset value")
        // Custom hex is accepted and kept.
        Theme.accentName = "#123456"
        compare(Theme.accent.toString().toUpperCase(), "#FF123456", "custom hex accent")
        Theme.accentName = "teal"
    }

    function test_density_switch() {
        Theme.density = "comfortable"
        compare(Theme.controlHeight, 40, "comfortable control height")
        Theme.density = "compact"
        compare(Theme.controlHeight, 32, "compact control height")
    }

    function test_text_scaling() {
        const base = Theme.sizeBody
        Theme.textScale = 1.5
        verify(Theme.sizeBody === Math.round(14 * 1.5), "body scales by 1.5")
        Theme.textScale = 0.5
        verify(Theme.sizeBody === 11, "floor at 11px per M2.3 rule 1")
        Theme.textScale = 1.0
        compare(Theme.sizeBody, base, "scale restores")
    }

    // ------------------------------------------------------ motion (M2.8)
    function test_reduced_motion_collapses_durations() {
        Theme.reducedMotion = false
        compare(Theme.durationBase, 150, "normal base duration")
        compare(Theme.durationPage, 250, "normal page duration")
        Theme.reducedMotion = true
        compare(Theme.durationBase, 0, "reduced motion: base = 0")
        compare(Theme.durationSlow, 0, "reduced motion: slow = 0")
        verify(Theme.durationPage <= 50, "reduced motion: page <= 50ms")
        Theme.reducedMotion = false
    }

    function test_spinner_respects_reduced_motion_property() {
        // Loading's rotation animation binds to Theme.reducedMotion — verify
        // the token the component reads flips with the setting.
        Theme.reducedMotion = true
        verify(Theme.durationBase === 0, "component-bound tokens are 0")
        Theme.reducedMotion = false
    }
}
