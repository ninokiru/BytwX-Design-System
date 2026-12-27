cmake_minimum_required(VERSION 3.28)
project(BytwXDesignSystem VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Qml Quick QuickControls2 QuickEffects QuickTest)

qt_standard_project_setup()

option(BYTWX_BUILD_GALLERY "Build the bytwx-gallery dev preview app" ON)

# ---------------------------------------------------------------------------
# BytwX.Core — design tokens (Theme singleton). Phase-2/M2.2–M2.4.
# ---------------------------------------------------------------------------
qt_add_library(bytwx-core STATIC)
set_source_files_properties(src/Core/Theme.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)
qt_add_qml_module(bytwx-core
    URI BytwX.Core
    VERSION 1.0
    QML_FILES
        src/Core/Theme.qml
)

# ---------------------------------------------------------------------------
# BytwX.Primitives — Text, Icon, Divider, Surface. Phase-2/M2.7.
# ---------------------------------------------------------------------------
file(GLOB DESIGN_ICONS CONFIGURE_DEPENDS icons/src/*.svg)

qt_add_library(bytwx-primitives STATIC)
qt_add_qml_module(bytwx-primitives
    URI BytwX.Primitives
    VERSION 1.0
    QML_FILES
        src/Primitives/Text.qml
        src/Primitives/Icon.qml
        src/Primitives/Divider.qml
        src/Primitives/Surface.qml
    RESOURCES
        ${DESIGN_ICONS}
)
target_link_libraries(bytwx-primitives PUBLIC bytwx-coreplugin)

# ---------------------------------------------------------------------------
# BytwX.Controls — core controls. Phase-2/M2.7 (M2.3 milestone).
# ---------------------------------------------------------------------------
qt_add_library(bytwx-controls STATIC)
qt_add_qml_module(bytwx-controls
    URI BytwX.Controls
    VERSION 1.0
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
)
target_link_libraries(bytwx-controls PUBLIC bytwx-primitivesplugin)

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
)
add_test(
    NAME bytwx-ui-tests
    COMMAND bytwx-ui-tests
        -input ${CMAKE_CURRENT_SOURCE_DIR}/tests/qml
        -platform offscreen
        -o ${CMAKE_CURRENT_BINARY_DIR}/uitest-results.xml,xml
    WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
)
