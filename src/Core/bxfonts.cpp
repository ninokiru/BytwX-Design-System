#include "bxfonts.h"

#include <QDir>
#include <QFontDatabase>

namespace BytwX {

void loadBundledFonts() {
    const QDir fontsDir(QStringLiteral(":/fonts"));
    const QStringList ttf = fontsDir.entryList(QStringList() << QStringLiteral("*.ttf"),
                                               QDir::Files);
    for (const QString& f : ttf) {
        const QString path = fontsDir.filePath(f);
        const int id = QFontDatabase::addApplicationFont(path);
        if (id < 0) {
            qWarning() << "Failed to load bundled font:" << path;
        }
    }
}

} // namespace BytwX
