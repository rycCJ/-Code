#include "CMSDK_driver.h"
#include "mpu.h"
#include <stdio.h>

static u32 errors = 0;
volatile static u32 fault_taken = 0;
volatile static u32 access_check = 0;

static void check_fault_taken(void);
static void check_hex(char *name, u32 actual, u32 expected);

int main(void)
{
	static u32 data = 0;

	volatile u32 mpu_type = MPU->TYPE;
	printf("AT6010 - MPU Test\n");
	if (MPU->TYPE != 0) {
		mpu_region_init();
		__DSB();   /* Memory barriers - ensure all memory accesses now taken effect */
		__ISB();

		/* Check that reading a SRAM region with full access is successful */
		*((__IO u32 *)0x20000A00) = 0x44444445;
		fault_taken = 0;
		mpu_enable();
		data = *((__IO u32 *)0x20000A00);
		check_hex("Full Access", data, 0x44444445);

		/* Check that fault handler is not entered */
		if (fault_taken == 1) {
			printf("FAIL:Fault is not expected to occur\n");
			errors++;
		}
		fault_taken = 0;

		/* Check that writing to a ROM region(RO) will probe for HardFault */
		data = *((__IO u32 *)0x1d000000);
		*((__IO u32 *)0x1d000000) = 0x45006700;
		printf("Read-Only region on a write\t");
		check_fault_taken();
		access_check = *((__IO u32 *)0x1d000000);

		/* Check that value had not been updated when handler was entered */
		check_hex("Read-Only value should not be changed", access_check, data);

		/* Print final test result */
		if (errors == 0) {
			printf("** TEST PASSED ** \n");
		} else {
			printf("** TEST FAILED ** with %d errors\n", errors);
		}
		return errors;
	} else {
		printf("** TEST SKIPPED ** Core does not include MPU, skipping test\n");
		return 1;
	}
}

/* Handlers */
void HardFault_Handler(void)
{
	access_check = *((__IO u32 *)0x20020000);
	mpu_disable();
	fault_taken++;
}

/* Check Hard Fault handler has been taken, if not report error */
static void check_fault_taken(void)
{
	if (fault_taken) {
		printf("PASS\n");
	} else {
		printf("FAIL\n");
		errors++;
	}
	fault_taken = 0;
}

/* Compare expected value to actual value, if not match, show error message */
static void check_hex(char *name, u32 actual, u32 expected)
{
	if (actual == expected) {
		printf("%s: 0x%x\t-\tPASS\n", name, actual);
	} else {
		printf("%s: Actual 0x%x\t(Expected 0x%x)\t-\tFAIL\n", name, actual, expected);
		errors++;
	}
}
