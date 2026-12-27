// bytwx-gallery — Design System preview app (Phase-2/M2.11 skeleton).
// Dev tool, not shipped as a user application.
#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include "../src/Core/bxfonts.h"

int main(int argc, char *argv[]) {
    QGuiApplication app(argc, argv);
    BytwX::loadBundledFonts();
    QQmlApplicationEngine engine;
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreationFailed, &app,
        []() { QCoreApplication::exit(-1); }, Qt::QueuedConnection);
    engine.loadFromModule("BytwX.Gallery", "Gallery");
    return app.exec();
}
