import bcrypt

/**
 * Default log2 rounds (default: 10).
 *
 * @type number
 */
var DEFAULT_LOG2_ROUNDS

/**
 * Maximum execution time for each cipher iteration in
 * milliseconds (default: 100).
 *
 * @type number
 */
var MAX_EXECUTION_TIME

/**
 * Generates a hash for the given string. If _salt_length_ is not given,
 * the length of the salt will be equal to `DEFAULT_LOG2_ROUNDS`.
 *
 * @param string str
 * @param number? salt_length
 * @raises  Exception
 * @returns string
 */
def hash(str, salt_length) {}

/**
 * Tests a string against a known hash.
 *
 * @param string str
 * @param string known_hash
 * @raises  Exception
 * @returns bool
 */
def compare(str, known_hash) {}

/**
 * Gets the number of rounds used to encrypt the specified hash.
 *
 * @param string hash
 * @raises  Exception
 * @returns number
 */
def get_rounds(hash) {}

/**
 * Gets the salt portion from a hash.
 *
 * @note This function does not validate the hash.
 * @param string hash
 * @raises  Exception
 * @returns string
 */
def get_salt(hash) {}
