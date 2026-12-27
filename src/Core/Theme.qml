pragma Singleton
import QtQuick

// BytwX.Core Theme singleton — Phase 2 design tokens (Phase-2/M2.2–M2.4)
// and theme engine (M2.9).
//
// Host applications wire theme state to platform settings by binding
// mode/accent/density/textScale/reducedMotion/highContrast (e.g. from
// org.bytwx.Settings via their settings client). BytwX.Core stays
// settings-backend agnostic.
//
// Raw hex values are allowed nowhere else (M2.2 rule 5).
QtObject {
    id: root

    // -- theme engine state (M2.9 §4) --------------------------------------
    // "light" | "dark" | "system"
    property string mode: "dark"
    // Host fills this from the platform (color-scheme portal); "system" uses it.
    property bool systemPrefersDark: true
    property string accentName: "teal" // preset id or "#rrggbb"
    property string density: "compact" // compact | comfortable
    property real textScale: 1.0       // 0.9 – 1.5 (M2.10 §5)
    property bool reducedMotion: false
    property bool highContrast: false

    readonly property bool dark: mode === "dark" || (mode === "system" && systemPrefersDark)

    // -- accent presets (M2.9 §2), contrast-verified ------------------------
    readonly property var _accentPresets: ({
        teal:    { light: "#0E9594", dark: "#3FD2C7" },
        blue:    { light: "#2563AB", dark: "#7CB9F2" },
        violet:  { light: "#6D4FC2", dark: "#B4A0F0" },
        green:   { light: "#237A46", dark: "#6ED49B" },
        amber:   { light: "#9A6A0B", dark: "#F2C14E" },
        red:     { light: "#B3363A", dark: "#F28284" },
        pink:    { light: "#AB3E6D", dark: "#F093BC" },
        cyan:    { light: "#0B7C8C", dark: "#6BD3E0" },
        lime:    { light: "#5C7A0B", dark: "#B4D96A" },
        orange:  { light: "#B05A12", dark: "#F0A05A" },
        indigo:  { light: "#3D4FA8", dark: "#93A3EF" },
        slate:   { light: "#4A5568", dark: "#A0AEC0" }
    })

    readonly property color _accent: {
        if (accentName.startsWith("#") && accentName.length === 7) {
            return accentName
        }
        const preset = _accentPresets[accentName] ?? _accentPresets.teal
        return dark ? preset.dark : preset.light
    }

    readonly property color _accentStrong: {
        if (accentName.startsWith("#")) {
            // Derive stronger variant by lightening (dark) / darkening (light).
            return Qt.lighter(_accent, dark ? 1.15 : 0.8)
        }
        const preset = _accentPresets[accentName] ?? _accentPresets.teal
        return dark
            ? Qt.lighter(preset.dark, 1.18)
            : Qt.darker(preset.light, 1.35)
    }

    // -- token sets ---------------------------------------------------------
    // { background, surface, surfaceSunken, surfaceRaised, surfaceOverlay,
    //   textPrimary, textSecondary, textDisabled, textOnAccent,
    //   border, borderStrong, interactiveHover, interactivePress,
    //   success, warning, error, info }
    readonly property var _light: ({
        background: "#F4F5F7", surface: "#FFFFFF", surfaceSunken: "#EDEEF1",
        surfaceRaised: "#FFFFFF", surfaceOverlay: "#FFFFFF",
        textPrimary: "#1A1D23", textSecondary: "#5A5F6A", textDisabled: "#9AA0AB",
        textOnAccent: "#FFFFFF",
        border: "#D9DCE2", borderStrong: "#B9BEC7",
        interactiveHover: "#0F000000", interactivePress: "#1A000000",
        success: "#1B8A5A", warning: "#B97A0F", error: "#C4373B", info: "#2B6CB0"
    })
    readonly property var _dark: ({
        background: "#14161A", surface: "#1C1F25", surfaceSunken: "#101216",
        surfaceRaised: "#242830", surfaceOverlay: "#2A2F38",
        textPrimary: "#E8EAED", textSecondary: "#A6ACB8", textDisabled: "#5F6570",
        textOnAccent: "#0B1210",
        border: "#31363F", borderStrong: "#454B56",
        interactiveHover: "#14FFFFFF", interactivePress: "#1FFFFFFF",
        success: "#4AD48E", warning: "#F2C14E", error: "#F26D70", info: "#6CA6E8"
    })

    // High-contrast overrides (M2.10 §3): text >= 7:1, borders >= 4.5:1.
    readonly property var _lightHC: ({
        background: "#FFFFFF", surface: "#FFFFFF", surfaceSunken: "#F0F0F0",
        surfaceRaised: "#FFFFFF", surfaceOverlay: "#FFFFFF",
        textPrimary: "#000000", textSecondary: "#1A1A1A", textDisabled: "#444444",
        textOnAccent: "#FFFFFF",
        border: "#767676", borderStrong: "#4A4A4A",
        interactiveHover: "#1A000000", interactivePress: "#26000000",
        success: "#0F6B3E", warning: "#7A5206", error: "#8F1D20", info: "#1A4E85"
    })
    readonly property var _darkHC: ({
        background: "#000000", surface: "#0A0A0A", surfaceSunken: "#000000",
        surfaceRaised: "#161616", surfaceOverlay: "#1D1D1D",
        textPrimary: "#FFFFFF", textSecondary: "#E6E6E6", textDisabled: "#B0B0B0",
        textOnAccent: "#000000",
        border: "#A0A0A0", borderStrong: "#C8C8C8",
        interactiveHover: "#24FFFFFF", interactivePress: "#30FFFFFF",
        success: "#7FE7B0", warning: "#F7D787", error: "#F79DA0", info: "#9CC3F0"
    })

    readonly property var _t: highContrast
        ? (dark ? _darkHC : _lightHC)
        : (dark ? _dark : _light)

    // -- active color tokens -------------------------------------------------
    readonly property color background: _t.background
    readonly property color surface: _t.surface
    readonly property color surfaceSunken: _t.surfaceSunken
    readonly property color surfaceRaised: _t.surfaceRaised
    readonly property color surfaceOverlay: _t.surfaceOverlay
    readonly property color textPrimary: _t.textPrimary
    readonly property color textSecondary: _t.textSecondary
    readonly property color textDisabled: _t.textDisabled
    readonly property color textOnAccent: _t.textOnAccent
    readonly property color border: _t.border
    readonly property color borderStrong: _t.borderStrong
    readonly property color accent: _accent
    readonly property color accentStrong: _accentStrong
    readonly property color accentMuted: Qt.rgba(accent.r, accent.g, accent.b, dark ? 0.16 : 0.12)
    readonly property color interactiveHover: _t.interactiveHover
    readonly property color interactivePress: _t.interactivePress
    readonly property color focusRing: _accent
    readonly property color success: _t.success
    readonly property color warning: _t.warning
    readonly property color error: _t.error
    readonly property color info: _t.info

    // Semantic text variants (readable text on background per theme).
    readonly property color successText: dark ? Qt.lighter(success, 1.25) : Qt.darker(success, 1.25)
    readonly property color warningText: dark ? Qt.lighter(warning, 1.2) : Qt.darker(warning, 1.2)
    readonly property color errorText: dark ? Qt.lighter(error, 1.25) : Qt.darker(error, 1.25)
    readonly property color infoText: dark ? Qt.lighter(info, 1.25) : Qt.darker(info, 1.25)

    // Semantic surface tints (12-16% alpha of the semantic color).
    readonly property color successSurface: Qt.rgba(success.r, success.g, success.b, dark ? 0.14 : 0.12)
    readonly property color warningSurface: Qt.rgba(warning.r, warning.g, warning.b, dark ? 0.14 : 0.12)
    readonly property color errorSurface: Qt.rgba(error.r, error.g, error.b, dark ? 0.14 : 0.12)
    readonly property color infoSurface: Qt.rgba(info.r, info.g, info.b, dark ? 0.14 : 0.12)

    // -- spacing (M2.4 §1) ----------------------------------------------------
    readonly property int space1: 4
    readonly property int space2: 8
    readonly property int space3: 12
    readonly property int space4: 16
    readonly property int space5: 20
    readonly property int space6: 24
    readonly property int space8: 32
    readonly property int space10: 40
    readonly property int space12: 48
    readonly property int space16: 64

    // -- radius (M2.5 §1) ------------------------------------------------------
    readonly property int radiusNone: 0
    readonly property int radiusXs: 4
    readonly property int radiusSm: 6
    readonly property int radiusMd: 8
    readonly property int radiusLg: 12
    readonly property int radiusFull: 999

    // -- typography (M2.3) — textScale multiplies sizes (M2.10 §5) --------------
    readonly property string fontFamily: "Inter"
    readonly property string fontFamilyMono: "JetBrains Mono"

    function _scaled(px: int): int {
        return Math.max(11, Math.round(px * textScale)) // floor per M2.3 rule 1
    }

    readonly property int sizeDisplay: _scaled(32)
    readonly property int sizeHeading1: _scaled(24)
    readonly property int sizeHeading2: _scaled(18)
    readonly property int sizeHeading3: _scaled(15)
    readonly property int sizeBody: _scaled(14)
    readonly property int sizeLabel: _scaled(12)
    readonly property int sizeCaption: _scaled(12)
    readonly property int sizeCaptionSmall: _scaled(11)
    readonly property int sizeButton: _scaled(13)
    readonly property int sizeMono: _scaled(13)

    // -- motion (M2.8) — reduced motion collapses durations (M2.8 §5) ------------
    readonly property int durationFast: reducedMotion ? 0 : 100
    readonly property int durationBase: reducedMotion ? 0 : 150
    readonly property int durationSlow: reducedMotion ? 0 : 200
    readonly property int durationPage: reducedMotion ? 50 : 250
    readonly property var easingStandard: [0.2, 0, 0, 1]

    // -- density (M2.9 §4) --------------------------------------------------------
    readonly property int controlHeight: density === "comfortable" ? 40 : 32
    readonly property int panelHeight: density === "comfortable" ? 48 : 40
}
