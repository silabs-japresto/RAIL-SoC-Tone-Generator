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
    "../${COPIED_SDK_PATH}/platform_core/hardware/driver/configuration_over_swo/src/sl_cos.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_assert.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_core_cortexm.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_slist.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_string.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_syscalls.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32MG24/Source/startup_efr32mg24.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32MG24/Source/system_efr32mg24.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/debug/src/sl_debug_swo.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/dma_channel/src/sl_dma_channel.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/dma_channel/src/sl_dma_descriptor_allocator.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/gpio/src/sl_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/leddrv/src/sl_led.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/leddrv/src/sl_simple_led.c"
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
    "../${COPIED_SDK_PATH}/platform_core/platform/service/dma_manager/src/sl_dma_manager.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/dma_manager/src/sl_dma_manager_hal_ldma.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/iostream/src/sl_iostream.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/iostream/src/sl_iostream_dmadrv.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/iostream/src/sl_iostream_eusart.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/iostream/src/sl_iostream_retarget_stdio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/iostream/src/sl_iostream_uart.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_dynamic_reservation.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool_common.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_retarget.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sli_memory_manager_common.c"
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
    "../app_cli.c"
    "../app_init.c"
    "../app_process.c"
    "../autogen/sl_board_default_init.c"
    "../autogen/sl_dma_manager_instances.c"
    "../autogen/sl_event_handler.c"
    "../autogen/sl_iostream_handles.c"
    "../autogen/sl_iostream_init_eusart_instances.c"
    "../autogen/sl_rail_util_callbacks.c"
    "../autogen/sl_rail_util_init.c"
    "../autogen/sl_simple_led_instances.c"
    "../main.c"
    "../tone_generator.c"
)

target_include_directories(slc PUBLIC
   "../config"
   "../autogen"
   "../."
    "../${COPIED_SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32MG24/Include"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/inc"
    "../${COPIED_SDK_PATH}/boards/hardware/board/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src"
    "../${COPIED_SDK_PATH}/cmsis/Core/Include"
    "../${COPIED_SDK_PATH}/cmsis/Core/Include/m-profile"
    "../${COPIED_SDK_PATH}/cmsis/Core/Include/a-profile"
    "../${COPIED_SDK_PATH}/platform_core/hardware/driver/configuration_over_swo/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/debug/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_init/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/dma_channel/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/dma_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/dma_manager/src"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/errno_error_codes/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/gpio/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/src"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/inc/arm"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/iostream/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/leddrv/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src"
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
    "SL_CODE_COMPONENT_CLOCK_MANAGER=clock_manager"
    "SL_COMPONENT_CATALOG_PRESENT=1"
    "SL_CODE_COMPONENT_DEVICE_PERIPHERAL=device_peripheral"
    "SL_CODE_COMPONENT_DMA_CHANNEL=dma_channel"
    "SL_CODE_COMPONENT_DMA_MANAGER=dma_manager"
    "SL_CODE_COMPONENT_GPIO=gpio"
    "SL_CODE_COMPONENT_HAL_COMMON=hal_common"
    "SL_CODE_COMPONENT_HAL_GPIO=hal_gpio"
    "SL_CODE_COMPONENT_HAL_LDMA=hal_ldma"
    "SL_CODE_COMPONENT_INTERRUPT_MANAGER=interrupt_manager"
    "CMSIS_NVIC_VIRTUAL=1"
    "CMSIS_NVIC_VIRTUAL_HEADER_FILE=\"cmsis_nvic_virtual.h\""
    "SL_CODE_COMPONENT_MEMORY_MANAGER=memory_manager"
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
    "SHELL:-Wl,--wrap=_free_r -Wl,--wrap=_malloc_r -Wl,--wrap=_calloc_r -Wl,--wrap=_realloc_r"
    -fno-lto
    -Wl,--gc-sections
)

# BEGIN_SIMPLICITY_STUDIO_METADATA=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=END_SIMPLICITY_STUDIO_METADATA