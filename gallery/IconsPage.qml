import QtQuick as Q
import BytwX.Core
import BytwX.Primitives

// Icons page — full bytwx-icons set (grows with M2.6).
Q.Column {
    spacing: Theme.space4

    Text { variant: "heading1"; text: "Icons" }

    Q.Grid {
        columns: 6
        columnSpacing: Theme.space4
        rowSpacing: Theme.space4

        Repeater {
            model: [
                "nav-back", "nav-forward", "nav-close", "nav-menu", "nav-expand",
                "act-add", "act-remove", "act-edit", "act-copy",
                "st-success", "st-warning", "st-error", "st-info",
                "sys-power"
            ]
            delegate: Q.Column {
                id: iconCell
                required property string modelData
                spacing: Theme.space1
                Surface {
                    width: 88
                    height: 88
                    radius: Theme.radiusMd
                    elevation: 0
                    bordered: true
                    Icon {
                        anchors.centerIn: parent
                        name: iconCell.modelData
                        size: 24
                    }
                }
                Text {
                    variant: "captionSmall"
                    text: modelData
                    width: 88
                    horizontalAlignment: Text.AlignHCenter
                    color: Theme.textSecondary
                    elide: Text.ElideRight
                }
            }
        }
    }
}
