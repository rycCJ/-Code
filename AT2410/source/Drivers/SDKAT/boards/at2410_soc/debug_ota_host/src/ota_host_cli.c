#include "ota_host_cli.h"
#include "FreeRTOS_CLI.h"
#include "ota_host_cli_impl.h"

static const struct cli_subcmd ci_dbg_subcmds[] = {
	{
		.subcmd = "reg_w",
		.help = "ci_dbg reg_w <reg_addr> <reg_val>\r\n",
		.handler = cli_ci_dbg_reg_write
	},
	{
		.subcmd = "reg_r",
		.help = "ci_dbg reg_r <reg_addr>\r\n",
		.handler = cli_ci_dbg_reg_read
	},
	{
		.subcmd = "mem_w",
		.help = "ci_dbg mem_w <mem_addr> <mem_val>\r\n",
		.handler = cli_ci_dbg_mem_write
	},
	{
		.subcmd = "mem_r",
		.help = "ci_dbg mem_r <mem_addr>\r\n",
		.handler = cli_ci_dbg_mem_read
	},
	{
		.subcmd = "flash_r",
		.help = "ci_dbg flash_r <addr>\r\n",
		.handler = cli_ci_dbg_flash_read
	},
	{
		NULL,
	}
};

static const CLI_Command_Definition_t cli_ci_dbg = {
	"ci_dbg",
	&ci_dbg_subcmds[0],
	"ci_dbg <subcmd>\r\n",
	NULL, /* The function to run. */
	-1 /* The user can enter any number of commands. */
};

static const struct cli_subcmd ci_sys_subcmds[] = {
	{
		.subcmd = "reset",
		.help = "ci_sys reset\r\n",
		.handler = cli_ci_sys_reset
	},
	{
		.subcmd = "version",
		.help = "ci_sys version\r\n",
		.handler = cli_ci_sys_version
	},
	{
		.subcmd = "baudrate_get",
		.help = "ci_sys baudrate_get\r\n",
		.handler = cli_ci_sys_baudrate_get
	},
	{
		.subcmd = "baudrate_set",
		.help = "ci_sys baudrate_set <baudrate>\r\n",
		.handler = cli_ci_sys_baudrate_set
	},
	{
		NULL,
	}
};

static const CLI_Command_Definition_t cli_ci_sys = {
	"ci_sys",
	&ci_sys_subcmds[0],
	"ci_sys <subcmd>\r\n",
	NULL, /* The function to run. */
	-1 /* The user can enter any number of commands. */
};

static const struct cli_subcmd ci_dld_subcmds[] = {
	{
		.subcmd = "start",
		.help = "ci_dld start\r\n",
		.handler = cli_ci_dld_start
	},
	{
		NULL,
	}
};

static const CLI_Command_Definition_t cli_ci_dld = {
	"ci_dld",
	&ci_dld_subcmds[0],
	"ci_dld <subcmd>\r\n",
	NULL, /* The function to run. */
	-1 /* The user can enter any number of commands. */
};

void ota_host_cli_register(void)
{
	FreeRTOS_CLIRegisterCommand(&cli_ci_dbg);
	FreeRTOS_CLIRegisterCommand(&cli_ci_sys);
	FreeRTOS_CLIRegisterCommand(&cli_ci_dld);
}
