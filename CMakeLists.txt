cmake_minimum_required(VERSION 3.21)
project(
  sample-gtest-params
  LANGUAGES CXX
  VERSION 1.0
  DESCRIPTION "A sample gtest params project"
)

set(CMAKE_CXX_STANDARD 14)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -O0 --coverage -fno-inline -fno-inline-small-functions -fno-default-inline")

list(APPEND CMAKE_MODULE_PATH ${CMAKE_CURRENT_SOURCE_DIR}/cmake)

include(GNUInstallDirs)

# Add main app
add_executable(${PROJECT_NAME}
  src/main.cpp
)
target_include_directories(${PROJECT_NAME}
  PRIVATE ${CMAKE_SOURCE_DIR}/src
)

install(
  TARGETS ${PROJECT_NAME}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

# Enable testing
find_package(GTest REQUIRED)
enable_testing()
add_executable(${PROJECT_NAME}-test
  test/test_myclass.cpp
)
target_include_directories(${PROJECT_NAME}-test
  PRIVATE ${CMAKE_SOURCE_DIR}/src
)
target_link_libraries(${PROJECT_NAME}-test
  PRIVATE
    GTest::GTest
    GTest::Main
)

# Add test to CMake
add_test(NAME ${PROJECT_NAME}-test COMMAND ${PROJECT_NAME}-test)
