#include <stdio.h>
#include "FreeRTOS.h"
#include "task.h"

void vApplicationStackOverflowHook(TaskHandle_t pxTask, char *pcTaskName)
{
	(void)pxTask;
    printf("%s | task <%s> stack overflow !!!\r\n", __FUNCTION__, pcTaskName);
	for(;;) {}
}

void vApplicationMallocFailedHook( void )
{
    printf("stuck in %s!!!\r\n", __FUNCTION__);
    for(;;);
}

void vAssertCalled(const char *pcFile, unsigned long ulLine)
{
	printf("ASSERT: %s: %ld \r\n", pcFile, ulLine);
	while (1) {
		__NOP();
	}
}

void vApplicationIdleHook(void)
{

}
