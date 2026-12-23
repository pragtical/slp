<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Compiles and caches a PHP script without executing it
 * @param string $filename The path to the PHP script to be compiled.
 * @return bool Returns `true` if `filename` was compiled successfully Returns false on failure..
 * @link https://www.php.net/manual/en/function.opcache-compile-file.php
 */
function opcache_compile_file(string $filename): bool {}

/**
 * Get configuration information about the cache
 * @return array|false Returns an array of information, including ini, blacklist and version
 * @link https://www.php.net/manual/en/function.opcache-get-configuration.php
 */
function opcache_get_configuration(): array|false {}

/**
 * Get status information about the cache
 * @param bool $include_scripts Include script specific state information
 * @return array|false Returns an array of information, optionally containing script specific
 *     state information, Returns false on failure..
 * @link https://www.php.net/manual/en/function.opcache-get-status.php
 */
function opcache_get_status(bool $include_scripts = true): array|false {}

/**
 * Invalidates a cached script
 * @param string $filename The path to the script being invalidated.
 * @param bool $force If set to `true`, the script will be invalidated regardless of whether
 *     invalidation is necessary.
 * @return bool Returns `true` if the opcode cache for `filename` was invalidated or if there was
 *     nothing to invalidate, or `false` if the opcode cache is disabled.
 * @link https://www.php.net/manual/en/function.opcache-invalidate.php
 */
function opcache_invalidate(string $filename, bool $force = false): bool {}

/**
 * Tells whether a script is cached in OPCache
 * @param string $filename The path to the PHP script to be checked.
 * @return bool Returns `true` if `filename` is cached in OPCache in-memory cache, `false`
 *     otherwise.
 * @link https://www.php.net/manual/en/function.opcache-is-script-cached.php
 */
function opcache_is_script_cached(string $filename): bool {}

/**
 * Tells whether a script is cached in OPCache file cache
 * @param string $filename The path to the PHP script to be checked.
 * @return bool Returns `true` if `filename` is cached in OPCache, `false` otherwise.
 * @link https://www.php.net/manual/en/function.opcache-is-script-cached-in-file-cache.php
 */
function opcache_is_script_cached_in_file_cache(string $filename): bool {}

/**
 * Blacklists a function from being JIT compiled
 * @param Closure $closure The function to blacklist, represented as a first class callable. It is
 *     also possible to pass an anonymous function, in which case the anonymous function itself is
 *     blacklisted.
 * @link https://www.php.net/manual/en/function.opcache-jit-blacklist.php
 */
function opcache_jit_blacklist(Closure $closure): void {}

/**
 * Resets the contents of the opcode cache
 * @return bool Returns `true` if the opcode cache was reset, or `false` if the opcode cache is
 *     disabled or the restart is pending or in progress (see `opcache_get_status`).
 * @link https://www.php.net/manual/en/function.opcache-reset.php
 */
function opcache_reset(): bool {}
