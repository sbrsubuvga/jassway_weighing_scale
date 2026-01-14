# CMakeLists.txt for Windows plugin

cmake_minimum_required(VERSION 3.14)
project(jassway_weighing_scale_plugin LANGUAGES CXX)

set(PLUGIN_NAME "jassway_weighing_scale_plugin")

add_library(${PLUGIN_NAME} SHARED
  "jassway_weighing_scale_plugin.cpp"
  "sensor_dll_bindings.cpp"
)

target_include_directories(${PLUGIN_NAME} INTERFACE
  "${CMAKE_CURRENT_SOURCE_DIR}/include")

target_link_libraries(${PLUGIN_NAME} PRIVATE flutter flutter_wrapper_plugin)

# Copy DLL files to build output directory
add_custom_command(TARGET ${PLUGIN_NAME} POST_BUILD
  COMMAND ${CMAKE_COMMAND} -E copy_if_different
    "${CMAKE_CURRENT_SOURCE_DIR}/SensorDll.dll"
    $<TARGET_FILE_DIR:${PLUGIN_NAME}>/SensorDll.dll
  COMMENT "Copying SensorDll.dll to output directory"
)

# List of absolute paths to libraries that should be bundled with the plugin.
# This list could contain prebuilt libraries, or libraries created by an
# external build triggered from this build file.
set(jassway_weighing_scale_plugin_bundled_libraries
  "${CMAKE_CURRENT_SOURCE_DIR}/SensorDll.dll"
  PARENT_SCOPE
)

