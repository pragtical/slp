<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Optional flag for `hash_init`. Indicates that the HMAC digest-keying algorithm
 * should be applied to the current hashing context.
 * @var int
 */
const HASH_HMAC = UNKNOWN;

/**
 * Opaque state returned by `hash_init()`. Supply chunks with `hash_update()` and
 * finish with `hash_final()`.
 * @link https://www.php.net/manual/en/class.hashcontext.php
 */
class HashContext
{
    /**
     * Returns debugging information about the hashing context
     * @return array Returns an associative array of debugging information. It contains an `algo` key
     *     holding the name of the hashing algorithm in use by the context.
     * @link https://www.php.net/manual/en/hashcontext.debuginfo.php
     */
    public function __debugInfo(): array {}

    /**
     * Serializes the HashContext object
     * @link https://www.php.net/manual/en/hashcontext.serialize.php
     */
    public function __serialize(): array {}

    /**
     * Deserializes the `data` parameter into a HashContext object
     * @param array $data The value being deserialized.
     * @link https://www.php.net/manual/en/hashcontext.unserialize.php
     */
    public function __unserialize(array $data): void {}
}

/**
 * Legacy `mhash()` identifier for ADLER32. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_ADLER32 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for CRC32. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_CRC32 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for CRC32B. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_CRC32B = UNKNOWN;

/**
 * Available as of PHP 7.4.0.
 * @var int
 */
const MHASH_CRC32C = UNKNOWN;

/**
 * Legacy `mhash()` identifier for FNV132. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_FNV132 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for FNV164. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_FNV164 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for FNV1A32. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_FNV1A32 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for FNV1A64. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_FNV1A64 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for GOST. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_GOST = UNKNOWN;

/**
 * Legacy `mhash()` identifier for HAVAL128. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_HAVAL128 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for HAVAL160. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_HAVAL160 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for HAVAL192. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_HAVAL192 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for HAVAL224. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_HAVAL224 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for HAVAL256. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_HAVAL256 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for JOAAT. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_JOAAT = UNKNOWN;

/**
 * Legacy `mhash()` identifier for MD2. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_MD2 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for MD4. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_MD4 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for MD5. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_MD5 = UNKNOWN;

/**
 * Available as of PHP 8.1.0.
 * @var int
 */
const MHASH_MURMUR3A = UNKNOWN;

/**
 * Available as of PHP 8.1.0.
 * @var int
 */
const MHASH_MURMUR3C = UNKNOWN;

/**
 * Available as of PHP 8.1.0.
 * @var int
 */
const MHASH_MURMUR3F = UNKNOWN;

/**
 * Legacy `mhash()` identifier for RIPEMD128. Use `hash_algos()` to discover
 * algorithm names supported by the hash API.
 * @var int
 */
const MHASH_RIPEMD128 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for RIPEMD160. Use `hash_algos()` to discover
 * algorithm names supported by the hash API.
 * @var int
 */
const MHASH_RIPEMD160 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for RIPEMD256. Use `hash_algos()` to discover
 * algorithm names supported by the hash API.
 * @var int
 */
const MHASH_RIPEMD256 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for RIPEMD320. Use `hash_algos()` to discover
 * algorithm names supported by the hash API.
 * @var int
 */
const MHASH_RIPEMD320 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for SHA1. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_SHA1 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for SHA224. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_SHA224 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for SHA256. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_SHA256 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for SHA384. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_SHA384 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for SHA512. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_SHA512 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for SNEFRU256. Use `hash_algos()` to discover
 * algorithm names supported by the hash API.
 * @var int
 */
const MHASH_SNEFRU256 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for TIGER. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_TIGER = UNKNOWN;

/**
 * Legacy `mhash()` identifier for TIGER128. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_TIGER128 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for TIGER160. Use `hash_algos()` to discover algorithm
 * names supported by the hash API.
 * @var int
 */
const MHASH_TIGER160 = UNKNOWN;

/**
 * Legacy `mhash()` identifier for WHIRLPOOL. Use `hash_algos()` to discover
 * algorithm names supported by the hash API.
 * @var int
 */
const MHASH_WHIRLPOOL = UNKNOWN;

/**
 * Available as of PHP 8.1.0.
 * @var int
 */
const MHASH_XXH128 = UNKNOWN;

/**
 * Available as of PHP 8.1.0.
 * @var int
 */
const MHASH_XXH3 = UNKNOWN;

/**
 * Available as of PHP 8.1.0.
 * @var int
 */
const MHASH_XXH32 = UNKNOWN;

/**
 * Available as of PHP 8.1.0.
 * @var int
 */
const MHASH_XXH64 = UNKNOWN;

/**
 * Generate a hash value (message digest)
 * @param string $algo Name of selected hashing algorithm (e.g. `"sha256"`). For a list of
 *     supported algorithms see `hash_algos`.
 * @param string $data Message to be hashed.
 * @param bool $binary When set to `true`, outputs raw binary data. `false` outputs lowercase
 *     hexits.
 * @param array $options An array of options for the various hashing algorithms: `'seed'` (`int`)
 *     Supported by MurmurHash3 and XXHash variants. `'secret'` (`string`) Supported by `xxh3` and
 *     `xxh128`.
 * @return string Returns a string containing the calculated message digest as lowercase hexits
 *     unless `binary` is set to true in which case the raw binary representation of the message
 *     digest is returned.
 * @link https://www.php.net/manual/en/function.hash.php
 */
function hash(string $algo, string $data, bool $binary = false, array $options = []): string {}

/**
 * Return a list of registered hashing algorithms
 * @return array Returns a numerically indexed array containing the list of supported hashing
 *     algorithms.
 * @link https://www.php.net/manual/en/function.hash-algos.php
 */
function hash_algos(): array {}

/**
 * Copy hashing context
 * @param HashContext $context Hashing context returned by `hash_init`.
 * @return HashContext Returns a copy of Hashing Context.
 * @link https://www.php.net/manual/en/function.hash-copy.php
 */
function hash_copy(HashContext $context): HashContext {}

/**
 * Timing attack safe string comparison
 * @param string $known_string The known `string` that must be kept secret.
 * @param string $user_string The user-supplied `string` to compare against.
 * @return bool Returns `true` when the two strings are equal, `false` otherwise.
 * @link https://www.php.net/manual/en/function.hash-equals.php
 */
function hash_equals(string $known_string, string $user_string): bool {}

/**
 * Generate a hash value using the contents of a given file
 * @param string $algo Name of selected hashing algorithm (e.g. `"sha256"`). For a list of
 *     supported algorithms see `hash_algos`.
 * @param string $filename URL describing location of file to be hashed; Supports `fopen`
 *     wrappers.
 * @param bool $binary When set to `true`, outputs raw binary data. `false` outputs lowercase
 *     hexits.
 * @param array $options An array of options for the various hashing algorithms: `'seed'` (`int`)
 *     Supported by MurmurHash3 and XXHash variants. `'secret'` (`string`) Supported by `xxh3` and
 *     `xxh128`.
 * @return string|false Returns a string containing the calculated message digest as lowercase
 *     hexits unless `binary` is set to true in which case the raw binary representation of the
 *     message digest is returned, Returns false on failure..
 * @link https://www.php.net/manual/en/function.hash-file.php
 */
function hash_file(string $algo, string $filename, bool $binary = false, array $options = []): string|false {}

/**
 * Finalize an incremental hash and return resulting digest
 * @param HashContext $context Hashing context returned by `hash_init`.
 * @param bool $binary When set to `true`, outputs raw binary data. `false` outputs lowercase
 *     hexits.
 * @return string Returns a string containing the calculated message digest as lowercase hexits
 *     unless `binary` is set to true in which case the raw binary representation of the message
 *     digest is returned.
 * @link https://www.php.net/manual/en/function.hash-final.php
 */
function hash_final(HashContext $context, bool $binary = false): string {}

/**
 * Generate a HKDF key derivation of a supplied key input
 * @param string $algo Name of selected hashing algorithm (e.g. `"sha256"`). For a list of
 *     supported algorithms see `hash_hmac_algos`. Non-cryptographic hash functions are not allowed.
 * @param string $key Input keying material (raw binary). Cannot be empty.
 * @param int $length Desired output length in bytes. Cannot be greater than 255 times the chosen
 *     hash function size.
 * @param string $info Application/context-specific info string.
 * @param string $salt Salt to use during derivation.
 * @return string Returns a string containing a raw binary representation of the derived key (also
 *     known as output keying material - OKM).
 * @link https://www.php.net/manual/en/function.hash-hkdf.php
 */
function hash_hkdf(string $algo, string $key, int $length = 0, string $info = '', string $salt = ''): string {}

/**
 * Generate a keyed hash value using the HMAC method
 * @param string $algo Name of selected hashing algorithm (e.g. `"sha256"`). For a list of
 *     supported algorithms see `hash_hmac_algos`. Non-cryptographic hash functions are not allowed.
 * @param string $data Message to be hashed.
 * @param string $key Shared secret key used for generating the HMAC variant of the message
 *     digest.
 * @param bool $binary When set to `true`, outputs raw binary data. `false` outputs lowercase
 *     hexits.
 * @return string Returns a string containing the calculated message digest as lowercase hexits
 *     unless `binary` is set to true in which case the raw binary representation of the message
 *     digest is returned.
 * @link https://www.php.net/manual/en/function.hash-hmac.php
 */
function hash_hmac(string $algo, string $data, string $key, bool $binary = false): string {}

/**
 * Return a list of registered hashing algorithms suitable for hash_hmac
 * @return array Returns a numerically indexed array containing the list of supported hashing
 *     algorithms suitable for `hash_hmac`.
 * @link https://www.php.net/manual/en/function.hash-hmac-algos.php
 */
function hash_hmac_algos(): array {}

/**
 * Generate a keyed hash value using the HMAC method and the contents of a given file
 * @param string $algo Name of selected hashing algorithm (e.g. `"sha256"`). For a list of
 *     supported algorithms see `hash_hmac_algos`. Non-cryptographic hash functions are not allowed.
 * @param string $filename URL describing location of file to be hashed; Supports fopen wrappers.
 * @param string $key Shared secret key used for generating the HMAC variant of the message
 *     digest.
 * @param bool $binary When set to `true`, outputs raw binary data. `false` outputs lowercase
 *     hexits.
 * @return string|false Returns a string containing the calculated message digest as lowercase
 *     hexits unless `binary` is set to true in which case the raw binary representation of the
 *     message digest is returned. Returns `false` if the file `filename` cannot be read.
 * @link https://www.php.net/manual/en/function.hash-hmac-file.php
 */
function hash_hmac_file(string $algo, string $filename, string $key, bool $binary = false): string|false {}

/**
 * Initialize an incremental hashing context
 * @param string $algo Name of selected hashing algorithm (e.g. `"sha256"`). For a list of
 *     supported algorithms see `hash_algos`. Non-cryptographic hash functions are not allowed if the
 *     `HASH_HMAC` flag is specified.
 * @param int $flags Optional settings for hash generation, currently supports only one option:
 *     `HASH_HMAC`. When specified, the `key` must be specified.
 * @param string $key When `HASH_HMAC` is specified for `flags`, a shared secret key to be used
 *     with the HMAC hashing method must be supplied in this parameter.
 * @param array $options An array of options for the various hashing algorithms: `'seed'` (`int`)
 *     Supported by MurmurHash3 and XXHash variants. `'secret'` (`string`) Supported by `xxh3` and
 *     `xxh128`.
 * @return HashContext Returns a Hashing Context for use with `hash_update`, `hash_update_stream`,
 *     `hash_update_file`, and `hash_final`.
 * @link https://www.php.net/manual/en/function.hash-init.php
 */
function hash_init(string $algo, int $flags = 0, string $key = '', array $options = []): HashContext {}

/**
 * Generate a PBKDF2 key derivation of a supplied password
 * @param string $algo Name of selected hashing algorithm (e.g. `"sha256"`). For a list of
 *     supported algorithms see `hash_hmac_algos`. Non-cryptographic hash functions are not allowed.
 * @param string $password The password to use for the derivation.
 * @param string $salt The salt to use for the derivation. This value should be generated
 *     randomly.
 * @param int $iterations The number of internal iterations to perform for the derivation.
 * @param int $length The length of the output string. If `binary` is `true` this corresponds to
 *     the byte-length of the derived key, if `binary` is `false` this corresponds to twice the
 *     byte-length of the derived key (as every byte of the key is returned as two hexits).
 * @param bool $binary When set to `true`, outputs raw binary data. `false` outputs lowercase
 *     hexits.
 * @param array $options Ignored, as not applicable to any HMACs.
 * @return string Returns a string containing the derived key as lowercase hexits unless `binary`
 *     is set to `true` in which case the raw binary representation of the derived key is returned.
 * @link https://www.php.net/manual/en/function.hash-pbkdf2.php
 */
function hash_pbkdf2(string $algo, string $password, string $salt, int $iterations, int $length = 0, bool $binary = false, array $options = []): string {}

/**
 * Pump data into an active hashing context
 * @param HashContext $context Hashing context returned by `hash_init`.
 * @param string $data Message to be included in the hash digest.
 * @link https://www.php.net/manual/en/function.hash-update.php
 */
function hash_update(HashContext $context, string $data): true {}

/**
 * Pump data into an active hashing context from a file
 * @param HashContext $context Hashing context returned by `hash_init`.
 * @param string $filename URL describing location of file to be hashed; Supports `fopen`
 *     wrappers.
 * @param mixed $stream_context Stream context as returned by `stream_context_create`.
 * @return bool Returns true on success or false on failure.
 * @link https://www.php.net/manual/en/function.hash-update-file.php
 */
function hash_update_file(HashContext $context, string $filename, $stream_context = NULL): bool {}

/**
 * Pump data into an active hashing context from an open stream
 * @param HashContext $context Hashing context returned by `hash_init`.
 * @param mixed $stream Open file handle as returned by any stream creation function.
 * @param int $length Maximum number of characters to copy from `stream` into the hashing context.
 * @return int Actual number of bytes added to the hashing context from `stream`.
 * @link https://www.php.net/manual/en/function.hash-update-stream.php
 */
function hash_update_stream(HashContext $context, $stream, int $length = -1): int {}

/**
 * **Deprecated since 8.1.** 
 * Computes hash
 * @param int $algo The hash ID. One of the `MHASH_hashname` constants.
 * @param string $data The user input, as a string.
 * @param ?string $key If specified, the function will return the resulting HMAC instead. HMAC is
 *     keyed hashing for message authentication, or simply a message digest that depends on the
 *     specified key. Not all algorithms supported in mhash can be used in HMAC mode.
 * @return string|false Returns the resulting hash (also called digest) or HMAC as a string, or
 *     `false` on error.
 * @link https://www.php.net/manual/en/function.mhash.php
 */
function mhash(int $algo, string $data, ?string $key = NULL): string|false {}

/**
 * **Deprecated since 8.1.** 
 * Gets the highest available hash ID
 * @return int Returns the highest available hash ID. Hashes are numbered from 0 to this hash ID.
 * @link https://www.php.net/manual/en/function.mhash-count.php
 */
function mhash_count(): int {}

/**
 * **Deprecated since 8.1.** 
 * Gets the block size of the specified hash
 * @param int $algo The hash ID. One of the `MHASH_hashname` constants.
 * @return int|false Returns the size in bytes or `false`, if the `algo` does not exist.
 * @link https://www.php.net/manual/en/function.mhash-get-block-size.php
 */
function mhash_get_block_size(int $algo): int|false {}

/**
 * **Deprecated since 8.1.** 
 * Gets the name of the specified hash
 * @param int $algo The hash ID. One of the `MHASH_hashname` constants.
 * @return string|false Returns the name of the hash or `false`, if the hash does not exist.
 * @link https://www.php.net/manual/en/function.mhash-get-hash-name.php
 */
function mhash_get_hash_name(int $algo): string|false {}

/**
 * **Deprecated since 8.1.** 
 * Generates a key
 * @param int $algo The hash ID used to create the key. One of the `MHASH_hashname` constants.
 * @param string $password An user supplied password.
 * @param string $salt Must be different and random enough for every key you generate in order to
 *     create different keys. Because `salt` must be known when you check the keys, it is a good idea
 *     to append the key to it. Salt has a fixed length of 8 bytes and will be padded with zeros if
 *     you supply less bytes.
 * @param int $length The key length, in bytes.
 * @return string|false Returns the generated key as a string, or `false` on error.
 * @link https://www.php.net/manual/en/function.mhash-keygen-s2k.php
 */
function mhash_keygen_s2k(int $algo, string $password, string $salt, int $length): string|false {}
