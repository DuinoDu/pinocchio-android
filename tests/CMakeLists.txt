find_package(GTest CONFIG REQUIRED)

add_executable(pinocchio_android_smoke_test
  pinocchio_smoke_test.cpp
)

target_link_libraries(pinocchio_android_smoke_test
  PRIVATE
    pinocchio::pinocchio
    GTest::gtest
    GTest::gtest_main
)

add_test(NAME pinocchio_android_smoke_test COMMAND pinocchio_android_smoke_test)
install(TARGETS pinocchio_android_smoke_test RUNTIME DESTINATION bin)
