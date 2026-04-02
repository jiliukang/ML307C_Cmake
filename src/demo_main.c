#include "stdio.h"
#include "stdlib.h"

#include "cm_os.h"
#include "cm_gpio.h"
#include "cm_sys.h"
#include "cm_rtc.h"


static osThreadId_t OC_APP_TaskHandle = NULL;
osEventFlagsId_t cmd_task_flag = NULL;


static void my_appimg_enter(char *param) {

    // blinking LED
    cm_gpio_cfg_t cfg = {
        .direction = CM_GPIO_DIRECTION_OUTPUT,
        .pull = CM_GPIO_PULL_DOWN
    };
    cm_gpio_init(CM_GPIO_NUM_17, &cfg);

    while (1) {
        cm_gpio_set_level(CM_GPIO_NUM_17, CM_GPIO_LEVEL_LOW);
        osDelay(200);

        cm_gpio_set_level(CM_GPIO_NUM_17, CM_GPIO_LEVEL_HIGH);
        osDelay(200);
    }
}

int cm_opencpu_entry(char *param) {
    cmd_task_flag = osEventFlagsNew(0);

    if (cmd_task_flag == 0) {
        cm_log_printf(0, "event flag init failed");
        return -1;
    }

    osThreadAttr_t app_task_attr = {0};
    app_task_attr.name = "main_task";
    app_task_attr.stack_size = 4096 * 2;
    app_task_attr.priority = osPriorityNormal;

    OC_APP_TaskHandle = osThreadNew((osThreadFunc_t) my_appimg_enter, 0, &app_task_attr);

    return 0;
}
