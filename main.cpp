#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QObject>

// Remove the line below, as it's unnecessary
// #include "main.moc"

class CarDashBoard : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int speed READ speed WRITE setSpeed NOTIFY speedChanged)
    Q_PROPERTY(int fuel READ fuel WRITE setFuel NOTIFY fuelChanged)
    Q_PROPERTY(int temperature READ temperature WRITE setTemperature NOTIFY temperatureChanged)

public:
    CarDashBoard(QObject *parent = nullptr) : QObject(parent), m_speed(0), m_fuel(100), m_temperature(25) {}

    int speed() const { return m_speed; }
    int fuel() const { return m_fuel; }
    int temperature() const { return m_temperature; }

    void setSpeed(int speed) {
        if (m_speed != speed) {
            m_speed = speed;
            emit speedChanged();
        }
    }

    void setFuel(int fuel) {
        if (m_fuel != fuel) {
            m_fuel = fuel;
            emit fuelChanged();
        }
    }

    void setTemperature(int temperature) {
        if (m_temperature != temperature) {
            m_temperature = temperature;
            emit temperatureChanged();
        }
    }

signals:
    void speedChanged();
    void fuelChanged();
    void temperatureChanged();

private:
    int m_speed;
    int m_fuel;
    int m_temperature;
};

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;

    CarDashBoard carDashboard;
    engine.rootContext()->setContextProperty("carDashboard", &carDashboard);

    engine.load(QUrl(QStringLiteral("qrc:/qt/qml/CarDashBoard/Main.qml")));


    return app.exec();
}
#include "main.moc"

