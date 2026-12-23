<?php
// PHP predefined variables. Declaration placeholders only.

/**
 * Variables in the global scope, indexed by name without the dollar sign.
 * Use `$GLOBALS['config']` to read a global inside a function.
 * @var array
 */
$GLOBALS = [];

/**
 * Query string parameters, available for any HTTP method. Validate each
 * value before use. A parameter can be an array.
 * @var array
 */
$_GET = [];

/**
 * Fields parsed from URL-encoded or multipart HTTP POST bodies.
 * To read JSON, use `file_get_contents('php://input')` instead.
 * @var array
 */
$_POST = [];

/**
 * Uploaded files grouped by field name. Check the upload error code and
 * use `move_uploaded_file()` to store an accepted upload.
 * @var array
 */
$_FILES = [];

/**
 * Cookies sent with this request. Setting a cookie affects later requests.
 * @var array
 */
$_COOKIE = [];

/**
 * Data for the current session after `session_start()`.
 * @var array
 */
$_SESSION = [];

/**
 * Environment variables exposed by the current PHP configuration.
 * Use `getenv()` to query an individual value.
 * @var array
 */
$_ENV = [];

/**
 * Request values combined according to `request_order`. Prefer a specific
 * source when the HTTP method matters.
 * @var array
 */
$_REQUEST = [];

/**
 * Command-line arguments, including the script name in `$argv[0]`.
 * @var array
 */
$argv = [];

/**
 * Number of command-line arguments, including the script name.
 * @var int
 */
$argc = 0;
