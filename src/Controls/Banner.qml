import QtQuick as Q
import QtQuick.Layouts as L
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.Banner (M2.7) — persistent inline notice with semantic
// kind: "info" | "success" | "warning" | "error". Dismissible.
Surface {
    id: root

    property string kind: "info"
    property alias message: messageText.text
    property bool dismissible: true
    signal dismissed()

    implicitWidth: 320
    implicitHeight: contentRow.implicitHeight + Theme.space3 * 2

    radius: Theme.radiusMd
    elevation: 0

    readonly property Q.color _kindColor: {
        switch (kind) {
        case "success": return Theme.success
        case "warning": return Theme.warning
        case "error": return Theme.error
        default: return Theme.info
        }
    }
    readonly property Q.color _kindText: {
        switch (kind) {
        case "success": return Theme.successText
        case "warning": return Theme.warningText
        case "error": return Theme.errorText
        default: return Theme.infoText
        }
    }
    readonly property Q.color _kindSurface: {
        switch (kind) {
        case "success": return Theme.successSurface
        case "warning": return Theme.warningSurface
        case "error": return Theme.errorSurface
        default: return Theme.infoSurface
        }
    }
    readonly property string _kindIcon: {
        switch (kind) {
        case "success": return "st-success"
        case "warning": return "st-warning"
        case "error": return "st-error"
        default: return "st-info"
        }
    }

    color: _kindSurface
    border.width: 0

    L.RowLayout {
        id: contentRow
        anchors.fill: parent
        anchors.margins: Theme.space3
        spacing: Theme.space2

        Icon {
            name: root._kindIcon
            size: 16
            color: root._kindText
        }

        Text {
            id: messageText
            variant: "body"
            color: Theme.textPrimary
            wrapMode: Q.Text.WordWrap
            Layout.fillWidth: true
        }

        Q.MouseArea {
            id: dismissArea
            visible: root.dismissible
            width: 20
            height: 20
            cursorShape: Qt.PointingHandCursor
            onClicked: root.dismissed()

            Icon {
                anchors.centerIn: parent
                name: "nav-close"
                size: 14
                color: root._kindText
            }
        }
    }
}
