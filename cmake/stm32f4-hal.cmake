FetchContent_Declare(
  stm32f4xx_hal_driver
  GIT_REPOSITORY https://github.com/STMicroelectronics/stm32f4xx_hal_driver.git
  GIT_TAG v1.8.5
  SOURCE_DIR ${CMAKE_SOURCE_DIR}/third-party/stm32f4xx_hal_driver
)

message(NOTICE "stm32f4xx hal driver v1.8.5 is using.")

FetchContent_MakeAvailable(stm32f4xx_hal_driver)

FetchContent_Declare(
  cmsis_device_f4
  GIT_REPOSITORY https://github.com/STMicroelectronics/cmsis_device_f4.git
  GIT_TAG v2.6.11
  SOURCE_DIR ${CMAKE_SOURCE_DIR}/third-party/cmsis_device_f4
)

message(NOTICE "cmsis device f4 v2.6.11 is using.")

FetchContent_MakeAvailable(cmsis_device_f4)

FetchContent_Declare(
  arm_cmsis_5
  GIT_REPOSITORY https://github.com/ARM-software/CMSIS_5.git
  GIT_TAG 5.9.0
  SOURCE_DIR ${CMAKE_SOURCE_DIR}/third-party/arm_cmsis_5
)

message(NOTICE "arm cmsis 5 v5.9.0 is using.")

FetchContent_MakeAvailable(arm_cmsis_5)