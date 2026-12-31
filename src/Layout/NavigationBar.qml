import QtQuick as Q
import QtQuick.Controls as C
import BytwX.Core
import BytwX.Primitives

// BytwX.Layout.NavigationBar (M2.7) — compact-mode bottom navigation bar
// (M2.4 §5: < 640 px replaces the sidebar). P2 per M2.7, delivered with
// the navigation set.
C.Control {
    id: root

    property var model: []              // [{ title, iconName }]
    property int currentIndex: 0

    signal activated(int index)

    implicitWidth: 400
    implicitHeight: 56

    background: Surface {
        elevation: 1
        radius: 0
        bordered: true
    }

    contentItem: Q.Row {
        spacing: 0

        Q.Repeater {
            model: root.model

            delegate: C.ItemDelegate {
                id: item

                required property var modelData
                required property int index

                width: parent.width / root.model.length
                height: root.height

                background: Q.Rectangle {
                    color: "transparent"

                    Q.Rectangle {
                        width: 24
                        height: 3
                        radius: 1.5
                        color: item.index === root.currentIndex ? Theme.accent : "transparent"
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.top
                        anchors.topMargin: 2
                    }
                }

                contentItem: Q.Column {
                    spacing: 2

                    Icon {
                        name: item.modelData.iconName ?? ""
                        size: 20
                        color: item.index === root.currentIndex ? Theme.accent : Theme.textSecondary
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Text {
                        variant: "captionSmall"
                        text: item.modelData.title
                        color: item.index === root.currentIndex ? Theme.textPrimary : Theme.textSecondary
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }

                onClicked: {
                    root.currentIndex = item.index
                    root.activated(item.index)
                }
            }
        }
    }
}
