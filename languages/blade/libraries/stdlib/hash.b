import hash

/**
 * Returns the hash of a value as used in a dictionary underlying
 * implementation.
 *
 * A class may override the result of this function by implementing the
 * `to_hash` decorator
 *
 * @param any value
 * @returns number
 */
def hash(value) {}

/**
 * Returns the adler32 value of the given string or bytes
 *
 * If value is given, it is used as the base value of the adler32
 * computation. Else, 1 is used.
 *
 * @param string|bytes str
 * @param number? value
 * @returns number
 */
def adler32(str, value) {}

/**
 * Returns the crc32 value of the given string or bytes
 *
 * If value is given, it is used as the base value of the crc32
 * computation. Else, 0 is used.
 *
 * @param string|bytes str
 * @param number? value
 * @returns number
 */
def crc32(str, value) {}

/**
 * Returns the md2 hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def md2(str) {}

/**
 * Returns the md4 hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def md4(str) {}

/**
 * Returns the md5 hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def md5(str) {}

/**
 * Returns the md5 hash of the given file.
 *
 * @param file file
 * @returns string
 */
def md5_file(file) {}

/**
 * Returns the sha1 hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def sha1(str) {}

/**
 * Returns the sha224 hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def sha224(str) {}

/**
 * Returns the sha256 hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def sha256(str) {}

/**
 * Returns the sha384 hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def sha384(str) {}

/**
 * Returns the sha512 hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def sha512(str) {}

/**
 * Returns the 32 bit fnv1 hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def fnv1(str) {}

/**
 * Returns the 64 bit fnv1 hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def fnv1_64(str) {}

/**
 * Returns the 32 bit fnv1a hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def fnv1a(str) {}

/**
 * Returns the 64 bit fnv1a hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def fnv1a_64(str) {}

/**
 * Returns the whirlpool hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def whirlpool(str) {}

/**
 * Returns the Snefru cryptographic hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def snefru(str) {}

/**
 * Returns the SipHash cryptographic hash of the given string or bytes.
 *
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def siphash(key, str) {}

/**
 * Returns the Gost cryptographic hash of the given string or bytes.
 *
 * @param string|bytes str
 * @returns string
 */
def gost(str) {}

/**
 * Computes an HMAC with the key and str using the given method.
 *
 * @param function method
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def hmac(method, key, str) {}

/**
 * Returns the HMAC-MD2 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def hmac_md2(key, str) {}

/**
 * Returns the HMAC-MD4 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def hmac_md4(key, str) {}

/**
 * Returns the HMAC-MD5 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def hmac_md5(key, str) {}

/**
 * Returns the HMAC-SHA1 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def hmac_sha1(key, str) {}

/**
 * Returns the HMAC-SHA224 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def hmac_sha224(key, str) {}

/**
 * Returns the HMAC-SHA256 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def hmac_sha256(key, str) {}

/**
 * Returns the HMAC-SHA384 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def hmac_sha384(key, str) {}

/**
 * Returns the HMAC-SHA512 cryptographic hash of the given string or bytes.
 *
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def hmac_sha512(key, str) {}

/**
 * Returns the HMAC-WHIRLPOOL cryptographic hash of the given string or bytes.
 *
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def hmac_whirlpool(key, str) {}

/**
 * Returns the HMAC-SNEFRU cryptographic hash of the given string or bytes.
 *
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def hmac_snefru(key, str) {}

/**
 * Returns the HMAC-GOST cryptographic hash of the given string or bytes.
 *
 * @param string|bytes key
 * @param string|bytes str
 * @returns string
 */
def hmac_gost(key, str) {}
