<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * The library which is used for readline support; currently either `readline` or
 * `libedit`.
 * @var string
 */
const READLINE_LIB = UNKNOWN;

/**
 * Reads a line
 * @param ?string $prompt You may specify a string with which to prompt the user.
 * @return string|false Returns a single string from the user. The line returned has the ending
 *     newline removed. If there is no more data to read, then `false` is returned.
 * @link https://www.php.net/manual/en/function.readline.php
 */
function readline(?string $prompt = NULL): string|false {}

/**
 * Adds a line to the history
 * @param string $prompt The line to be added in the history.
 * @link https://www.php.net/manual/en/function.readline-add-history.php
 */
function readline_add_history(string $prompt): true {}

/**
 * Initializes the readline callback interface and terminal, prints the prompt and returns
 *     immediately
 * @param string $prompt The prompt message.
 * @param callable $callback The `callback` function takes one parameter; the user input returned.
 * @link https://www.php.net/manual/en/function.readline-callback-handler-install.php
 */
function readline_callback_handler_install(string $prompt, callable $callback): true {}

/**
 * Removes a previously installed callback handler and restores terminal settings
 * @return bool Returns `true` if a previously installed callback handler was removed, or `false`
 *     if one could not be found.
 * @link https://www.php.net/manual/en/function.readline-callback-handler-remove.php
 */
function readline_callback_handler_remove(): bool {}

/**
 * Reads a character and informs the readline callback interface when a line is received
 * @link https://www.php.net/manual/en/function.readline-callback-read-char.php
 */
function readline_callback_read_char(): void {}

/**
 * Clears the history
 * @link https://www.php.net/manual/en/function.readline-clear-history.php
 */
function readline_clear_history(): true {}

/**
 * Registers a completion function
 * @param callable $callback You must supply the name of an existing function which accepts a
 *     partial command line and returns an array of possible matches.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.readline-completion-function.php
 */
function readline_completion_function(callable $callback): bool {}

/**
 * Gets/sets various internal readline variables
 * @param ?string $var_name A variable name.
 * @param mixed $value If provided, this will be the new value of the setting.
 * @return mixed If called with no parameters, this function returns an array of values for all
 *     the settings readline uses. The elements will be indexed by the following values: `done`,
 *     `end`, `erase_empty_line`, `library_version`, `line_buffer`, `mark`, `pending_input`, `point`,
 *     `prompt`, `readline_name`, and `terminal_name`.
 * @link https://www.php.net/manual/en/function.readline-info.php
 */
function readline_info(?string $var_name = NULL, $value = NULL): mixed {}

/**
 * Lists the history
 * @return array Returns an array of the entire command line history. The elements are indexed by
 *     integers starting at zero.
 * @link https://www.php.net/manual/en/function.readline-list-history.php
 */
function readline_list_history(): array {}

/**
 * Inform readline that the cursor has moved to a new line
 * @link https://www.php.net/manual/en/function.readline-on-new-line.php
 */
function readline_on_new_line(): void {}

/**
 * Reads the history
 * @param ?string $filename Path to the filename containing the command history.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.readline-read-history.php
 */
function readline_read_history(?string $filename = NULL): bool {}

/**
 * Redraws the display
 * @link https://www.php.net/manual/en/function.readline-redisplay.php
 */
function readline_redisplay(): void {}

/**
 * Writes the history
 * @param ?string $filename Path to the saved file.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.readline-write-history.php
 */
function readline_write_history(?string $filename = NULL): bool {}
