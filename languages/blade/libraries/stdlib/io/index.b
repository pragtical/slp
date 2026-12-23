import io

/**
 * Set I/O position from the beginning.
 *
 * @type int
 */
var SEEK_SET

/**
 * Set I/O position from the current position.
 *
 * @type int
 */
var SEEK_CUR

/**
 * Set I/O position from the end.
 *
 * @type int
 */
var SEEK_END

/**
 * Stdin is a file handle to the standard input file of the system.
 * @type file
 */
var stdin

/**
 * Stdout is a file handle to the standard output file of the system.
 * @type file
 */
var stdout

/**
 * Stderr is a file handle to the standard error file of the system.
 * @type file
 */
var stderr

/**
 * Flushes the content of the given file handle
 */
def flush(file) {}

/**
 * Writes character c to the screen.
 *
 * @param char|number c
 */
def putc(c) {}

/**
 * Reads character(s) from standard input
 *
 * When length is given, gets `length` number of characters
 * else, gets a single character
 *
 * @returns char|string
 */
def getc() {}

/**
 * Reads character(s) from standard input without printing to standard output
 *
 * When length is given, gets `length` number of characters
 * else, gets a single character.
 *
 * @returns char|string
 */
def getch() {}

/**
 * Reads an entire line from standard input. If a _message_ is given, the
 * message will be printed before it begins to wait for a user input. If
 * _secure_ is `true`, the user's input will not be printing and _obscure_text_
 * will be printed instead.
 *
 * @note Newlines will not be added automatically for messages.
 * @param string? message
 * @param bool? secure
 * @param string? obscure_text: Default value is `*`.
 * @returns string
 */
def readline(message, secure, obscure_text) {}
