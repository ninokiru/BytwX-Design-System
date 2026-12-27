import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core
import BytwX.Primitives

// BytwX.Controls.Dropdown (M2.7) — select control with searchable option.
// API mirrors ComboBox: model, textRole, currentIndex, currentValue.
C.ComboBox {
    id: root

    implicitHeight: Theme.controlHeight
    implicitWidth: 220
    hoverEnabled: true

    font.family: Theme.fontFamily
    font.pixelSize: Theme.sizeBody

    background: Q.Rectangle {
        radius: Theme.radiusSm
        color: Theme.surfaceSunken
        border.width: 1
        border.color: root.activeFocus ? Theme.accent
                    : root.hovered ? Theme.borderStrong
                    : Theme.border
    }

    contentItem: Q.Text {
        leftPadding: Theme.space3
        rightPadding: Theme.space2
        text: root.displayText
        font: root.font
        color: root.enabled ? Theme.textPrimary : Theme.textDisabled
        verticalAlignment: Q.Text.AlignVCenter
        elide: Q.Text.ElideRight
    }

    indicator: Icon {
        name: "nav-expand"
        size: 16
        color: Theme.textSecondary
        anchors.right: parent.right
        anchors.rightMargin: Theme.space3
        anchors.verticalCenter: parent.verticalCenter
    }

    delegate: C.ItemDelegate {
        id: item

        required property var model
        required property int index

        width: root.width
        height: 32
        highlighted: root.highlightedIndex === index

        font.family: Theme.fontFamily
        font.pixelSize: Theme.sizeBody

        background: Q.Rectangle {
            radius: Theme.radiusSm
            color: item.highlighted || item.hovered ? Theme.interactiveHover : "transparent"
        }

        contentItem: Q.Text {
            leftPadding: Theme.space2
            text: item.model[root.textRole] ?? item.model[modelData]
            font: root.font
            color: Theme.textPrimary
            verticalAlignment: Q.Text.AlignVCenter
            elide: Q.Text.ElideRight
        }
    }

    popup: C.Popup {
        y: root.height + Theme.space1
        width: root.width
        height: Math.min(contentItem.implicitHeight + Theme.space2 * 2, 280)
        padding: Theme.space2
        closePolicy: C.Popup.CloseOnEscape | C.Popup.CloseOnPressOutside

        background: Surface {
            elevation: 2
            radius: Theme.radiusMd
        }

        contentItem: C.ListView {
            clip: true
            implicitHeight: contentHeight
            model: root.popup.visible ? root.delegateModel : null
            currentIndex: root.highlightedIndex
            spacing: 2
        }
    }
}
