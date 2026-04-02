add_library(${PROJECT_NAME}_SDK
        SDK/src/cm_sim/cm_sim.c
        SDK/src/cm_lib/cm_ssl_adapt/ssl_adapt.c
        SDK/src/modem/cm_modem.c
        SDK/src/cm_lib/cm_async_dns_adapt/async_dns_adapt.c
        SDK/third-party/cJSONFiles/cJSON/cJSON.c
        SDK/custom/custom_main/src/custom_main.c

)
target_include_directories(${PROJECT_NAME}_SDK SYSTEM PUBLIC
        "SDK/include/cmiot"
        "SDK/include/platform"
        "SDK/include/platform/AudioHAL"
        "SDK/include/platform/lwip"
        "SDK/include/platform/lwip/arch"
        "SDK/include/platform/lwip/ipsec"
        "SDK/include/platform/lwip/ipv4"
        "SDK/include/platform/lwip/ipv6"
        "SDK/include/platform/lwip/lwip"
        "SDK/include/platform/lwip/netif"
        "SDK/third-party/cJSONFiles/cJSON"
        "SDK/custom/custom_main/inc"
        "SDK/src/modem"
)

target_link_libraries(${PROJECT_NAME}_SDK PUBLIC
        -lm
        -lgcc
        "${CMAKE_SOURCE_DIR}/SDK/prebuild/libs/libmqtt_ftp.a"
        "${CMAKE_SOURCE_DIR}/SDK/prebuild/libs/cm_stub.o"
)
