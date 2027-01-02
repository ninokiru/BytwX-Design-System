cmake_minimum_required(VERSION 3.28)
project(BytwXDesignSystem VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Qml Quick QuickControls2 QuickLayouts QuickEffects QuickTest LinguistTools)

qt_standard_project_setup()

# ---------------------------------------------------------------------------
# i18n: lupdate/lrelease integration (source language = English, targets = vi_VN + others)
# ---------------------------------------------------------------------------
set(BYTWX_I18N_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/src")
set(BYTWX_I18N_TS_DIR "${CMAKE_CURRENT_SOURCE_DIR}/i18n")
set(BYTWX_I18N_LANGS "vi_VN")  # Add more: de_DE fr_FR zh_CN ...

# Collect all QML sources for lupdate
file(GLOB_RECURSE BYTWX_QML_SOURCES
    "${BYTWX_I18N_SOURCE_DIR}/*.qml"
)

# lupdate/lrelease: Qt6LinguistTools provides them; find_program covers minimal installs.
# CI installs qt6-tools-dev-tools (binaries live in /usr/lib/qt6/bin, on PATH via GITHUB_PATH).
find_program(QT_LUPDATE_EXECUTABLE lupdate HINTS /usr/lib/qt6/bin)
find_program(QT_LRELEASE_EXECUTABLE lrelease HINTS /usr/lib/qt6/bin)
# Namespaced target names: Design-System is consumed as a subdirectory by
# Desktop/Applications which define their own bytwx-i18n-* targets (CMP0002).
add_custom_target(bytwx-ds-i18n-update
    COMMAND ${QT_LUPDATE_EXECUTABLE}
        ${BYTWX_QML_SOURCES}
        -ts ${BYTWX_I18N_TS_DIR}/bytwx_${BYTWX_I18N_LANGS}.ts
    WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
    COMMENT "Updating translation files (lupdate)"
)

# lrelease target: compiles .ts -> .qm for deployment
add_custom_target(bytwx-ds-i18n-release
    COMMAND ${QT_LRELEASE_EXECUTABLE}
        ${BYTWX_I18N_TS_DIR}/bytwx_${BYTWX_I18N_LANGS}.ts
        -qm ${CMAKE_CURRENT_BINARY_DIR}/i18n/bytwx_${BYTWX_I18N_LANGS}.qm
    WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
    COMMENT "Releasing translation files (lrelease)"
)

# Install .qm files
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/i18n/bytwx_${BYTWX_I18N_LANGS}.qm
    DESTINATION ${CMAKE_INSTALL_DATADIR}/bytwx/i18n
    COMPONENT translations
)

option(BYTWX_BUILD_GALLERY "Build the bytwx-gallery dev preview app" ON)
option(BYTWX_BUILD_TESTS "Build runtime UI tests" ON)

# ---------------------------------------------------------------------------
# bytwx-fonts — bundled font registration (M2.3).
# ---------------------------------------------------------------------------
qt_add_library(bytwx-fonts STATIC
    src/Core/bxfonts.cpp
    src/Core/bxfonts.h
)
qt_add_resources(bytwx-fonts "fonts"
    PREFIX "/fonts"
    FILES
        assets/fonts/Inter-Variable.ttf
        assets/fonts/Inter-Italic-Variable.ttf
        assets/fonts/JetBrainsMono-Variable.ttf
        assets/fonts/LICENSE-OFL.txt
)
target_link_libraries(bytwx-fonts PUBLIC Qt6::Gui)
target_include_directories(bytwx-fonts PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/src/Core)

# ---------------------------------------------------------------------------
# BytwX.Core — design tokens (Theme singleton). Phase-2/M2.2–M2.4.
# ---------------------------------------------------------------------------
qt_add_library(bytwx-core STATIC)
set_source_files_properties(src/Core/Theme.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)
qt_add_qml_module(bytwx-core
    URI BytwX.Core
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/qml/BytwX/Core
    QML_FILES
        src/Core/Theme.qml
    DEPENDENCIES
        QtQuick
)
target_link_libraries(bytwx-core PUBLIC bytwx-fonts Qt6::Quick)

# ---------------------------------------------------------------------------
# BytwX.Primitives — Text, Icon, Divider, Surface. Phase-2/M2.7.
# ---------------------------------------------------------------------------
file(GLOB DESIGN_ICONS RELATIVE ${CMAKE_CURRENT_SOURCE_DIR} CONFIGURE_DEPENDS icons/src/*.svg)

qt_add_library(bytwx-primitives STATIC)
qt_add_qml_module(bytwx-primitives
    URI BytwX.Primitives
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/qml/BytwX/Primitives
    QML_FILES
        src/Primitives/Text.qml
        src/Primitives/Icon.qml
        src/Primitives/Divider.qml
        src/Primitives/Surface.qml
    RESOURCES
        ${DESIGN_ICONS}
    DEPENDENCIES
        QtQuick
)
target_link_libraries(bytwx-primitives PUBLIC bytwx-coreplugin Qt6::Quick)
# ---------------------------------------------------------------------------
# BytwX.Controls — core controls. Phase-2/M2.7 (M2.3 milestone).
# ---------------------------------------------------------------------------
qt_add_library(bytwx-controls STATIC)
qt_add_qml_module(bytwx-controls
    URI BytwX.Controls
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/qml/BytwX/Controls
    QML_FILES
        src/Controls/Button.qml
        src/Controls/Switch.qml
        src/Controls/Checkbox.qml
        src/Controls/TextField.qml
        src/Controls/Slider.qml
        src/Controls/Dialog.qml
        src/Controls/Menu.qml
        src/Controls/Popover.qml
        src/Controls/SearchField.qml
        src/Controls/Radio.qml
        src/Controls/Dropdown.qml
        src/Controls/Tab.qml
        src/Controls/Card.qml
        src/Controls/Group.qml
        src/Controls/Progress.qml
        src/Controls/Loading.qml
        src/Controls/Toast.qml
        src/Controls/Banner.qml
        src/Controls/OSD.qml
    DEPENDENCIES
        QtQuick
        QtQuick.Controls
        QtQuick.Layouts
        BytwX.Primitives
)
target_link_libraries(bytwx-controls PUBLIC bytwx-primitivesplugin Qt6::Quick Qt6::QuickControls2 Qt6::QuickLayouts)

# ---------------------------------------------------------------------------
# BytwX.Layout — navigation containers. Phase-2/M2.7.
# ---------------------------------------------------------------------------
qt_add_library(bytwx-layout STATIC)
qt_add_qml_module(bytwx-layout
    URI BytwX.Layout
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/qml/BytwX/Layout
    QML_FILES
        src/Layout/Sidebar.qml
        src/Layout/NavigationBar.qml
    DEPENDENCIES
        QtQuick
        QtQuick.Controls
        QtQuick.Layouts
        BytwX.Controls
)
target_link_libraries(bytwx-layout PUBLIC bytwx-controlsplugin Qt6::Quick Qt6::QuickControls2 Qt6::QuickLayouts)

# ---------------------------------------------------------------------------
# bytwx-gallery — component gallery (dev tool, not shipped). Phase-2/M2.11.
# ---------------------------------------------------------------------------
if(BYTWX_BUILD_GALLERY)
qt_add_executable(bytwx-gallery
    gallery/main.cpp
)
qt_add_qml_module(bytwx-gallery
    URI BytwX.Gallery
    VERSION 1.0
    QML_FILES
        gallery/Gallery.qml
        gallery/ColorsPage.qml
        gallery/TypographyPage.qml
        gallery/SpacingPage.qml
        gallery/PrimitivesPage.qml
        gallery/IconsPage.qml
        gallery/ControlsPage.qml
        gallery/OverlaysPage.qml
)
target_link_libraries(bytwx-gallery PRIVATE
    Qt6::Quick
    Qt6::QuickControls2
    bytwx-coreplugin
    bytwx-primitivesplugin
    bytwx-controlsplugin
    bytwx-layoutplugin
    bytwx-fonts
)
endif()

# ---------------------------------------------------------------------------
# Runtime UI tests (Qt Quick Test). TESTING.md — UI level.
# ---------------------------------------------------------------------------
enable_testing()
qt_add_executable(bytwx-ui-tests tests/qml/main.cpp)
target_link_libraries(bytwx-ui-tests PRIVATE
    Qt6::Quick
    Qt6::QuickControls2
    Qt6::QuickTest
    bytwx-coreplugin
    bytwx-primitivesplugin
    bytwx-controlsplugin
    bytwx-layoutplugin
    bytwx-fonts
)
add_test(
    NAME bytwx-ui-tests
    COMMAND bytwx-ui-tests
        -input ${CMAKE_CURRENT_SOURCE_DIR}/tests/qml
        -import ${CMAKE_CURRENT_BINARY_DIR}/qml
        -platform offscreen
    WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
)
set_tests_properties(bytwx-ui-tests PROPERTIES
    ENVIRONMENT "QT_QPA_PLATFORM=offscreen"
)
