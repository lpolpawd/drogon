cmake_minimum_required(VERSION 3.5)
project(myapp CXX)
set(CMAKE_CXX_STANDARD 17)

find_package(Drogon CONFIG REQUIRED)
add_executable(myapp main.cc)
target_link_libraries(myapp PRIVATE Drogon::Drogon)