#include <QApplication>
#include <QQmlApplicationEngine>
#include <QQmlComponent>
#include <QQuickWindow>
#include <QScreen>
#include <QDebug>

#include <iostream>

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    QQmlApplicationEngine engine;

    // Register the Singleton
    qmlRegisterSingletonType(QUrl("qrc:/ui/qml/AppState.qml"), "AppState", 1, 0, "AppState");

    // Load components
    QQmlComponent mainComp(&engine, QUrl("qrc:/ui/qml/MainDisplay.qml"));
    QQmlComponent touchComp(&engine, QUrl("qrc:/ui/qml/TouchDisplay.qml"));

    QObject *mainObj = mainComp.create();
    QObject *touchObj = touchComp.create();

    if (!mainObj || !touchObj) {
        qCritical() << "Failed to load QML windows:" << mainComp.errors() << touchComp.errors();
        return -1;
    }

    auto *mainWin  = qobject_cast<QQuickWindow*>(mainObj);
    auto *touchWin = qobject_cast<QQuickWindow*>(touchObj);

    if (!mainWin || !touchWin) {
        qCritical() << "QML root items are not windows.";
        return -1;
    }

    const QList<QScreen*> screens = QGuiApplication::screens();

    //// Assign screens: index 0 = main, index 1 = touchscreen (if exists)
    std::cout << "Number screens" << screens.size() << std::endl;
    if (screens.size() >= 1) {
        mainWin->setScreen(screens.at(0));
        mainWin->setTitle("Main Display");
        mainWin->show();
    }

    if (screens.size() >= 2) {
        touchWin->setScreen(screens.at(1));
        touchWin->setTitle("Touch Display");
        touchWin->show();
    } else {
        // Fallback: show on same screen and offset a bit
        touchWin->setTitle("Touch Display (same screen)");
        touchWin->setWidth(400);
        touchWin->setHeight(300);
        touchWin->setX(mainWin->x() + 80);
        touchWin->setY(mainWin->y() + 80);
        touchWin->show();
    }

    return app.exec();
}
