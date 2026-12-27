import QtQuick as Q
import BytwX.Core

// BytwX.Primitives.Divider — hairline separator (Phase-2/M2.5 §2).
Q.Rectangle {
    id: root

    // Qt.Horizontal or Qt.Vertical
    property int orientation: Qt.Horizontal

    implicitWidth: orientation === Qt.Horizontal ? 100 : 1
    implicitHeight: orientation === Qt.Horizontal ? 1 : 100
    color: Theme.border
}
