#pragma once

// BytwX font bundling (M2.3): registers the bundled variable fonts
// (Inter, JetBrains Mono — SIL OFL) with QFontDatabase. Hosts call this once
// at startup, before creating the QML engine.

namespace BytwX {

void loadBundledFonts();

} // namespace BytwX
