/***************************************************************************//**
 * @file
 * @brief Line-based serial command interface for the tone generator.
 ******************************************************************************/

#ifndef APP_CLI_H
#define APP_CLI_H

/// Print the banner and the first prompt.
void app_cli_init(void);

/// Read pending serial input and run complete commands. Non-blocking.
void app_cli_process(void);

#endif // APP_CLI_H
