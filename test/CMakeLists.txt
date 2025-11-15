enable_testing()

add_executable(test_example)

target_sources(test_example PRIVATE test_example.c)
target_link_libraries(test_example unity)
add_test(NAME test_example COMMAND test_example)