<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * A fully opaque class which replaces `zlib.deflate` resources as of PHP 8.0.0.
 * @link https://www.php.net/manual/en/class.deflatecontext.php
 */
class DeflateContext {}

/**
 * Select the DEFLATE wrapper for compressed data when calling `gzencode()`.
 * @var int
 */
const FORCE_DEFLATE = UNKNOWN;

/**
 * Select the GZIP wrapper for compressed data when calling `gzencode()`.
 * @var int
 */
const FORCE_GZIP = UNKNOWN;

/**
 * A fully opaque class which replaces `zlib.inflate` resources as of PHP 8.0.0.
 * @link https://www.php.net/manual/en/class.inflatecontext.php
 */
class InflateContext {}

/**
 * Select block behavior when flushing an incremental compression stream with
 * `deflate_add()`.
 * @var int
 */
const ZLIB_BLOCK = UNKNOWN;

/**
 * No progress is possible due to insufficient buffer space or unexpected ending of an
 * input stream.
 * @var int
 */
const ZLIB_BUF_ERROR = UNKNOWN;

/**
 * Input data is corrupted.
 * @var int
 */
const ZLIB_DATA_ERROR = UNKNOWN;

/**
 * Select default strategy compression strategy in the options for `deflate_init()`.
 * @var int
 */
const ZLIB_DEFAULT_STRATEGY = UNKNOWN;

/**
 * ZLIB compression algorithm as per RFC 1950.
 * @var int
 */
const ZLIB_ENCODING_DEFLATE = UNKNOWN;

/**
 * GZIP algorithm as per RFC 1952.
 * @var int
 */
const ZLIB_ENCODING_GZIP = UNKNOWN;

/**
 * DEFLATE algorithm as per RFC 1951.
 * @var int
 */
const ZLIB_ENCODING_RAW = UNKNOWN;

/**
 * File operation error.
 * @var int
 */
const ZLIB_ERRNO = UNKNOWN;

/**
 * Select filtered compression strategy in the options for `deflate_init()`.
 * @var int
 */
const ZLIB_FILTERED = UNKNOWN;

/**
 * Select finish behavior when flushing an incremental compression stream with
 * `deflate_add()`.
 * @var int
 */
const ZLIB_FINISH = UNKNOWN;

/**
 * Select fixed compression strategy in the options for `deflate_init()`.
 * @var int
 */
const ZLIB_FIXED = UNKNOWN;

/**
 * Select full flush behavior when flushing an incremental compression stream with
 * `deflate_add()`.
 * @var int
 */
const ZLIB_FULL_FLUSH = UNKNOWN;

/**
 * Select huffman only compression strategy in the options for `deflate_init()`.
 * @var int
 */
const ZLIB_HUFFMAN_ONLY = UNKNOWN;

/**
 * Insufficient memory.
 * @var int
 */
const ZLIB_MEM_ERROR = UNKNOWN;

/**
 * Preset dictionary is needed.
 * @var int
 */
const ZLIB_NEED_DICT = UNKNOWN;

/**
 * Select no flush behavior when flushing an incremental compression stream with
 * `deflate_add()`.
 * @var int
 */
const ZLIB_NO_FLUSH = UNKNOWN;

/**
 * No errors or additional status information.
 * @var int
 */
const ZLIB_OK = UNKNOWN;

/**
 * Select partial flush behavior when flushing an incremental compression stream with
 * `deflate_add()`.
 * @var int
 */
const ZLIB_PARTIAL_FLUSH = UNKNOWN;

/**
 * Select rle compression strategy in the options for `deflate_init()`.
 * @var int
 */
const ZLIB_RLE = UNKNOWN;

/**
 * Stream ended successfully.
 * @var int
 */
const ZLIB_STREAM_END = UNKNOWN;

/**
 * Stream state is inconsistent or a parameter is invalid.
 * @var int
 */
const ZLIB_STREAM_ERROR = UNKNOWN;

/**
 * Select sync flush behavior when flushing an incremental compression stream with
 * `deflate_add()`.
 * @var int
 */
const ZLIB_SYNC_FLUSH = UNKNOWN;

/**
 * `zlib` version number as an `int`.
 * @var int
 */
const ZLIB_VERNUM = UNKNOWN;

/**
 * `zlib` version number as a `string`.
 * @var string
 */
const ZLIB_VERSION = UNKNOWN;

/**
 * `zlib` library version is incompatible with the version assumed by the caller.
 * @var int
 */
const ZLIB_VERSION_ERROR = UNKNOWN;

/**
 * Incrementally deflate data
 * @param DeflateContext $context A context created with `deflate_init`.
 * @param string $data A chunk of data to compress.
 * @param int $flush_mode One of `ZLIB_BLOCK`, `ZLIB_NO_FLUSH`, `ZLIB_PARTIAL_FLUSH`,
 *     `ZLIB_SYNC_FLUSH` (default), `ZLIB_FULL_FLUSH`, `ZLIB_FINISH`. Normally you will want to set
 *     `ZLIB_NO_FLUSH` to maximize compression, and `ZLIB_FINISH` to terminate with the last chunk of
 *     data. See the zlib manual for a detailed description of these constants.
 * @return string|false Returns a chunk of compressed data, Returns false on failure..
 * @link https://www.php.net/manual/en/function.deflate-add.php
 */
function deflate_add(DeflateContext $context, string $data, int $flush_mode = ZLIB_SYNC_FLUSH): string|false {}

/**
 * Initialize an incremental deflate context
 * @param int $encoding One of the `ZLIB_ENCODING_*` constants.
 * @param object|array $options An associative array which may contain the following elements:
 *     `level` The compression level in range -1..9; defaults to -1. `memory` The compression memory
 *     level in range 1..9; defaults to 8. `window` The zlib window size (logarithmic) in range
 *     `8`..`15`; defaults to `15`.
 * @return DeflateContext|false Returns a `DeflateContext` instance on success, Returns false on
 *     failure..
 * @link https://www.php.net/manual/en/function.deflate-init.php
 */
function deflate_init(int $encoding, object|array $options = []): DeflateContext|false {}

/**
 * Close an open gz-file pointer
 * @param mixed $stream The gz-file pointer. It must be valid, and must point to a file
 *     successfully opened by `gzopen`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.gzclose.php
 */
function gzclose($stream): bool {}

/**
 * Compress a string
 * @param string $data The data to compress.
 * @param int $level The level of compression. Can be given as 0 for no compression up to 9 for
 *     maximum compression.
 * @param int $encoding One of `ZLIB_ENCODING_*` constants.
 * @return string|false The compressed string or `false` if an error occurred.
 * @link https://www.php.net/manual/en/function.gzcompress.php
 */
function gzcompress(string $data, int $level = -1, int $encoding = ZLIB_ENCODING_DEFLATE): string|false {}

/**
 * Decodes a gzip compressed string
 * @param string $data Data in the gzip format (RFC 1952), such as produced by `gzencode` with its
 *     default `encoding`. Use `gzuncompress` for ZLIB data, and `gzinflate` for raw DEFLATE data.
 * @param int $max_length The maximum length of data to decode.
 * @return string|false The decoded string, or Returns false on failure..
 * @link https://www.php.net/manual/en/function.gzdecode.php
 */
function gzdecode(string $data, int $max_length = 0): string|false {}

/**
 * Deflate a string
 * @param string $data The data to deflate.
 * @param int $level The level of compression. Can be given as 0 for no compression up to 9 for
 *     maximum compression. If not given, the default compression level will be the default
 *     compression level of the zlib library.
 * @param int $encoding One of `ZLIB_ENCODING_*` constants.
 * @return string|false The deflated string or `false` if an error occurred.
 * @link https://www.php.net/manual/en/function.gzdeflate.php
 */
function gzdeflate(string $data, int $level = -1, int $encoding = ZLIB_ENCODING_RAW): string|false {}

/**
 * Create a gzip compressed string
 * @param string $data The data to encode.
 * @param int $level The level of compression. Can be given as 0 for no compression up to 9 for
 *     maximum compression. If not given, the default compression level will be the default
 *     compression level of the zlib library.
 * @param int $encoding The encoding mode. Can be `FORCE_GZIP` (the default) or `FORCE_DEFLATE`.
 * @return string|false The encoded string, or `false` if an error occurred.
 * @link https://www.php.net/manual/en/function.gzencode.php
 */
function gzencode(string $data, int $level = -1, int $encoding = ZLIB_ENCODING_GZIP): string|false {}

/**
 * Test for EOF on a gz-file pointer
 * @param mixed $stream The gz-file pointer. It must be valid, and must point to a file
 *     successfully opened by `gzopen`.
 * @return bool Returns `true` if the gz-file pointer is at EOF or an error occurs; otherwise
 *     returns `false`.
 * @link https://www.php.net/manual/en/function.gzeof.php
 */
function gzeof($stream): bool {}

/**
 * Read entire gz-file into an array
 * @param string $filename The file name.
 * @param bool $use_include_path If set to `true`, files in the include_path are searched for too.
 * @return array|false An array containing the file, one line per cell, empty lines included, and
 *     with newlines still attached, Returns false on failure..
 * @link https://www.php.net/manual/en/function.gzfile.php
 */
function gzfile(string $filename, bool $use_include_path = false): array|false {}

/**
 * Get character from gz-file pointer
 * @param mixed $stream The gz-file pointer. It must be valid, and must point to a file
 *     successfully opened by `gzopen`.
 * @return string|false The uncompressed character or `false` on EOF (unlike `gzeof`).
 * @link https://www.php.net/manual/en/function.gzgetc.php
 */
function gzgetc($stream): string|false {}

/**
 * Get line from file pointer
 * @param mixed $stream The gz-file pointer. It must be valid, and must point to a file
 *     successfully opened by `gzopen`.
 * @param ?int $length The length of data to get.
 * @return string|false The uncompressed string, or `false` on error.
 * @link https://www.php.net/manual/en/function.gzgets.php
 */
function gzgets($stream, ?int $length = NULL): string|false {}

/**
 * Inflate a deflated string
 * @param string $data Raw DEFLATE data (RFC 1951), such as produced by `gzdeflate` with its
 *     default `encoding`. Use `gzuncompress` for ZLIB data, and `gzdecode` for gzip data.
 * @param int $max_length The maximum length of decoded data.
 * @return string|false The original uncompressed data or `false` on error.
 * @link https://www.php.net/manual/en/function.gzinflate.php
 */
function gzinflate(string $data, int $max_length = 0): string|false {}

/**
 * Open gz-file
 * @param string $filename The file name.
 * @param string $mode As in `fopen` (`rb` or `wb`) but can also include a compression level
 *     (`wb9`) or a strategy: `f` for filtered data as in `wb6f`, `h` for `Huffman only compression`
 *     as in `wb1h`. (See the description of `deflateInit2` in zlib.h for more information about the
 *     strategy parameter.)
 * @param bool $use_include_path If set to `true`, files in the include_path are searched for too.
 * @return mixed Returns a file pointer to the file opened, after that, everything you read from
 *     this file descriptor will be transparently decompressed and what you write gets compressed.
 * @link https://www.php.net/manual/en/function.gzopen.php
 */
function gzopen(string $filename, string $mode, bool $use_include_path = false) {}

/**
 * Output all remaining data on a gz-file pointer
 * @param mixed $stream The gz-file pointer. It must be valid, and must point to a file
 *     successfully opened by `gzopen`.
 * @return int The number of uncompressed characters read from `stream` and passed through to the
 *     output, or `-1` if `stream` cannot be read, for instance because it was opened for writing.
 * @link https://www.php.net/manual/en/function.gzpassthru.php
 */
function gzpassthru($stream): int {}

/**
 * `gzwrite`
 * @link https://www.php.net/manual/en/function.gzputs.php
 */
function gzputs($stream, string $data, ?int $length = NULL): int|false {}

/**
 * Binary-safe gz-file read
 * @param mixed $stream The gz-file pointer. It must be valid, and must point to a file
 *     successfully opened by `gzopen`.
 * @param int $length The number of bytes to read.
 * @return string|false The data that have been read, Returns false on failure..
 * @link https://www.php.net/manual/en/function.gzread.php
 */
function gzread($stream, int $length): string|false {}

/**
 * Rewind the position of a gz-file pointer
 * @param mixed $stream The gz-file pointer. It must be valid, and must point to a file
 *     successfully opened by `gzopen`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.gzrewind.php
 */
function gzrewind($stream): bool {}

/**
 * Seek on a gz-file pointer
 * @param mixed $stream The gz-file pointer. It must be valid, and must point to a file
 *     successfully opened by `gzopen`.
 * @param int $offset The seeked offset.
 * @param int $whence `whence` values are: `SEEK_SET` - Set position equal to `offset` bytes.
 *     `SEEK_CUR` - Set position to current location plus `offset`.
 * @return int Upon success, returns 0; otherwise, returns -1. Note that seeking past EOF is not
 *     considered an error.
 * @link https://www.php.net/manual/en/function.gzseek.php
 */
function gzseek($stream, int $offset, int $whence = SEEK_SET): int {}

/**
 * Tell gz-file pointer read/write position
 * @param mixed $stream The gz-file pointer. It must be valid, and must point to a file
 *     successfully opened by `gzopen`.
 * @return int|false The position of the file pointer or `false` if an error occurs.
 * @link https://www.php.net/manual/en/function.gztell.php
 */
function gztell($stream): int|false {}

/**
 * Uncompress a compressed string
 * @param string $data Data in the ZLIB format (RFC 1950), such as produced by `gzcompress` with
 *     its default `encoding`. Use `gzinflate` for raw DEFLATE data, and `gzdecode` for gzip data.
 * @param int $max_length The maximum length of data to decode.
 * @return string|false The original uncompressed data or `false` on error.
 * @link https://www.php.net/manual/en/function.gzuncompress.php
 */
function gzuncompress(string $data, int $max_length = 0): string|false {}

/**
 * Binary-safe gz-file write
 * @param mixed $stream The gz-file pointer. It must be valid, and must point to a file
 *     successfully opened by `gzopen`.
 * @param string $data The string to write.
 * @param ?int $length The number of uncompressed bytes to write. If supplied, writing will stop
 *     after `length` (uncompressed) bytes have been written or the end of `data` is reached,
 *     whichever comes first.
 * @return int|false Returns the number of (uncompressed) bytes written to the given gz-file
 *     stream, Returns false on failure..
 * @link https://www.php.net/manual/en/function.gzwrite.php
 */
function gzwrite($stream, string $data, ?int $length = NULL): int|false {}

/**
 * Incrementally inflate encoded data
 * @param InflateContext $context A context created with `inflate_init`.
 * @param string $data A chunk of compressed data.
 * @param int $flush_mode One of `ZLIB_BLOCK`, `ZLIB_NO_FLUSH`, `ZLIB_PARTIAL_FLUSH`,
 *     `ZLIB_SYNC_FLUSH` (default), `ZLIB_FULL_FLUSH`, `ZLIB_FINISH`. Normally you will want to set
 *     `ZLIB_NO_FLUSH` to maximize compression, and `ZLIB_FINISH` to terminate with the last chunk of
 *     data. See the zlib manual for a detailed description of these constants.
 * @return string|false Returns a chunk of uncompressed data, Returns false on failure..
 * @link https://www.php.net/manual/en/function.inflate-add.php
 */
function inflate_add(InflateContext $context, string $data, int $flush_mode = ZLIB_SYNC_FLUSH): string|false {}

/**
 * Get number of bytes read so far
 * @param InflateContext $context A context created with `inflate_init`.
 * @return int Returns the number of bytes read so far from the current stream.
 * @link https://www.php.net/manual/en/function.inflate-get-read-len.php
 */
function inflate_get_read_len(InflateContext $context): int {}

/**
 * Get decompression status
 * @return int Returns decompression status.
 * @link https://www.php.net/manual/en/function.inflate-get-status.php
 */
function inflate_get_status(InflateContext $context): int {}

/**
 * Initialize an incremental inflate context
 * @param int $encoding One of the `ZLIB_ENCODING_*` constants.
 * @param object|array $options An associative array which may contain the following elements:
 *     `level` The compression level in range -1..9; defaults to -1. `memory` The compression memory
 *     level in range 1..9; defaults to 8. `window` The zlib window size (logarithmic) in range 8..15;
 *     defaults to 15.
 * @return InflateContext|false Returns an inflate context resource (`zlib.inflate`) on success,
 *     Returns false on failure..
 * @link https://www.php.net/manual/en/function.inflate-init.php
 */
function inflate_init(int $encoding, object|array $options = []): InflateContext|false {}

/**
 * ob_start callback function to gzip output buffer
 * @link https://www.php.net/manual/en/function.ob-gzhandler.php
 */
function ob_gzhandler(string $data, int $flags): string|false {}

/**
 * Output a gz-file
 * @param string $filename The file name. This file will be opened from the filesystem and its
 *     contents written to standard output.
 * @param bool $use_include_path When set to `true` the include_path will be used to determine
 *     which file to open.
 * @return int|false Returns the number of (uncompressed) bytes read from the file on success,
 *     Returns false on failure.
 * @link https://www.php.net/manual/en/function.readgzfile.php
 */
function readgzfile(string $filename, bool $use_include_path = false): int|false {}

/**
 * Uncompress any raw/gzip/zlib encoded data
 * @return string|false Returns the uncompressed data, Returns false on failure..
 * @link https://www.php.net/manual/en/function.zlib-decode.php
 */
function zlib_decode(string $data, int $max_length = 0): string|false {}

/**
 * Compress data with the specified encoding
 * @param string $data The data to compress.
 * @param int $encoding The compression algorithm. Either `ZLIB_ENCODING_RAW`,
 *     `ZLIB_ENCODING_DEFLATE` or `ZLIB_ENCODING_GZIP`.
 * @link https://www.php.net/manual/en/function.zlib-encode.php
 */
function zlib_encode(string $data, int $encoding, int $level = -1): string|false {}

/**
 * Returns the coding type used for output compression
 * @return string|false Returns `"gzip"` if the `Accept-Encoding` request header contains `gzip`,
 *     otherwise `"deflate"` if it contains `deflate`. Returns `false` if no coding type has been
 *     chosen yet, for instance because output compression is not enabled or the header contains
 *     neither.
 * @link https://www.php.net/manual/en/function.zlib-get-coding-type.php
 */
function zlib_get_coding_type(): string|false {}
