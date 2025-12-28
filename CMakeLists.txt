cmake_minimum_required(VERSION 3.21)
project(SomniaVN LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick Qml)

qt_standard_project_setup()

qt_add_executable(SomniaVN
    src/main.cpp
    src/vnengine.h
    src/vnengine.cpp
)

qt_add_qml_module(SomniaVN
    URI SomniaVN
    VERSION 1.0

    QML_FILES
        qml/Main.qml
        qml/Effects.qml

    RESOURCES
        assets/images/field.jpg
        assets/images/hut.jpg
        assets/images/hut_inside.jpg
        assets/images/candle.jpg
        assets/images/field_notebook.jpg
        assets/images/open_notebook.jpg
        assets/images/dot.jpg
)

target_link_libraries(SomniaVN PRIVATE Qt6::Quick Qt6::Qml)

qt_finalize_executable(SomniaVN)
