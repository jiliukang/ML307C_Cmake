##  Configure parameters for arelease

set(IMAGE_DIR "${CMAKE_CURRENT_BINARY_DIR}/out/image")
set(LINKER_SCRIPT "${IMAGE_DIR}/linker.lds")
set(ABOOT_PATH "${CMAKE_SOURCE_DIR}/SDK/tools/aboot")
set(BS_DIR "${IMAGE_DIR}/DBG")
set(BS_IMG_DIR "${IMAGE_DIR}/DBG/images")
set(RD_IMG "${BS_IMG_DIR}/ReliableData.bin")
set(RF_IMG "${BS_IMG_DIR}/rf.bin")
set(CP_IMG "${BS_IMG_DIR}/cp.bin")
set(APP_IMG "${IMAGE_DIR}/${TARGET_NAME}.bin")
set(DSP_IMG "${BS_IMG_DIR}/dsp.bin")
set(UPD_IMG "${BS_IMG_DIR}/updater.bin")
set(BOOT33_IMG "${ABOOT_PATH}/images/boot33_reduce.bin")
set(IMG_INFO "cp=${CP_IMG},rd=${RD_IMG},rfbin=${RF_IMG},dsp=${DSP_IMG},boot33_bin=${BOOT33_IMG},updater=${UPD_IMG},user_app=${APP_IMG}")
set(PKG_NM "${IMAGE_DIR}/${TARGET_NAME}.zip")
set(BIN_FILE ${APP_IMG})
set(LIST_FILE ${IMAGE_DIR}/${TARGET_NAME}.lst)

set(AREREASE_BIN "${ABOOT_PATH}/arelease")
if (CMAKE_HOST_SYSTEM_NAME MATCHES "Windows")
    string(APPEND AREREASE_BIN ".exe")
endif ()


file(ARCHIVE_EXTRACT
        INPUT "${CMAKE_SOURCE_DIR}/SDK/prebuild/baseline/ML307C-DC-CN-MBRH0S00_4.0.6.2504221759_release_Source.zip"
        DESTINATION "${BS_DIR}"
)
