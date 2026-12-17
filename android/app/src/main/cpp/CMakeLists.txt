# On-phone speech-to-text: whisper.cpp (vendored in third_party/whisper.cpp)
# plus the app's small C bridge, dp_speech.c. Built for arm64-v8a only.
cmake_minimum_required(VERSION 3.22)
project(dp_speech C CXX)

set(WHISPER_DIR ${CMAKE_CURRENT_SOURCE_DIR}/../../../../../third_party/whisper.cpp)

# Shared libraries, so ggml can load the CPU variant that suits the phone at
# run time (plain ARMv8 on old phones, dot product and FP16 on newer ones).
set(BUILD_SHARED_LIBS ON CACHE BOOL "" FORCE)
set(GGML_NATIVE OFF CACHE BOOL "" FORCE)
set(GGML_BACKEND_DL ON CACHE BOOL "" FORCE)
set(GGML_CPU_ALL_VARIANTS ON CACHE BOOL "" FORCE)
set(GGML_OPENMP OFF CACHE BOOL "" FORCE)
set(WHISPER_BUILD_TESTS OFF CACHE BOOL "" FORCE)
set(WHISPER_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)
set(WHISPER_BUILD_SERVER OFF CACHE BOOL "" FORCE)
set(WHISPER_ALL_WARNINGS OFF CACHE BOOL "" FORCE)
set(WHISPER_BUILD_IS_DEV OFF CACHE BOOL "" FORCE) # report "1.9.6", not "1.9.6-dev"

# Always optimised, also in debug app builds: unoptimised ggml is ~50x slower,
# which makes speech unusable while developing with `flutter run`.
add_compile_options(-O3)
add_compile_definitions(NDEBUG)

add_subdirectory(${WHISPER_DIR} whisper)

add_library(dp_speech SHARED dp_speech.c)
target_link_libraries(dp_speech PRIVATE whisper ggml ggml-base log)
target_compile_options(dp_speech PRIVATE -O3 -fvisibility=hidden)
