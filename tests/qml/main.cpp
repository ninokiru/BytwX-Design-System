// Runtime test harness: runs Qt Quick Test TestCase files from tests/qml
// against the statically linked BytwX QML modules. CI runs it with the
// offscreen platform.
#include <QtQuickTest/QtQuickTest>

#include "../../src/Core/bxfonts.h"

class Setup : public QObject {
    Q_OBJECT
public:
    Setup() { BytwX::loadBundledFonts(); }
};

QUICK_TEST_MAIN_WITH_SETUP(bytwx-ui-tests, Setup)

#include "main.moc"
