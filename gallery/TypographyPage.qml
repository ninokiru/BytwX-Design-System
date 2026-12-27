import QtQuick as Q
import BytwX.Core
import BytwX.Primitives

// Typography page — full scale + Vietnamese diacritic test set (M2.3).
Q.Column {
    spacing: Theme.space4

    Text { variant: "heading1"; text: "Typography" }

    Q.Column {
        spacing: Theme.space2
        Repeater {
            model: [
                { "v": "display", "s": "Display 32 — Bảng điều khiển" },
                { "v": "heading1", "s": "Heading 1 24 — Cài đặt hệ thống" },
                { "v": "heading2", "s": "Heading 2 18 — Kết nối mạng" },
                { "v": "heading3", "s": "Heading 3 15 — Hiệu chỉnh độ sáng" },
                { "v": "body", "s": "Body 14 — Trằn trọc,sông sâu, ế ề ễ ỗ ự ơ ư đ Đ" },
                { "v": "bodyStrong", "s": "Body Strong 14 — Nhấn mạnh nội dung" },
                { "v": "label", "s": "LABEL 12 — FIELD LABEL" },
                { "v": "caption", "s": "Caption 12 — Thông tin phụ" },
                { "v": "captionSmall", "s": "Caption Small 11 — 09:41 AM" },
                { "v": "button", "s": "Button 13 — Xác nhận" },
                { "v": "mono", "s": "Mono 13 — 1,024.5 MB" }
            ]
            delegate: Q.Column {
                required property var modelData
                spacing: 2
                Text { variant: modelData.v; text: modelData.s; color: Theme.textPrimary }
                Text {
                    variant: "captionSmall"
                    text: "variant: " + modelData.v
                    color: Theme.textDisabled
                }
            }
        }
    }

    Divider { width: 400 }

    Text {
        variant: "body"
        color: Theme.textSecondary
        text: "Fallback: Inter → Noto Sans → system · JetBrains Mono → DejaVu Sans Mono"
    }
}
