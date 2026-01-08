cmake_minimum_required(VERSION 3.16)

project(CarDashBoard VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Find the necessary Qt6 components
find_package(Qt6 REQUIRED COMPONENTS Quick)

# Add standard project setup for Qt
qt_standard_project_setup(REQUIRES 6.8)

# Add executable for the app
qt_add_executable(appCarDashBoard
    main.cpp
)

# Add QML module (including QML files)
qt_add_qml_module(appCarDashBoard
    URI CarDashBoard
    VERSION 1.0
    QML_FILES
        Main.qml
        Speedometer.qml
        FuelGauge.qml
        TemperatureGauge.qml
)

# Enable AUTOMOC to allow Qt to handle MOC generation
set_target_properties(appCarDashBoard PROPERTIES
    AUTOMOC ON  # Automatically handle MOC
)

# Link the necessary Qt6 libraries (QtQuick is required)
target_link_libraries(appCarDashBoard
    PRIVATE Qt6::Quick
)

# If necessary, install the executable (optional)
include(GNUInstallDirs)
install(TARGETS appCarDashBoard
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
