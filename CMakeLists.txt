cmake_minimum_required(VERSION 3.28)
project(BytwXDesignSystem VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Qml Quick)

qt_standard_project_setup()

qt_add_library(bytwx-core STATIC)
set_source_files_properties(src/Core/Theme.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)
qt_add_qml_module(bytwx-core
    URI BytwX.Core
    VERSION 1.0
    QML_FILES
        src/Core/Theme.qml
)
