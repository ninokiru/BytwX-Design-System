// Runtime test harness: runs Qt Quick Test TestCase files from tests/qml
// against the statically linked BytwX QML modules (imports resolve like the
// gallery). CI runs it with QT_QPA_PLATFORM=offscreen.
#include <QtQuickTest/QtQuickTest>

QUICK_TEST_MAIN(bytwx-ui-tests)
