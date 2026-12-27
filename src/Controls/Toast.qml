import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.Toast (M2.7) — transient notification surface with an
// optional action. Call show(message, actionLabel) / dismiss().
// Auto-hides after `timeoutMs` (default 5000, M2.7 API sketch).
C.Popup {
    id: root

    property alias message: messageText.text
    property string actionLabel: ""
    property int timeoutMs: 5000
    readonly property bool actionTriggered: false

    signal actionClicked()

    width: Math.max(messageRow.implicitWidth + Theme.space4 * 2, 280)
    height: messageRow.implicitHeight + Theme.space3 * 2
    padding: 0
    modal: false
    dim: false
    closePolicy: C.Popup.NoAutoClose

    background: Surface {
        elevation: 3
        radius: Theme.radiusMd
        color: Theme.surfaceOverlay
    }

    contentItem: Q.Row {
        id: messageRow
        spacing: Theme.space3

        Text {
            id: messageText
            variant: "body"
            color: Theme.textPrimary
            wrapMode: Q.Text.WrapAnywhere
            verticalAlignment: Q.Text.AlignVCenter
            Layout.maximumWidth: 380
            leftPadding: Theme.space4
            topPadding: Theme.space3
            bottomPadding: Theme.space3
        }

        Button {
            visible: root.actionLabel !== ""
            text: root.actionLabel
            kind: "ghost"
            anchors.verticalCenter: parent.verticalCenter
            onClicked: {
                root.actionClicked()
                root.dismiss()
            }
        }

        Icon {
            name: "nav-close"
            size: 16
            color: Theme.textSecondary
            anchors.verticalCenter: parent.verticalCenter
            rightPadding: Theme.space4

            Q.MouseArea {
                anchors.fill: parent
                anchors.margins: -Theme.space2
                cursorShape: Qt.PointingHandCursor
                onClicked: root.dismiss()
            }
        }
    }

    function show(messageText: string, actionLabelText: string): void {
        root.message = messageText
        root.actionLabel = actionLabelText ?? ""
        open()
        hideTimer.restart()
    }

    function dismiss(): void {
        hideTimer.stop()
        close()
    }

    Timer {
        id: hideTimer
        interval: root.timeoutMs
        onTriggered: root.dismiss()
    }
}
