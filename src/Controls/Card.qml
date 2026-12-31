import QtQuick as Q
import QtQuick.Layouts as L
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.Card (M2.7) — header / content / footer slots on a
// bordered surface (M2.4 §3: radius 8, hairline border, space-4 padding).
Surface {
    id: root

    default property alias content: contentArea.data
    property alias title: titleText.text
    property string titleVariant: "heading3"

    implicitWidth: 280
    implicitHeight: contentColumn.implicitHeight + Theme.space4 * 2

    radius: Theme.radiusMd
    elevation: 0
    bordered: true

    L.ColumnLayout {
        id: contentColumn
        anchors.fill: parent
        anchors.margins: Theme.space4
        spacing: Theme.space3

        Q.Text {
            id: titleText
            visible: text !== ""
            variant: root.titleVariant
            color: Theme.textPrimary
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
