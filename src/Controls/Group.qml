import QtQuick as Q
import QtQuick.Layouts as L
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.Group (M2.7) — titled content group: label + content on a
// sunken surface. Used by Settings-style pages (M1.4 §2).
Surface {
    id: root

    default property alias content: contentArea.data
    property alias title: titleText.text

    implicitWidth: 280
    implicitHeight: contentColumn.implicitHeight + Theme.space4 * 2

    radius: Theme.radiusMd
    color: Theme.surfaceSunken
    elevation: 0

    L.ColumnLayout {
        id: contentColumn
        anchors.fill: parent
        anchors.margins: Theme.space4
        spacing: Theme.space2

        Text {
            id: titleText
            visible: text !== ""
            variant: "label"
            color: Theme.textSecondary
            Layout.fillWidth: true
        }

        Q.Item {
            id: contentArea
            Layout.fillWidth: true
            Layout.fillHeight: true
            implicitHeight: childrenRect.height
        }
    }
}
