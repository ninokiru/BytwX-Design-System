// Runtime test harness: runs Qt Quick Test TestCase files from tests/qml
// against the statically linked BytwX QML modules. CI runs it with the
// offscreen platform.
#include <QtQuickTest/QtQuickTest>

#include "../../src/Core/bxfonts.h"

// Import static QML plugins so their types are registered.
Q_IMPORT_PLUGIN(bytwx_coreplugin)
Q_IMPORT_PLUGIN(bytwx_primitivesplugin)
Q_IMPORT_PLUGIN(bytwx_controlsplugin)
Q_IMPORT_PLUGIN(bytwx_layoutplugin)
Q_IMPORT_PLUGIN(bytwx_fonts)

class Setup : public QObject {
    Q_OBJECT
public:
    Setup() { BytwX::loadBundledFonts(); }
};

QUICK_TEST_MAIN_WITH_SETUP(bytwx-ui-tests, Setup)

#include "main.moc"
