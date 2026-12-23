<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Return the Apple creator and type.
 * @var int
 */
const FILEINFO_APPLE = UNKNOWN;

/**
 * Return all matches, not just the first.
 * @var int
 */
const FILEINFO_CONTINUE = UNKNOWN;

/**
 * Look at the contents of blocks or character special devices.
 * @var int
 */
const FILEINFO_DEVICES = UNKNOWN;

/**
 * Returns the file extension appropriate for the MIME type detected in the file.
 * @var int
 */
const FILEINFO_EXTENSION = UNKNOWN;

/**
 * Return the mime type and mime encoding as defined by RFC 2045.
 * @var int
 */
const FILEINFO_MIME = UNKNOWN;

/**
 * Return the mime encoding of the file.
 * @var int
 */
const FILEINFO_MIME_ENCODING = UNKNOWN;

/**
 * Return the mime type.
 * @var int
 */
const FILEINFO_MIME_TYPE = UNKNOWN;

/**
 * No special handling.
 * @var int
 */
const FILEINFO_NONE = UNKNOWN;

/**
 * If possible preserve the original access time.
 * @var int
 */
const FILEINFO_PRESERVE_ATIME = UNKNOWN;

/**
 * Don't translate unprintable characters to a `\ooo` octal representation.
 * @var int
 */
const FILEINFO_RAW = UNKNOWN;

/**
 * Follow symlinks.
 * @var int
 */
const FILEINFO_SYMLINK = UNKNOWN;

/**
 * Classify a file or memory buffer by content. Use `FILEINFO_MIME_TYPE` to request
 * only its media type.
 * @link https://www.php.net/manual/en/class.finfo.php
 */
class finfo
{
    /**
     * `finfo_open`
     * @link https://www.php.net/manual/en/finfo.construct.php
     */
    public function __construct(int $flags = FILEINFO_NONE, ?string $magic_database = NULL) {}

    /**
     * finfo_buffer()
     * @link https://www.php.net/manual/en/finfo.buffer.php
     */
    public function buffer(string $string, int $flags = FILEINFO_NONE, $context = NULL): string|false {}

    /**
     * finfo_file()
     * @link https://www.php.net/manual/en/finfo.file.php
     */
    public function file(string $filename, int $flags = FILEINFO_NONE, $context = NULL): string|false {}

    /**
     * finfo_set_flags()
     * @link https://www.php.net/manual/en/finfo.set-flags.php
     */
    public function set_flags(int $flags): true {}
}

/**
 * Return information about a string buffer
 * @param string $string Content of a file to be checked.
 * @param int $flags One or disjunction of more Fileinfo constants.
 * @return string|false Returns a textual description of the `string` argument, or `false` if an
 *     error occurred.
 * @link https://www.php.net/manual/en/function.finfo-buffer.php
 */
function finfo_buffer(finfo $finfo, string $string, int $flags = FILEINFO_NONE, $context = NULL): string|false {}

/**
 * **Deprecated since 8.5.** as finfo objects are freed automatically
 * Close finfo instance
 * @link https://www.php.net/manual/en/function.finfo-close.php
 */
function finfo_close(finfo $finfo): true {}

/**
 * Return information about a file
 * @param string $filename Name of a file to be checked.
 * @param int $flags One or disjunction of more Fileinfo constants.
 * @param mixed $context For a description of `contexts`, refer to .
 * @return string|false Returns a textual description of the contents of the `filename` argument,
 *     or `false` if an error occurred.
 * @link https://www.php.net/manual/en/function.finfo-file.php
 */
function finfo_file(finfo $finfo, string $filename, int $flags = FILEINFO_NONE, $context = NULL): string|false {}

/**
 * Create a new finfo instance
 * @param int $flags One or disjunction of more Fileinfo constants.
 * @param ?string $magic_database Name of a magic database file, usually something like
 *     /path/to/magic.mime. If not specified, the `MAGIC` environment variable is used. If the
 *     environment variable isn't set, then PHP's bundled magic database will be used.
 * @return finfo|false (Procedural style only) Returns an `finfo` instance on success,Returns
 *     false on failure..
 * @link https://www.php.net/manual/en/function.finfo-open.php
 */
function finfo_open(int $flags = FILEINFO_NONE, ?string $magic_database = NULL): finfo|false {}

/**
 * Set libmagic configuration options
 * @param int $flags One or disjunction of more Fileinfo constants.
 * @link https://www.php.net/manual/en/function.finfo-set-flags.php
 */
function finfo_set_flags(finfo $finfo, int $flags): true {}

/**
 * Detect MIME Content-type for a file
 * @param mixed $filename Path to the tested file.
 * @return string|false Returns the content type in MIME format, like `text/plain` or
 *     `application/octet-stream`, Returns false on failure..
 * @link https://www.php.net/manual/en/function.mime-content-type.php
 */
function mime_content_type($filename): string|false {}
