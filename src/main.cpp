#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QtQml/qqml.h>
#include "vnengine.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    qmlRegisterType<VNEngine>("SomniaVN", 1, 0, "VNEngine");
    QQmlApplicationEngine engine;
    engine.loadFromModule("SomniaVN", "Main");

    if (engine.rootObjects().isEmpty())
        return -1;
    return app.exec();
}
