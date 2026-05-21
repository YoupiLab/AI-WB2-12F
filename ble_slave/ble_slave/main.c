#include <FreeRTOS.h>
#include <task.h>
#include <timers.h>
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <aos/kernel.h>
#include <aos/yloop.h>
#include <event_device.h>
#include <bl_sys.h>
#include "ble_lib_api.h"
#include <hosal_uart.h>
#include <blog.h>
#include <hosal_timer.h>
#include "gatt.h"
#include "bluetooth.h"
#include "ble_interface.h"
#include "driver_dht11_basic.h"

/* ================= UART CONFIG ================= */
hosal_uart_dev_t uart_dev_log = {
    .config = {
        .uart_id = 0,
        .tx_pin = 16,
        .rx_pin = 7,
        .cts_pin = 255,
        .rts_pin = 255,
        .baud_rate = 115200,
        .data_width = HOSAL_DATA_WIDTH_8BIT,
        .parity = HOSAL_NO_PARITY,
        .stop_bits = HOSAL_STOP_BITS_1,
        .mode = HOSAL_UART_MODE_POLL,
    },
};

/* ================= UART TASK ================= */
void TaskUart(void *param)
{
    uint8_t data[32] = {0};
    int ret;

    hosal_uart_init(&uart_dev_log);

    while (1)
    {
        ret = hosal_uart_receive(&uart_dev_log, data, sizeof(data));
        if (ret > 0)
        {
            // envoi BLE
            UUID1_SendNotify(ret, data);
        }

        vTaskDelay(pdMS_TO_TICKS(50));
    }
}

/* ================= DHT11 TASK ================= */
void TaskDHT11(void *param)
{
    float temperature;
    uint8_t humidity;

    dht11_basic_init();

    while (1)
    {
        if (dht11_basic_read(&temperature, &humidity) == 0)
        {
            char msg[64];

            int len = snprintf(msg, sizeof(msg),
                               "Temp: %.2f C, Hum: %u%%",
                               temperature, humidity);

            // envoi BLE
            UUID1_SendNotify(len, (uint8_t *)msg);

            // log debug
            blog_info("%s\r\n", msg);
        }

        vTaskDelay(pdMS_TO_TICKS(2000));
    }
}

/* ================= BLE INIT TASK ================= */
static void proc_main_entry(void *pvParameters)
{
    apps_ble_start();
    vTaskDelete(NULL);
}

/* ================= MAIN ================= */
void main()
{
    bl_sys_init();
    puts("[OS] Starting BLE + UART + DHT11...\r\n");

    xTaskCreate(TaskUart, "TaskUart", 2048, NULL, 15, NULL);
    xTaskCreate(TaskDHT11, "TaskDHT11", 2048, NULL, 15, NULL);
    xTaskCreate(proc_main_entry, "main_entry", 1024, NULL, 15, NULL);
}
