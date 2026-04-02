## Package the release file into a zip file.

add_custom_command(TARGET ${PROJECT_NAME} PRE_LINK
        COMMAND ${CMAKE_C_COMPILER} -E -P -w - < ${CMAKE_SOURCE_DIR}/SDK/prebuild/ld/app.ld -o ${LINKER_SCRIPT}
        COMMENT "Building ${LINKER_SCRIPT}"
)

add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
        COMMAND ${CMAKE_OBJCOPY} -Obinary -R .note -R .commnet -S $<TARGET_FILE:${PROJECT_NAME}> ${APP_IMG}
        COMMAND ${CMAKE_OBJDUMP} $<TARGET_FILE:${PROJECT_NAME}> -x -s >${LIST_FILE}
        COMMAND ${AREREASE_BIN} -c ${ABOOT_PATH} -g -p ASR1605_EVB -v ASR1605_SINGLE_SIM_SMS_04MB -i ${IMG_INFO} ${PKG_NM}
        COMMENT "Building ${BIN_FILE}
#Building ${LIST_FILE}
#Generating ${PKG_NM}")
