####################################################################
# Automatically-generated file. Do not edit!                       #
####################################################################

set(SDK_PATH "/Users/japresto/.silabs/slt/installs/conan/p/simplf21f16a407b39/p")
set(COPIED_SDK_PATH "simplicity_sdk_2026.6.2")
set(PKG_PATH "/Users/japresto/.silabs/slt/installs")

add_library(slc OBJECT
    "../${COPIED_SDK_PATH}/boards/hardware/board/src/sl_board_control_gpio.c"
    "../${COPIED_SDK_PATH}/boards/hardware/board/src/sl_board_init.c"
    "../${COPIED_SDK_PATH}/boards/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_eusart/sl_mx25_flash_shutdown.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_assert.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_core_cortexm.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_syscalls.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32MG24/Source/startup_efr32mg24.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32MG24/Source/system_efr32mg24.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/gpio/src/sl_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_cmu.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_emu.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_eusart.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_msc.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_prs.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_system.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_timer.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_eusart.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_ldma.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_prs.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_syscfg.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_system.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager_hal_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager_init.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager_init_hal_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_init/src/sl_device_init_dcdc_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_init/src/sl_device_init_emu_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/clocks/sl_device_clock_efr32xg24.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/devices/sl_device_peripheral_hal_efr32xg24.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/dma/sl_device_dma_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_clock.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_dma.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_peripheral.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/mpu/src/sl_mpu_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sl_main/src/sl_main_init.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sl_main/src/sl_main_init_memory.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sl_main/src/sl_main_process_action.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/udelay/src/sl_udelay.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/udelay/src/sl_udelay_armv6m_gcc.S"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_built_in_phys/efr32xg24/sl_rail_ble_config_38M4Hz.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_built_in_phys/efr32xg24/sl_rail_ble_config_39MHz.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_built_in_phys/efr32xg24/sl_rail_ble_config_40MHz.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_built_in_phys/efr32xg24/sl_rail_ieee802154_config_38M4Hz.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_built_in_phys/efr32xg24/sl_rail_ieee802154_config_39MHz.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_built_in_phys/efr32xg24/sl_rail_ieee802154_config_40MHz.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_built_in_phys/efr32xg24/sl_rail_rfsense_ook_config_38M4Hz.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_built_in_phys/efr32xg24/sl_rail_rfsense_ook_config_39MHz.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_built_in_phys/efr32xg24/sl_rail_rfsense_ook_config_40MHz.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_built_in_phys/sl_rail_util_built_in_phys.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_pa_conversions/sl_rail_util_pa_conversions.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_pa_conversions/sl_rail_util_pa_tables.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_protocol/sl_rail_util_protocol.c"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_sequencer/sl_rail_util_sequencer.c"
    "../app_init.c"
    "../app_process.c"
    "../autogen/rail_config.c"
    "../autogen/sl_board_default_init.c"
    "../autogen/sl_event_handler.c"
    "../autogen/sl_rail_util_callbacks.c"
    "../autogen/sl_rail_util_init.c"
    "../main.c"
)

target_include_directories(slc PUBLIC
   "../config/rail"
   "../config"
   "../autogen"
   "../."
    "../${COPIED_SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32MG24/Include"
    "../${COPIED_SDK_PATH}/boards/hardware/board/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src"
    "../${COPIED_SDK_PATH}/cmsis/Core/Include"
    "../${COPIED_SDK_PATH}/cmsis/Core/Include/m-profile"
    "../${COPIED_SDK_PATH}/cmsis/Core/Include/a-profile"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_init/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/gpio/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/src"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/inc/arm"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/mpu/inc"
    "../${COPIED_SDK_PATH}/boards/hardware/driver/mx25_flash_shutdown/inc/sl_mx25_flash_shutdown_eusart"
    "../${COPIED_SDK_PATH}/rail_library/common"
    "../${COPIED_SDK_PATH}/rail_library/protocol/ble"
    "../${COPIED_SDK_PATH}/rail_library/protocol/ieee802154"
    "../${COPIED_SDK_PATH}/rail_library/protocol/wmbus"
    "../${COPIED_SDK_PATH}/rail_library/protocol/zwave"
    "../${COPIED_SDK_PATH}/rail_library/chip/efr32/efr32xg2x"
    "../${COPIED_SDK_PATH}/rail_library/protocol/sidewalk"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sl_main/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sl_main/src"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_built_in_phys/efr32xg24"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_callbacks"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_compatible_pa"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_pa_conversions"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_pa_tables/efr32xg24"
    "../${COPIED_SDK_PATH}/rail_library/plugin/sl_rail_util_protocol"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/udelay/inc"
)

target_compile_definitions(slc PUBLIC
    "EFR32MG24B310F1536IM48=1"
    "SL_CODE_COMPONENT_SYSTEM=system"
    "HARDWARE_BOARD_DEFAULT_RF_BAND_2400=1"
    "HARDWARE_BOARD_SUPPORTS_1_RF_BAND=1"
    "HARDWARE_BOARD_SUPPORTS_RF_BAND_2400=1"
    "HFXO_FREQ=39000000"
    "SL_BOARD_NAME=\"BRD2601B\""
    "SL_BOARD_REV=\"A01\""
    "SL_CLOCK_MANAGER_AUTO_BAND_VALID=1"
    "SL_CODE_COMPONENT_CLOCK_MANAGER=clock_manager"
    "SL_COMPONENT_CATALOG_PRESENT=1"
    "SL_CODE_COMPONENT_DEVICE_PERIPHERAL=device_peripheral"
    "SL_CODE_COMPONENT_GPIO=gpio"
    "SL_CODE_COMPONENT_HAL_COMMON=hal_common"
    "SL_CODE_COMPONENT_HAL_GPIO=hal_gpio"
    "SL_CODE_COMPONENT_HAL_LDMA=hal_ldma"
    "SL_CODE_COMPONENT_INTERRUPT_MANAGER=interrupt_manager"
    "CMSIS_NVIC_VIRTUAL=1"
    "CMSIS_NVIC_VIRTUAL_HEADER_FILE=\"cmsis_nvic_virtual.h\""
    "SL_RAIL_LIB_MULTIPROTOCOL_SUPPORT=0"
    "SL_CODE_COMPONENT_CORE=core"
    "SL_RAIL_UTIL_PA_CONFIG_HEADER=<sl_rail_util_pa_config.h>"
    "SL_RAIL_UTIL_PA_PLUGIN_HEADER=<sl_rail_util_pa_conversions.h>"
    "SL_RAIL_UTIL_PA_TABLES_CONFIG_HEADER=<sl_rail_util_pa_tables_config.h>"
)

target_link_libraries(slc PUBLIC
    "-Wl,--start-group"
    "gcc"
    "c"
    "m"
    "nosys"
    "${CMAKE_CURRENT_LIST_DIR}/../${COPIED_SDK_PATH}/rail_library/autogen/librail_release/librail_efr32xg24_gcc_release.a"
    "-Wl,--end-group"
)
target_compile_options(slc PUBLIC
    $<$<COMPILE_LANGUAGE:C>:-mcpu=cortex-m33>
    $<$<COMPILE_LANGUAGE:C>:-mthumb>
    $<$<COMPILE_LANGUAGE:C>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:C>:-mfloat-abi=hard>
    $<$<COMPILE_LANGUAGE:C>:-mcmse>
    $<$<COMPILE_LANGUAGE:C>:-Wall>
    $<$<COMPILE_LANGUAGE:C>:-Wextra>
    $<$<COMPILE_LANGUAGE:C>:-Og>
    $<$<COMPILE_LANGUAGE:C>:-fdata-sections>
    $<$<COMPILE_LANGUAGE:C>:-ffunction-sections>
    $<$<COMPILE_LANGUAGE:C>:-fomit-frame-pointer>
    $<$<COMPILE_LANGUAGE:C>:-g>
    $<$<COMPILE_LANGUAGE:C>:--specs=nano.specs>
    $<$<COMPILE_LANGUAGE:C>:-fno-lto>
    $<$<COMPILE_LANGUAGE:CXX>:-mcpu=cortex-m33>
    $<$<COMPILE_LANGUAGE:CXX>:-mthumb>
    $<$<COMPILE_LANGUAGE:CXX>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:CXX>:-mfloat-abi=hard>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-rtti>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-exceptions>
    $<$<COMPILE_LANGUAGE:CXX>:-mcmse>
    $<$<COMPILE_LANGUAGE:CXX>:-Wall>
    $<$<COMPILE_LANGUAGE:CXX>:-Wextra>
    $<$<COMPILE_LANGUAGE:CXX>:-Og>
    $<$<COMPILE_LANGUAGE:CXX>:-fdata-sections>
    $<$<COMPILE_LANGUAGE:CXX>:-ffunction-sections>
    $<$<COMPILE_LANGUAGE:CXX>:-fomit-frame-pointer>
    $<$<COMPILE_LANGUAGE:CXX>:-g>
    $<$<COMPILE_LANGUAGE:CXX>:--specs=nano.specs>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-lto>
    $<$<COMPILE_LANGUAGE:ASM>:-mcpu=cortex-m33>
    $<$<COMPILE_LANGUAGE:ASM>:-mthumb>
    $<$<COMPILE_LANGUAGE:ASM>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:ASM>:-mfloat-abi=hard>
    "$<$<COMPILE_LANGUAGE:ASM>:SHELL:-x assembler-with-cpp>"
)

set(post_build_command )
set_property(TARGET slc PROPERTY C_STANDARD 17)
set_property(TARGET slc PROPERTY CXX_STANDARD 17)
set_property(TARGET slc PROPERTY CXX_EXTENSIONS OFF)

target_link_options(slc INTERFACE
    -mcpu=cortex-m33
    -mthumb
    -mfpu=fpv5-sp-d16
    -mfloat-abi=hard
    "-T${CMAKE_CURRENT_LIST_DIR}/../autogen/linkerfile.ld"
    --specs=nano.specs
    -Wl,-Map=$<TARGET_FILE_DIR:rail_soc_tone_generator>/rail_soc_tone_generator.map
    -fno-lto
    -Wl,--gc-sections
)

# BEGIN_SIMPLICITY_STUDIO_METADATA=eJztfQtz2ziW7l/pcm3d2ns3lvgWlU33VDpxur03TnJtZ3a3NlssioJsTkiRQ1K201vz3y/Al/gmAQIQNDXzSCKJxPm+gwPg4HXO/1zcXd98+Xj97vr+P627+6/vrz9bX97f3F28vnjzpxff+/btpycQxW6w//nbhbyQvl3Ab8DeCbbu/gF+9fX+w6X57eJPv3z79m3/JoyCvwAngY/sbR/Anw/Owg+2Bw8sYpAcwsXBeRfsd+7DIrJdz4oDx0qCPbAewB5EdhJEiwfHSUXAkkIQJT/uHPg3LKgo+SIVBB+A/3uzC7wtiI7SnLTs2jM9TyLxHc8VT7seqD67dQML4k8g5XiRfkSSUpw5crCFDybRAaRfeu7+e/rNzvZi+NWyDWiZIepAWpMde5bjBc53y7f39gOIrCB2XM9DqrIytovHWThGxCURAIwEbQI72qKykyjwGMlIreyQwD/cvZvAP+JEYiTKB34Q/SgVF4EH2GYYydqCJ9cBGaets3U4iAH+gXkdhbaV2BsPxMwlObbnbWznOytJ/ouiWzvPjh+t+PGQbIPnvQUOsR0l7JUYBQnsnti3KFhbrEXE4K8HONYAZn1dEM3t3To68jfu3vEOW/DFTh7hx0PkImnJAQ4br5f5OLbMpC6zcWhJ9nbx4pvi+/TTT2zG7Xvgh3DcAWxGbvuQBLCozqG7Vmtvf7v6dH93effx7a8Lf5sK3BxcDw7N1RprV+P0EWkLdvbBS9Jub+FQlHB7f2W9C/wQqm2fxLnBUQPvFCXDzi2xveCBtgDwhAp/tPdbD0RsC6ep9e5+n50I6mbTLp2m7tO+LULfLTzC5kTaBZZtnlsvlj9wAxJ7CxvJibsy+NAil+CC+O9d92X/dJd+ZKL62IVjlOu4yQ8r3n63FEkxFsZCmTIhRGPbLoj81CcYmBn2vNb7Rs9771PXeuStnnfvXMgx2H+0N/GkAnqKufpwqyo3vykaRiF9iIJDNJFNV2n17i6BXvIhtMAuUhX/QdHyzrTphLVNG/brcOqFfCN7vwyXqTHsFHknG7YmrTbqGn5Zq+by0zKrjmVFs8tSPcuM3bITWLt/JaH8I06ALyDjDly4hHsXOjBN7Drr1OjYWMloo8rSTtZVw/U1Mx9XT6f2nOOyHx4VcyuLt2zHD8VjXcKizRbEIpLNUFHmujlEti8g2xIXfb6JIybfDBdlvo5/EJBtjooyV7TCKSDZAhZtthDFfheISPiIjDZn34alx07khmgOICD1FkDaGgg9T0TeOSzKbIGQvRdg0ntly/4i0i2BUWa8iyNHxP6rxEWZ70PoRCIOUCUu6nxdEau3gMWArRUGQjbhGjbKvB93YrbiEhd1vi9i0n1hwdZVROyxclS0udpCzh8KWLTZOrbzCETkWwKjzPg7+BE79l5AyhVklDl7cEYiIOECFgO2LxtbxJlhFRoj1uhEgrsXcvGyCyJtLYDE9YGQVX9ERpuzoL6Xx8j38sT0vTw2vpdvu94meBGQcAUZbc6h/bgRc0uiCo0261hExzNHRZvrk4hbiTkqylxDZy/ickABizbbSETXI0dFn6sVuw97yE9MzlV0lLnHTmQnzmNobwWkXgdHmzkQd0yuYaPNW8h9mJjJPkwMp+K7BxHplsDoMxbzUMQRGGXGos4UWc0TD6JOFA+sZoqibqay2kt92toituACFmW2z9tAxB66gEWHrZ/fqxSHaBURmwPNolDtAsb8RDPGC5MenfZQ624EiMivHNQuhc+5dBBHDsF1g+E76pUbV0wtLNfgsiZ9CRkteyFh21aTqttRsPVoczkrNsR3CNds0j1lW7EiYDVXkFEmLhZZJuYsoCUzMmIh7ZfEdPGHv+YY4O4ZjQEnsyTIqGcMoG9JYrGkQtAVi2EHHCbNA+fRZhvKQ7MI45HleFLF8ezk6nooerkmmvlNMC8RHW8RhV2OhRq39PysKOQKMNTYhSByw0cQwdFdFI51SOc3AtdaGcc+u6HUfFhqoqHa5kVhR3i8brjNi0KO9AD/lDYvCsc6JAZMreRHyOeoICbfIzCePV3aHeCEyZjS2WXrhy8PfCI19Og5Y9bs+erQeGoadk301IzuW/KdLTe0CwEsu+Bw1WgqnKLxVhojmvmLYMU5x+4eowVS1GkYmurPmYNR9cfKqKAnGASQ7MYIUINDbcArYpIKxBH7+vD8HoLq3P0YTfYkPW+q1voEqYmIuvWIxfQISLh+zt0nIIoOYUJjxYmst2tG2RuNuTbRKhw/dmNrD6vBenKj5MB3stBSbNqzQHLLblzcwm81W04L6Om11Ifq7HpgVzTtFjtjM9U72ZYQsAS8+Dw74z7Ww+iE65nrYedPvxHQGQafZ73WARSV2gvr/JZdu6lw7C8aGs674l5Y4jWZ8CBAOwl5e59QYtkaQqaeJlvzD7lO+pDWCgsP2U3w5tgzgma7XQGneds0RMH9NF4utzTtKob5rkpZXN6/icCsAoXC0YtWsRwbV51hNxZKdRhGgQPi2LKdhLND0lWNbTRn2BGXLe0EFlN0yVUMDFq7AMyYN4UTc2yjEW6APWyBZ/84/fia4eDZd2USi67rKH++JWZlWXbkPxm+9eA4i7vT0mpAOb/+OK8djs05V2Pemo/yT9eAya7GOIHvB9P855l115W2aYu27u04dneuY/PqkTPK5ZHebhAY9dhxpFcAYr0oZjCzwP7AJYxNvYoKqXOQQy0APrdn69iPcuegz8o8ReMo5M5EH7oen4X9Fv5S8jwGEZc7q030Eea91DbyOLGTA5czcXXsR7lT0M9aAsLyL3t7Bg6eZa6h3PU6yp1rmTy3kOocmtJnWSqKF+p5MX8WVcnUrJXMHQO+525O4I0Bn1dalZRh2kscZRKbTVZE2s3bXAb3JvqK6Fke4yn0X5c7pw74OVc1/VPwrWApGz7DYw35ZvrQ2Gv33FzCus3P9whhKZHt7w57Lqc0a+grcufAz3ODcodfkTvPdPh4sw3DmenM5mVk+VJd/rbTFD6HCKfTuzX8+Gd027C5haCqIyeIMNUH/lS+Qkv6HCq8rq7VGOBfUWsD5xQUuIYbO+RvJ+xT2U1d9BwSnELZ1tBjB6ptw+YXu7KGnCQyZSf4BHBZMW2Cz8XOB3+y8bYtfg4ZbuExaxywgl+ebBEsnwRyWHfJlIOWXY4y5/pRvGEDCrAzh4Y78lLsbOeDN3T8mBjdzgdv3LnMueM2b9i5TApDH2/kR7HzRwve2EupJ16E3kbu08T7FK13UUM9/WkhXn1UpqklEldsJhD0VIIcouE1q6wqLd8tJJhbCnF65nhh/zQnaFCUAE7r10eqRaVVhM/Z90sjHXBbWOqmQWGFKS+JVyPq5jF7jSYvh1eKxW4W+JkUu1mglDHo7NAJ20cNAgU+J2VCgwO/5ZxuGhTWdY4lcVrb6WUyd5GnVhLPhZ4hRrgrPqc8O1QZOzh4mxWt5c5mXT6VsetkPGZP8aujx8lYeNihSfv7+pORmDv9r/e1J6NxlE+prz8lE4xVDRoTnt6f+39odq6bwI62/SHcWs8/wsef7WgsTUe3HLL519z+PxVN/9pvprlloZDsc2EPdZlzLDsrCSJJooBB7z+BRVM26/F+7ny7hpqqo9StrNw5aomdX+vUL69OIIBzWVXQ5U3/RdGtnWfHj1b8eEi2wfMJYg90xEBow8r9QjqBwrpFMO0t8lXCDrHlbfJe0j2/Et3eZJjxqqc+qcSIO51RsOxUBoyiuFeNbRR/h2nQKDhvaQi+6b7buwDfb8sT0xF2xJdhFKT2SDyeZ1EGHxzHoruKk5a7RBopc++VaJcNocQDObqxbfrUIwINYq/LpO6rta/RprragjACjp2ArWV7rh1TjvDewXhM9iTmXbbG5CJkB4G2NGLILI669yLGPN/eAJz8kbrI4IWuY9uBti6JWLco3AIXveaCSICmF/x8VWUOtCpoGCj7wS+yXc/y3E1kR/2hT8hCKbR9KCSMqnar6Mubjkc5I8rtxGf5O7pj5ADGQhYRzuxKmAWiKIjSAAh0B4sh2N2iiVjQz2MyBHxicpIerDtgJ4eII9yqQCzEXBoaUSvj1sSI29epGhetlsWxWc1oU3wb1OTWNDbgtk5FRUESOMHYmaj2Qv7E2VxPTwRfZ6ezgtMSSlk2JBL4VZwBT0dLtqTqAgBMSZF1bU4FHkvhoJajsGW3fNJaPRULbApkVf3sbw7T8jL11HJaAAfVpHKWLamk1coXNg5msnr849l+mtXdpgVwUEgqZ9mSSlqPfGHjYCarx9jdgmfb+z6nKosyOKilELXskk1ap6fAjwmedNGip9adRzfEda/SdHJkq+1FJrqXWbvnqcoQcisOgYOCEjL0caGYZQp7WYJf9mIgXoY/OSVyPkw3mnrsyD4kwQMYXyNrvJZqAPKMgAfsmGjUKooocyqmezB5gQubVZ3lhJcNBstROFx7k9A7PIwmUejaYk45HBI0uTi4XmKhmNaPP6a6hz2dzLQ5xGAnA6c6aIV+5z5Yqnmj/f4H1aMK9ZEh1d2yXxllY9WWg/DmnOlp+P4icx9COVsF0S4G+xhYQfBdZB0MwpythKp1rW9E496FjoXpi8d8ACQTwxdPA0MoaZq9JglHvQsdA7MXkPkASBZmL6AGhlBS7e2zMYTdJJiKqzPz+PKwEyEU9yGUDF0doXQwCJO+qyMU9y50zFwdoZgPgGTn6gilgSGU9F0doah3oWPm6gjFfAAkO1dHKA0MoWR9YLgP5imdwWFUTPaDqhJRWoMNpDVrw7ZeEl97K8X2fE24a4ROeAvFrRcOexNJg8u6qNMO7flmUi2Nszqrogd+4qLV0EbdX36efX7rqxfHt0Oryx76bfIN3mGmiQ0rSiySR0gU+FU1xrWFYNQkabfaUBvbA5ckFTnxXCaVHiCzmpNvhhVwthvfCoNnqBqQJO7+wfLtMER/pzgtCf7Ova4yFXU4kpigZ7vXE+XJZ6klmbealLNUk8JbTeh0gI+ydEpnalhdBE4c3aHOYNpJ9Al1mRfE2SspT531YZk9SBdl8bW8YV40nI+8rJO4IIPsOLogMfjrAeydybFO+tVZlsTX/kuxPV/PXkPBuSva9VXjTn4YVmNBNTQSBX8BTrKsPrQcLgu+4oA4Hi2u8txIiZWoPyPoHiejGyuu8txAiRGwtz5Y+NuB0irPDJT09rerT/d3RUlpMEl0gR/+kkQH0Gm+A6X5tlvEucEvCrykl5u3X+zk8ZcS15tl7fvK8252GRp93auEhogpr6SNz3Xc5IcVb79DN0cxFsZC6QtB9x6kGe7vXPhOsP9ob+Ll1YdbVbn5DToIZdAOaih6A0exZxqDKKXqeIHzHbo2e9hlRacUncaDoia6fc2eaeHLSkwWlmJsBmJGc1rzs4ht2vxOY425bDQC8BFcZktiL6qRdoC9wHqQY36V6O4TEEWHMDmNDbXF0+3VSNij0EX8IPjAD6Ifp9G+Hx4oC6QZg40irNrkoQi9wqb06lVq5jKqV6kZi8qv8jKWkl80ZVTxHXeimDM6Xrnk1apRo4ITEb5dSSGUbvdNesSEJ4TKsQmOQusb8fwEN/equUpurkBzFV+uDvNqUrBYz/7R0Yx924mC92CHPG9YC8f1h3Lm/asqSx9kXTWubzRz6tt3H613n99fwT9uvnz+dPXp3rr7z7v7q5t06eLJ9g7pSl8aXH5qkb+/vX3/729vr6xfP8N/We+vPrz9+vHeuv1g/fr203tL0SSJsKi7r1++fL69v7PkorS5BRGB+vAfn60Pt1f/r6YjdS2l/8FQfIbl09ubq1pJ/+uvhyD5119v3yuGJP+afcIu9fbqzx2FvpVk7PLeffz87v9aN28/vf3t6tZ6+/X+c6ayP7/9eP2+JkMmN7qakFqhteUPLAFl2W/v3378/Jv15fbqDn4mB/n+6s/X766sL1e3119+v7p9+7EGNJ8ZVxO+kQr67cv151rZWc5E0uJ+f5uq4+bzp1qhKG1Ep1uMWXQLbZGrZV6xH9/fvG0Vi5KnkBd7/en+6vb265f7TktrzQunCnp3c3d9Z32CxmH9+fr2/isyDNI3rd+v3r6H7ezD9ceuXiGL1rmHlmY9uVFysL3FI3aLvn17DdV7/at1A/vl6y+3n+8/v/v8segUa1JxurNmk/58W2fgpBGg8VB+vYd/fHkLC/v04fq3XDl1vXjJv3Y4Kzv3YfH4C6m4Lx+//nb9CUPc8VgUscz7t79+vLrDZJo5R72Ec9/mQ7ZhMcM5ohKloAEn1wN8Ycpjkx5q+iidD+2D+EfTiU2CwPsc5hWEPlynezjlt4uDsyiiJaeVEqRfDzy1QE/47h92Wmh9oNgcHgjkpxtJI9KzZ+jLRp+cR9vdD4svH1s44aHZ+BPwcumrKg/pu4b0XfikX8YhF9FeYCeWvXEbY1fU3JNkYHIxcA4oSHKwBTXp2V4kS4PL/rpzoO+T1ET/U7nRW/Yg6Em0ObPwOKhkd9g76EsL6ibJZq/zFYOJYWsn9inl7+19YDmoL6ciHQVb9Tej4svHaMvHMEvKknFHAN9NrF0ERx0rDFLv8hSVH1jgxQHhyYwvsKIkcXlXPG3WeLJPwLg4e3Jjh6m7w7+mHStO7P02HemqI7/cXIxiIfvlpUf6v/yLvGIv/9mO9u7+IV7YnncC1ZfiwUsS2acEEIKtvU9cp+5+dZx8YloJ0AlKY4HHp4CR+tiWB55A3RS2YGcfvOYOZzcA3/4OUh/JjvwFSs6R2NEDSJoIeh5red+XPvzmZ0wffCaG5PHgbxoo8u/YC29OAC59+M3P+TTgcisbXEB0TgUgFPT9Jfz+58nTgpaIY883iub4aF8XfRkn25+n9tMD5YchBpgw7O+1M0CTu27KkLoG8MvdPrjMvj0JoB5vJoVV/Y2fLRUOh9U364Sdjj+xv6WoL06wcDRVjEtW0zm4/Pf0G74KYouGSC9tr+Xy3/PvTqQbZohw9NO7inf5edoaHkXNsMSCo5P+tZTLHfrt8vgbXwVxA4ajreHVr8td8fvJtMYdIFb7G16/udyhBy7TBy7LBzg3S/4QsVprz1Toknv/xQ4Jjj761iMvL1Fs9vhn9Psi/Sdv/bBG1r2S1fNY/3YC+S7CTESpfgTRTuniZp/RjeuGq+K9uryxw5//6Z8/f73/8vXeen99+7+X//TPX24//9vVu3t04uh/L9K3JoDN9osX7hYs8r2cJs785EsQ1j2DdE/Yf1C0jSpLO3QwzfVbB9MwDbulIjfuSoWeFvvRjZOy6NqEyUuaZ1OWRxz0qo8OttG3UG1fPjh9QyQ5Nc978oc6upPrvgGwo88TA+Jp7eM/cvHffqJmJlDni9j17E2c9guxqypZM90mi+zw1BYd0t6m++KLh/1hURluNnZ+Ibyii0qBjaezhxZIWYsgeQSRB0nyUFvnzfEhKT6IY8j80gP7h+Tx5+bRKdYKRmtFOCquPv8PJU9Xcj4IT1QxerpQ786zH7qCPbEZEeCbaDnjMnp+gW3+wQf7hHubx9BVTVPe9rx11fIQes9M4A8CL/BDWdzls5s8XqYjH80BS2i47AwRtzjHjZyDZ0dbEIL9FuydH2Rbr+Iw2gdxsm1Nc6ZvnM7pUinQOHbPGFXzpjgKm3766c2fXnwPPZod6YUPywspfRmWEmzd/QP86uv9h0s4lflTVkAxLyqPmB6chR9sD7BJxSA5hIt36TH7L9ljX6COf02Bp0dn48CxkmAPrHxaF0SL9EgsLA2WG4Io+XHnwL9/TtMmZ/OvakWEsLhUD3cJCH+BZGqfORHM97bvshhgMTmzJTuM9NTPEOTByWHSMY7p6fVajy5iL90uTvqz6TUi4SycyCmOojtRhjK9q+nuyyb3rStKTseAPRJdiYNJh+4+7VhEtBIbRc+yInvrBu8yfZ+ftVQ4MLOZTsGlyEJNaP/BCx4Wf4nzvS1SAF2ZP3NqjMp9JCu3q3lNudRaGkTXyHnx6iJfYLRuP3++v3h98T/fLm6vPr69v/7zlVX96dvFa2gxi28Xf4Pv3F3ffPl4/e76/j+tu/uv768/Wzef33/9eHUHC/gvWEJO7iqLiAUdk9f/9d+vUDgwP3gCW/gx9U5elQ/eBYfIyZ5DPgRSU3qXZZnWuxUfh6jcDL5dvCofjD0rjWaB9JtEQVXPtYdqtxKtIHZcz0PtbdrzSQRA75NB1PtbJfiOtXW2zpTngH/oe6wehcSKwANqCX0P94bs6Huj47b8+KMpZncfJ9L4s5WbXkPPNO5I9T9axF8cfbIML1h5FNlk1ken1l304a9vbtIvf4KDwD5+nX/7M2wvF49JEr5eLp+fnws3F3q8yzheFh4ASG/MwSePDfxb3prRl+42/dz2ICYMCej9cOvXCvwFjVZ5P5BeZvsptJMERJnYxf9Bf6J2f2z2BblfUk3lICF9VOLfXs1tu8VeTxYW7/Lu49tf05h9r44/3d5fWdC3DiFBOGPPa6xnj6jyS9nKc7e1DLdYf8YpSoYGnNhohHhsPgKe0M+P9n6bL5EP/dx6uyujQ6uMetsY/V0sU7wHPgpxAP5ujBH+f5H7Ui76TRhd5yJuQGKj4yaCKrwWfHO69isvvapHUX1VD1v6qhUX9VUrFumrY8zOV7WwovATdgjKlseQS5hRUIULXilx1IaTXsTPqc4oraJuHlHAen7F1MoAgpwcPoJhHXTEosxu7Jc7LcMMet9H616Er+bzToLXU0/UV1X8V8s4nyis3pPpW354mFNKqQTLxy8G5U7KCtiCMAIOmhVZtufaMYjxS0v+SJsWeBlrozNi5y7LoxOW7fghH0GjyqAjZ3OI7LFKpCYpGWs1dCQ5/ph105GD5nx8BMHH97uAjyzfhvLi9KxXMNZBUhIZemPjNB1BgJNhZGMWF1E7OHTyMYyH0In4mHvqI/ESZIUBp6p63PGqqsfdCx9BrsLHIlybU0/rOrbzCLiI+g5+xI495gjSkYXidHET9LKx+YwbhTC0buTuOTlMHkhcf3TmQEkWtx7D49VjwKm+twle+MgK7ccNL/fWj/n0UP4TnwlI6Oz5DIthxKfhQjlW7D7sbY+PPOhC24nzGNpbPuIAz6YVc/KkYzhG7h54ieI1QeU3ghz4DSH85jxPW5tPPT1vAy62V7uRw1Kgn+9FM5SRBae2Sm4MRGV7Ecs4gQZ3CCuihleD54hqkiKSdExOhJaz0Slc0gZTLwnFVLAcDxbo7uAEJhlfXp5YLPpEqaQpy+0Ty4oIzbdeDtgfCB3DejnokNWB0KOoleRSr8d8VyU3tDkmm5eUH4ZBYYt8GuWh0d32vJisrEZ+KFQg+cpRtbAc3YStup7CyiRZqMed085rBW1IzaxWCvHieLOUPP8FjcJmdDSNgkj7hlYx2Ra9S+hn1IojXnWulzLDv+ooiF7tkbe5WjHE8+dmKfSYEc9Ma6VEto/CZlAoac5kqFkQdGeoFUSxrcyYGdXKmbbLPloSGpXn95loPMlLmTGc5KUAOqVkvcn8guYOknkxqPXPLwU12Pml5K1jfkGZMROVU09FibwRlG6D2APoLm7OkNJdIvlY0F0e+b5Fd3nEPXpvcek8gmqhc3r53hKJu/uhEuf1+5WSc4e7YpNzG02lRPIeqru81CYplkfcaXUXl5sP3RKJ+8PehN2tWxhkRjS9/CnnOAmEuOxYFJPuWvkUa6Gr/KzCFeZiJhxgpSOEGSG3rTj6ld8UUjCaJ6mRNLzrKhNTAcQT4q7y85pv3cWaW+cjMtA9LkoiiipPqzquCMrqvszlRFVY9rEq7dj5ZwMxG7G+XRGJzhpSVmLd3FINUrG17vKJ3dNJpZN705OKP1Y4FyFW8iMkPaPTI6reLrPKpmlM9fKJ/b5JpZO7qZOKr1T2LCGtrIxpfdtoab8jFyJ9STG6V9f4gbacXHOtH+ZtfYzJc2kTq98nLm/5dN0ypiqouMzTKWiW6vzwUNIYvcEyoawCaTh/LK8kfC/+TWHG0Vdqrlz6hef38izbId997EhHX1cJFUU3Sy1UQr3whkoolu9SrtBjsnIkKPtEpcRcHXmJszTQVaKFbqUZfnqr7m6wcDpJUKcKcB7dMDukU6a7f8meQL9YKMAw2qgfUfF4kcWtcfJSs1119B3ha/kudZamKT2IMOap9Za0A3ZyiMjf93djS5W9r07xMLteziuA/E066isKm6HBoggyJRZvY+sx9A4PbiP8QXpx3EId6OOPuLR2rXxo4xWBVSzVvNF+/2OkY2EgkCPD9Q1fgqk8fvw0iS+/TB5jfi4AwJQUWdf4GmqvXP58eZhtn1jubLkYcZ9YxmyjXQz2MbCC4DtfY+4XfALGPMy5Vy5/vlwMulcuVb79P83lV8Z66vl6Lo9q+S4TAel5NxeNjqE98NNcOVl8t/xkVTz029wqwZDEllMWq44xHSredgm2o4UWD2w3vhUGzxBHFnQRZaoJ0d/pm5YEfxcAhiwIDkUQHGiZw0c3AyRKqsnjKnZ/O9vWh0tnip1OSyqjSfZ8jaWhAi+syGUxh8ECWC2gMg8iKuPoei4brujc4trOLVGJsbsFz7b3Pfu5+DSvqALarNKe/c0hzn5L/zmjkAIPeTl/PNtPuTWl/5xRSAGmLEeY+IllsM+79GNWhaKFT5waMVEYreLkBRBfrccwoMdw58tW1HthlD8tl4D4ahdGoVNSAoivzk4r7onG/+r48EjY/NqTbjXwfc8vInX+ePkUxK9iYRRLkPjmH9qdrF3R9PrfF68unCB0wfaDC6egeQKHMhVFRal5aWmyCaTDyXkagsiFEyjbK99Mv82XOuAX8qu0sAQ6cuiTamiyrK50Ka3zKhIEuB9I62h3X4oHPDyXsqzpK9MwTW0uoHYOCTwoUC8rTdJ1AiADGTLwMKyNtazruqHgYzjOk/syRuBBUVVJXa3WuooPZUIaDVyrlU1ppZhrAjDDKUIwrVXRVXMFq4jARgZTkODCkDVN1teKRtCKO1bG5jVgXTFg9axWxhwsPQlRMM1E09caNBKNoHqmZnPBbERr2VhphmzOqqfONCyYqpEkzdBU2IZmWswMDAo0WlNXlFmG0pVpBt9oYTcrSaqyIhl0gmY6IkzZ67W01oyVPlkNU6bYBO12JSm6ohvy5LFmIP0Mnmw4qujrlSFP1v6UNDV4EHTDkNeavJrcHAYT7GCqfqWrsmIahk7Avy8FDx4EU1M1WTLMNQGCrhQ+uM1Pkc21oWBbXks6meXD0XOtwJ6ZRH7X7jEZCmklabICx/FZKIhbgLzWoR0amkRiAw35JEawgpMQ6DZM9/v7s1hhal5dr+FQqKrYim+mOsLXuQG9R11aS+2+v28eiHnIe07UPszRfKUpcCJ5WibdQQExK0U3YGdomB3dEQ8qk0JR4vYtCqwYfa2q7eHtJJSqSVuwu0nVUEzYZtpTvxNRAYSjviJpKxXNlgQhUs07g9liVisdus/rtSAtppbYBo+KoRuSoZuitJNjmCtsb15F/ZgqyYIwqYQwwHbPVEOGVaIIQ6WW+wfX1ZVXcJqldMy7T0SmK7kQrgOlGxrskVft1acTcTpmL8Id+jV9DX0yQXgAwtavGNJKQwtNovCoRjXDXcLTUr9y3Z6VnIZLNbsT9iot7I9hv9wxxTkNl2r+KEwLkzTdXK/XHQsGp6LiktYKaiu6YRiiOJTNFFiYu1amsVZlRZhxv5piC3vWoq0MdaUJ049Vknjh9mKGruuqaYgy6h+zhOF6+mgTUJJFafaVLGS4q12KZKi6Iosy+6qlOcNcOZPhEKkbsijuVz2NGu5auAI7L03WRLGwSrxT7IFFhzNidW2K0hU3MsFhjvj6Gi1PS6IYWU+mOdz1V0kx1/pamDWYeio73I1ETZcNdS2L4sh4M4b+larIsimrogz9HunQfwlpmJKyVlft7YXTUKknJcNlo0lwfmwYwqyQNTIK4tIxzZUsGYoqypT/mHMBd9yUTEnVNV0YK3siW+A319Dr13VNlB65knQRd4qsKLokrTqOFJyISUS4USFrqmzIhrYWpk5aeSMxGemSbkJ3RhXFmWklpsQ8JboyVyt5rYliac3El9hbfIakr2DTEYYP4TqsrOqGskbnqkQhUk1kgDthliQTdmjCrPjVkoPiWthaNleSpqxFsbAZXr+8khXVgEYmyubrgdzvl03o9itrXRdlyky+caFIcA4jzABTyc+Ku7cnIw9ZOdG5nsEEsLgdmKHraw32Yqdl0kj4iu1UrqErduqTFj0ZZbEXyEx01Epi5+uTpb/APz6Idr9VZn3WjHQUuJcCTDi9VzvOIZ+mPuqZQnDHRUOW1rJhspvaY+eIwT0qoq3RedjVSQj0J1PB3Y+U1oqpMVuTJE2kg3ksTNNN2FUZzJYjybImYTZvOBfRNV3ROBvUQG4p/KNguqFJMju/HT+xFPb1OF2WVqrGzl3HzsyBycA0TVUyDIOZb4uZ+gN3imGo6kpasXc6puYWwfQAZRVdFpM67uHyxN9KXoK7yqtKaBuBdyPoz0WEO5lAF7YkY83cVZqY7Ah7t0A3dU1ReTeC3mxK2Ps2BpzOrcwVs9UosnxNuMeCTBU2Z3bnZufkg8JcgtZQyAZF5d2gJ2Zow/cz1rBtryXenexAMjbcUVpZoxUododPaGWxwzzrhGZ1yordAiF+RkbsBTXYbUkqu/tL2CkfcZdt1mt1ra00XkPftJyS2Af90UmGNVczGstZielCGbpmGqs188kcQX45zMpIrx6vVHansIgT2OEf+dOktSYbzO0KP2Udbp3okqFLGnsHizjZH+5e7FqXVrK2Yl41+Ln3MIdAU5YkXWe3BUCerRB/iVZfy5LBfoWzL7Ug9u6LaepQ/cyXATvTKmIvdKx0cwUBswYbD2cVxAzEsjbgpEhndy4fL2sh7sEiVTVMecXuxgpm2kLcIDjaWj2NvYRdKR2xR19DU6Ef0RGNjRGDntSi2Cc4dFWRzNXpcM8xGtnQFR0SUJlPaLrQh13ZUXFXYWQNzmlM9o12IHcn7mrLCq3eKSdB3M4NijmKrnWocIYnSiYkX8Xt1jVVVXSZ3epWnu2x2ClDuUUcz45jlHbUJrbsS9idqytNYncMqYbbpQd8DV0XQ1pLzBzDusLB/kB2gWBlrExJMtjFb6rjzHKaEp95hDihc8JsfG8aMfpEeA4FzjtVTTaZDSktqKFLHrxOh1MYg906TBNrRHZ07NIwTMlYs7tYWceJ4lIeCI/na6qkquaqIxIeXaj5sJa3KpKBWDVWmm6o7G7d1JHmsUbnrIKYko6WdliPCDlgdODc9jzikIimoUiaqTEbd4HvuZvUZIFPHmxJgb67ojGcszZhWlkWQdI7r6ap6Gud2RmaI1rkE8xQrIJOthuqYjDrW2uKnTO6rlC8QLSdywXphrBnlVVJ11ayye4cW91SZ7gAumLKqmqw2xOoIY1sf3fYE+7oaehEmi6v+Sg1h0F4fNxUTEOHgwCn+if0VdarlSGtVuzmWy2YWSoQlzCYCPQAUQg0dmFRanhJd25laaVLmqKyuwFRh0l+eeZSVgw4qCoqu9tmHVDnjKqXMvRUdOhhsztwUUM84+iUhFrXymAXJqIGlPRCu2mahroydT4GAFHOqn1zDRuXbHIarUhvcss69KUM2Fcxm67UYM65bWrommxoBrv4H02kCSAMIZFtKzMMGtmBdNZohe5Xr1SN5RHoGmTyu62yoqsrdNqLLU40V81nKURzagkFjzd01h1qDhOQwlwZ0FFV1ivGTlUBMxv9yU42wc4Uzf24ACU+iS8rkopOvTL2pXOYaBwlu564WusoICzj/imHiYYmsuwThqmrqsIuyHMNZt7hk+3xw5auwrkJn3rPek+yhAxwXqLC0Z4Vzm3kQtlL1ICK9T7ixmSsVQmt9TBr81Ww+RL1DB9aUVUdHQVi5p4cD00XaNHZadJ1HzjkSwbTAP3deGdMAeHQv14hF5AvYmKbUNCVOFNiOLx2AyaPT2lCt0XTdHYbV92AUfAmtN9KZsmajC6O6ewudfeCJpvFyiip2prdWfluuHNmXmhrQNN1dmcceyGTTsFkZa3IuqZwtgkKUzFd101FMrmYRz5CV7plonFaVw0ZTnZ4WEcFMbFfcSnrKx1dmWV3Y6gbsUd6QVkz0Q13hp5QN15Sxx0qWNbWK43d7kc33ryLI5pf6mtDWUvs7u72Iiadc8Cppi7D8ZrC7CjNlxkvH+GfzzYEnX4uYGbJNMlD4aCDOxrszubbwgSYSC5Kr01+lV5Ctwn1royHdODmg0UNLqmvBhW7gp4ED6TEJ5lVXVmZKJ42dZT57K0jKXN5irw3X3PPr2QWvpYlVUdp4XlSLA48Y1Mk80kM3dQlY34lptcDl+9Q11gEDvMv4csoVWd+d/DBcSwyp28tSWtJlinc0B6Eic46m/6MSzjKypAkiULD7YCZHrlN9bgFYQQcVLJle64dk8bDRxEVFLQ9yAJuBnXeYUt5pa/WmqlSOMDWi3DOCQtZkdcrBZ2zYYEv+SMdRsALYW4gTVqtVhKFLDS9ukOXAoiWT0xoe2vDmL/c0wUtPTbpqypZSkgD9ojQv52/sJNmSfbcTWRHP8qDklnyZMIoNOu1ttYNkyk0y9+RRtc30FxRo7H3MIQvO7dngSgKovQKAmHnJyH3daVSOBw3hJY8xoq8VtKDmxSinw0B3AE7OUSEGHUdBbw2KSRT64JI3FIu0VnCNJUgM1zEzUQ21ijRicHI7mg2kZWCwhobFO4Q9CIlbx6Xa1PSDNWgkOS6F92stiHLMspwr9PuDuFLSeAE3nLjgbIVw3+T3hNCYd5ljcL+Zj/KWRBlfa2sZZP6sFIidAEApoTWlEt1Hr8izaFhKtA8ZdpDdRdmGoA1SdMlVaHdj5dwn/3NIS61m34i3dk0ZdnUNMqdZwPoTJSGAise9pysKv+PZ/vp2PTTT4TBqdY6Wg+j3YU2gM5EKWtpR0pjNawbZexuwbPtfS81WnxBelpA0lDc+TWrHrXESwGsiRKtr2jcvK0Poo9umEXxXxYB4F5K9aIfrTgEDro1TGq4aF2ORvCKcdi0MBuwf1aoHMOsYbYPSQALW6af4fcR8IAdg/JzGYAvXX3Lf13YZKOatl6ruknh6GPdsr3Dg3uckRwS5C0cXC+xUMiHxx9xWRta1eFBiyM798FSzRvt9z8Ig67Lmg7tn8JdvtmMjkM4BWJwJq7D/1IIBTCbV7SLwT4GVhB8p1FjsqIqJkqKIZgRrm9IGSmSqcpwGKZw8JmFERITkyGtlSLpFGKwMTHCGcQMydB1GuGIaZqgJpESQgFxDOhiCdBbtA2QnNalKZmKoq+pe2J0DJCcGByxTFMzVApnoBgMxISrOTqch9CIV8FuICacDqwk6DjRiDfFcCgm2/xCC3CqQiFRKP2RmMwIdUPSVRqJQpkNxES8VukFa0kWoLvoHYjJlgZRRH1VpXC2i/5ATGaBkirJpiRmN0jOSzaQ125KFM5esRuJiTayVeS4U19AG6XV/xPprEoxFXnNxaVFIYI2dp7HoeNr0ivEpizJBoX7eVgEXGoMLmVNXmmKKVEI1TNOIb397qJOK7QHfiJrFGvDQGGnOAw3oY3acA4kHvqNrF1ocGaODl1wqJIRKokNa4TwtuVKQ9fBTArnvGhWCFEjUWQVslnr+um5zNi7lhXdMNYy9bMdPSwy2+kYC4sHthvfCoNnCBckibt/sHw7DNHf6ZuWBH8nzcKrQWfGoL4VxoanTE7UUE1NNxUeszwKRBVioiiwqAQdVArxfHkQRbsjPgpTK82oXJTzVzIM0+TRWstdvq5vie/s6ChrMe0jRwT4yUxON+AcT5J1Hr3IIP5Zfb6pwcELJfRmzyIGfz2AvYPykXR+TbicqksogzfGYey3v119ur9b+FuS02e6pqwljBP/KEI8YZhU6HevNLODWBIdukQVm66L2HPS2LdgaYfQ84e63rpBNqtcOBFZa4XzSThkdmWjG0FTCrfyl2D5lhc8LP4SI0EEg5qhyQpKQIOPJJ1IZGogPJamS+ge3BzJhCeMJF2Djhl0zf774tXF3fXNl4/X767v/9O6u//6/vqz9eX285er2/vrq7uL1xcQXHYKI3CsJNiDQvNBlIr6n2/fYCu2n8D2DvYf3/9sR246oKGvX6M/0APoPxfuHpqR530Msjjqxdevi3+g6ymvl19jCHv5FzuMQJwE0Pxcz94gzxTlfEsLiJd25Dy66fkg59Lx3MsnYyEtFB19tuDn5SbtLNLfir8XcMxcvst0EC+v4DdhDJaF6FfFP8LvD9eZlFSX3RCXk0C2yv4B7KhVIurw2ijsKPkctjWU+gg+9BE2qiztZF01XF8zW69vAycWScsQTwujE4QuNJnt916gPSNDq6QcL+QjEucjqgLE37I/UMt8D3b2wUv+0X7+0X7+0X5w28/f4JAFB6h/u3p3b919/nr7Lh2l3vzpxfd+yoe8n79dyAvp28VP0BMMtnCqBL/4ev/h0vx28adfvu3f5CPrT/CVffwaTZ48+MRjkoTQOJ+fn3NqCyfwl3G8vEsO0OtYAHTrChYK3w5BlPy4g3UAfi7H6W8XsOiffnqzC7wtiH7a2z76MRun899av6KBtfwN/QoVffwNCrXyOV+8KD0fiOAQuT/31MpdWesZ6uWTYT0H0fcY+m75OdX2QL7MUKY/L/vlLgsSy4xFyamCGsX0TxMWF+n0gthxPQ9JqfgszBhME7+chDyJADgJ5obgPrT1oAF8gPbJ7MN4nJilWblQq5Y4QR0R3Ye4MxskJ8hjsvswt5II84E7IHYKUpCmfeANtC513G7LFTruZtsleRxvuUPHHW+X5N5W1hv5gVdTmwJggnUUq2bcjaMteJItn8CIcRCWy3fcgXZJ7vUTsqxFXDyDuqgMUc0Ba7iU+SpRn8d5XM7r8zvRol65sIXW9+jT61hbbElddqPrWYPkgrFH9hS3OFslvrz7+PbXdKmYHd6mpGHvcZutRJQRstjh6hXZCfD2/sp6F/ghLAvOCtk0sgJZW1Z/u8+fgmMdnJ0GjFp/RWWdEvvggSf04KO93+bRaJhCa0mbBou1kbWkYbhMzMH1yJw2e+KIbrBttp9kbWptcZ3APHf/HUTom4XHtI9tCOoEA59b5CtFLohZomlK6oQzsnHGDt2I4B6wtb01luBqgkbBMDX0hqBxV69vhbfH9avF9qx5f52PVZ5oPfM+nVDXnmg9c+dCbMH+o72JGw+2Hr36cKsqN78pWuvBdqnBIWpJ7vAToccWJYfQKpf82RgSZhzVTG/LimqWJfdlRm3ZiXw5yjeL3XyGdDuAt9k2fOte88gDpI3bR/dWEJsGTlNrRQS4fvyjplK+atmOH54h5RI3DlXAaBbBmCmIMYluDpHtnyPVEjge2cQ5U7IZcAyyedLhc6Oaw8YgivYSzpFpgRuHKpSw3wVnyfYIHYewb8M3YydyQwjxLHm3GODQDz3vLEnnuDGogvPsrgB2d3XMCXV2XEvkGHR3ceScZYdVAscg+xA60VmORSVwLLLuWVZsgRuTqhUG59lsa+AxSD/uzrTllsCxyL6cKdcXXKqucpZdVA4bh6h9nhODAjcOVcd2HsFZki2RY9D9Dn7Ejr0/R74V6BiEiyyX58a2wI1J9WVjn+Vkr4qdgDI67ODuz3PpsYsDjgpAluj5HJkfoeMQPlfvyiPwrrwz9a48fO/Kh0A3wcs5sq1AxyEc2o+bM91EqGLHoRyfpV+Zw8Yh+nSWG345bAyiobM/y7l9gRuHanSW/kUOG4+oFbsPe9s7V8JV+BjEYwficx5De3uOvOvocWiDMx57a+BxSJ/ntkmMvW2S57s+R64lcjy6Z3pW4Ygcg+7ZTv5Ipn6Hs537HUgmf2e730my3fm0tc+y1Ra4Mag+b1ndaGFLtcA9TtXPrwKfEcsqZPxTwGfDswv55GPAnV93fNn1VeNIPYjGT7bXojWMnW2P0RXBjmPLjZtltQAQ7G77YFZdro5lDd4SUmoHrWheGerl6na8aD3aYhyLGiI8BHyUdc+7VqycY0VXoGMyPzO2RBZ9jsZMaMfnacL91ts3wNT7dHdP2KeLaxWQUk+fjm8VZ0ZzEkP3zCh24J1k691f1s0/D6dD1QHKy0xBC9Wd1MkW/UkT7ngLyd9AxyfOhl4OdjK59CDm2bAr0E6mF4LIDR8hIu98SNYxsxzuak1CpO6xoZ98CGjCxWrBZ0Ov97TWUAs+G3b9B7/HW/DZkKxjJqB6jOh/boSPyMk6rrRxt6MPDPddx3TiIvfyGbVmR1bHTqY02GVM1xi6DCfY/K+hKIhw2YWXUDlpMRgmVTFmNOs8C9vKSXY3yRYL2tMKNOkcm1NgeSRlfFIRu0AErtH/1fBO7u+L4KbnRLLnruW0pog1rzzGqBWzt0o1VPfcm5CxLeHMqB4RU+tR3H0CougQJlPXKvr6lXqEzUZspM7qcPzYja09pGc9uVFyEMzjbGkmbZ6Q2bIbOFZEnrpVtkSdgSL6YDPsqdyzU1SxkTBJUxPsAglOwIsvVKfVR3sYPrUerB4Rns5Sa2eUeaGUXkdYaLwXN8tVrW6hIjXMhrLy7qsXNz3TDA+U7DEUzlWBkEqrC7HcElIzC8Vy3JECCksKpzvpU+wGFWm7e0q2A0sS77hMDqw0oSrI8YGxfDxvxGdBrYJ1wl5q6zWRbL9OsRvsxFoMo8ABcWzZTiLaGNtVkW24TPu8slmIWPtF71cFSdB2z4HabLsWnWQbLrXR7LAFnv2DzmCWlSVUL5FBKjqJI8BxO8metezIfzJ868FxFneC82pgZdn15YoUqd3kGsmbzREgaUsZP2vtBL4fNP3ACepsZ+XYou0vO47dnZtlsBRCsxm/8shZN8qWelvHzs6BXS/MEXoW2B/EiDNQr6wC1hh8SBcIchWqTuAIbIxC9p6AFI7AJlAIXWYpb+aSKKGN04jEuJjUpBB1Xj5qwkc5sg5iHDOpEzgCW2K7d12OW08nIILblhPP3ZojsCmmJ9Tye51IE96oKaKIbJ7HKJ/TLCpVaKPmOO5DAd9zNzNdKOALE1o+pZO22yOowcrOHku7WVuMcbhJoYJt1NcTsibqwMZqQyCPqFYTEx0i+ORGkEGsBn/TNYB1tAVxnLl6O5jmy8EnI9vfHfZiHNWqUagAG+PwBKGKMk2rcagAG7ckQZzRhh1N8EXz5zKRroCm1EQ3xkaUU301En1n95rYxQkWUoffGwukm4GwLkYL3hgfYa541Gj0XeVoohclUmMNfE8cxg7swppRHdsYE1FCDtYo9AQUbGIXKO5YDX5/VLEOBgkQY9m0ySDHNY2BuCN0G98YI3HindWI9EQzo7L0lU8KRVhjyTijJZYjqClelXDYwUTsmfciHvwS1yQvRDj8fVfCu7wQ4cDnoKaM3cJhz0FNHPmEg3/ENW2cEI5ACYvCmvQ2cp9aZ9Ubz6CGRufQjDAdSUZ7ifAUi/293QnFoyTCTOeq/POdt95JHbUzJMeLqfPPkaCbraIs/h55FbqsoBvb/kqv6Iqz7tLNZeICTP60MFbeTWbS6kX+rDCZn7qp9CV46qKCItqjozIit5kaxomkxKYzlYhACx3dXCaueByfFmXVo5fOlOWP2tNCLYEM0epfC6F1jKYyKIjgzlWUkXtzdYCTRy1xyUya7VaHBXGpeD2h6vo6eHGZTJkJ1/tPcbkcAWJ08ELT6ZzlT5m5NL5ofqx3l5vAjrbVIEON3x/hz892VA9T3lXG8KRoSq+cFnOCG5aZCpYF0+xzURl1UGO2lT3tBPskCk7RJ0+g0gSHP8JOmeDWZPH1OLp1kHsZLVzTapT/1cEJLLqvCjJbR/NfFN3aeXb8aMWPh2QbPBNfrG5d0m4Xnbs/49Fvul8/bbPL16c6cJV3YHsZ9/zacxMOI0nF5EU/DrVz0qY0UDvFTU7s2uGSQgRrYE+DK/WP6++C4TE9T5Yy0iVchlGAanB4PMjiPD04jsV5Tp0KXiKqZfKXEvKygWpwIEDXNU2ff+iMQQJ1UJPG8cYh8EwFWwCxO3YCtpbtuXbMO4BrB8kxcMt+Xtlrp7mn1cGkDWcU+0nO9PZC7z3IW0Oe/JE6VeCFs5vUAbsOZVTb6Ar2qSHXkAwhTi8n+ap6esRVJEtqg1aKzHM3kR396B+7Om5zN50OVBBfJVWhlxexjkCWI2Atf8d5cBwAXIAZBZ1ddbFAFAVRei+b89AxxKEb2yilE0QwH2LRGZa8E/gO2MkhEgl7FVEvfDFa6mgzFaeNTmqgwrZOkqYpUruc2CgFa5EDzbE9YDeOvURBEjiBN7gA3JoBdvZQ8LETqqIgsoQwlg1IAz6XaMj7YI8v8rkAAFNSZF2bUlnHp0VgfkSz7AY4VoPC0hnhMl6tz/7m0MwS0Vmj6YMisE+BLFuwxqpQMPz94Mfr7I9n+2lSl5k+KALnFMiyBWuszgTD3w9+Qr5mdwuebe/7lGornhWBeYFl2QVurP6EJDLIYmwBor2a8OiGQ85NmoFmeB28SFLzMrovmkJHEq04BA6KX3ZK5xDiyHLbL0sGy16Qgwvk4vOaQopgE6ZlC/YhCSDeIYtKcUI0EfCAHQ+OA8WjZRqkdMMif3Fhn0zFOctlg8pyFO+sphp6hwd3ULWF9R4S5CUfXC+xUFDWxx9tD6mzBTdd4/6ZDFpk3rkPlmreaL//wXe/ud4/pkpZ9jMvG4G2HMQ/dhSi4ametQKGaEzSQ7SLwT4GVhB8P2tFDPKYpImqLa1vzk4BXfBJW8IZ0h9gQdwOzlANQzRwW4EmnR//LviEreAc6Q+wIG0F56iGIRrYY0E2ipxw3kjFL5pwRHTYoTgvBQzRmOkXnZciBnmQ+UXnpYAu+LP8ovOiP8Binl90XmoYokHmF50X/y74s/yi86I/wGKeX3ReahiigX/utk+w0M7iMGzMnZRqWShE+cZ2vk/awqy/IZgVlbh6vh7Zb0Fnns+LZC/eOeaQBoZ0Ub8b2tNNovqWaBqrYhv4aabiQht1Tflp7emNqf6aYF1QHdzQbx03GYcoJzbU+ZmxPWLGIFpVkVjNAqNux/rNhp5OfFCQpGo7zxNit//MQqhudBVFbze+FQbPkABIEnf/YPl2GKK/U5mWBH8XT+WZPjr8OUxWk1zdiWXKf5+qklnoSvn71JXCQldoQ95HifGkv1cT62JI4ep7HUXXYefBislfEM2VKM9M9YGdPKAW7whmT8MEcTyG/B0x/YZBmlT8hhj89QD2Tkf0hz6NlW8IZvQlrp6vRxcqhq4q1j9UdQM7KYZBa6qlL7uF5ymn2cmvCOiBwC4+SrX0Ef7M5FcEdECIgL31wcLfshBfKbxD9Nvfrj7d3zESXSm8QzRKds7G4oqSc6HZeushSvP8FtLfg5198BIo3rM3wKt9k4b7eJevrLgelA5/3kRbxZDkzWtpgf77VpLhk6EdJc0HfeewsCN/kbopCx/6Kdk/0b82qiztZF01XF8z4ftJEHjOI4TbLOTBcTJB8CHYhzV/dgJ/EbsQebyAvy7ixHbgn7Vu73XR7S2sS0OSTEnWlFXZQ78BL+k17O0XO3n8payoN8va9/mzyGfyXm9B7ERuiJT4y5tl+7usj6spG373Bp2+/gtwEvjvi7/9f8cfELY==END_SIMPLICITY_STUDIO_METADATA