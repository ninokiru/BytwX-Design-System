pragma Singleton
import QtQuick

// BytwX.Core Theme singleton — Phase 2 design tokens (Phase-2/M2.2-M2.4).
// Semantic tokens only; raw hex values are allowed nowhere else.
// Mode switching (light/dark/system) is wired to org.bytwx.Settings in Phase 4.
QtObject {
    id: root

    // theme.mode: false = light, true = dark (M2.9)
    property bool dark: true

    // -- token sets -------------------------------------------------------
    // { background, surface, surfaceSunken, surfaceRaised, surfaceOverlay,
    //   textPrimary, textSecondary, textDisabled, textOnAccent,
    //   border, borderStrong, accent, accentStrong,
    //   interactiveHover, interactivePress, focusRing,
    //   success, warning, error, info }
    readonly property var _light: ({
        background: "#F4F5F7", surface: "#FFFFFF", surfaceSunken: "#EDEEF1",
        surfaceRaised: "#FFFFFF", surfaceOverlay: "#FFFFFF",
        textPrimary: "#1A1D23", textSecondary: "#5A5F6A", textDisabled: "#9AA0AB",
        textOnAccent: "#FFFFFF",
        border: "#D9DCE2", borderStrong: "#B9BEC7",
        accent: "#0E9594", accentStrong: "#0A6E6D",
        interactiveHover: "#0F000000", interactivePress: "#1A000000",
        focusRing: "#0E9594",
        success: "#1B8A5A", warning: "#B97A0F", error: "#C4373B", info: "#2B6CB0"
    })
    readonly property var _dark: ({
        background: "#14161A", surface: "#1C1F25", surfaceSunken: "#101216",
        surfaceRaised: "#242830", surfaceOverlay: "#2A2F38",
        textPrimary: "#E8EAED", textSecondary: "#A6ACB8", textDisabled: "#5F6570",
        textOnAccent: "#0B1210",
        border: "#31363F", borderStrong: "#454B56",
        accent: "#3FD2C7", accentStrong: "#6FE3DA",
        interactiveHover: "#14FFFFFF", interactivePress: "#1FFFFFFF",
        focusRing: "#3FD2C7",
        success: "#4AD48E", warning: "#F2C14E", error: "#F26D70", info: "#6CA6E8"
    })

    readonly property var _t: root.dark ? root._dark : root._light

    // -- active color tokens ----------------------------------------------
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
    readonly property color accent: _t.accent
    readonly property color accentStrong: _t.accentStrong
    readonly property color accentMuted: Qt.rgba(accent.r, accent.g, accent.b, root.dark ? 0.16 : 0.12)
    readonly property color interactiveHover: _t.interactiveHover
    readonly property color interactivePress: _t.interactivePress
    readonly property color focusRing: _t.focusRing
    readonly property color success: _t.success
    readonly property color warning: _t.warning
    readonly property color error: _t.error
    readonly property color info: _t.info

    // -- spacing (M2.4 §1) -------------------------------------------------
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

    // -- radius (M2.5 §1) ---------------------------------------------------
    readonly property int radiusNone: 0
    readonly property int radiusXs: 4
    readonly property int radiusSm: 6
    readonly property int radiusMd: 8
    readonly property int radiusLg: 12
    readonly property int radiusFull: 999

    // -- typography (M2.3) — Inter bundled from M2.1 §5 ---------------------
    readonly property string fontFamily: "Inter"
    readonly property string fontFamilyMono: "JetBrains Mono"

    readonly property int sizeDisplay: 32
    readonly property int sizeHeading1: 24
    readonly property int sizeHeading2: 18
    readonly property int sizeHeading3: 15
    readonly property int sizeBody: 14
    readonly property int sizeLabel: 12
    readonly property int sizeCaption: 12
    readonly property int sizeCaptionSmall: 11
    readonly property int sizeButton: 13
    readonly property int sizeMono: 13

    // -- motion (M2.8) ------------------------------------------------------
    readonly property int durationFast: 100
    readonly property int durationBase: 150
    readonly property int durationSlow: 200
    readonly property int durationPage: 250
    readonly property var easingStandard: [0.2, 0, 0, 1]

    // -- density (M2.9) ------------------------------------------------------
    property string density: "compact" // compact | comfortable
    readonly property int controlHeight: density === "comfortable" ? 40 : 32
    readonly property int panelHeight: density === "comfortable" ? 48 : 40
}
