<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

namespace {
/**
 * Indicates that the correct Mt19937 (Mersenne Twister) implementation will be used by
 * the algorithm, when creating a `Random\Engine\Mt19937` instance using
 * `Random\Engine\Mt19937::__construct` or seeding the global Mersenne Twister with
 * `mt_srand`.
 * @var int
 */
const MT_RAND_MT19937 = UNKNOWN;

/**
 * Indicates that an incorrect Mersenne Twister implementation will be used by the
 * algorithm, when creating a `Random\Engine\Mt19937` instance using
 * `Random\Engine\Mt19937::__construct` or seeding the global Mersenne Twister with
 * `mt_srand`.
 * @var int
 */
const MT_RAND_PHP = UNKNOWN;

/**
 * Show largest possible random value
 * @return int The largest possible random value returned by `rand`
 * @link https://www.php.net/manual/en/function.getrandmax.php
 */
function getrandmax(): int {}

/**
 * **Deprecated since 8.4.** use \Random\Randomizer::getFloat() instead
 * Combined linear congruential generator
 * @return float A pseudo random float value between 0.0 and 1.0, inclusive.
 * @link https://www.php.net/manual/en/function.lcg-value.php
 */
function lcg_value(): float {}

/**
 * Show largest possible random value
 * @return int Returns the maximum random value returned by a call to `mt_rand` without arguments,
 *     which is the maximum value that can be used for its `max` parameter without the result being
 *     scaled up (and therefore less random).
 * @link https://www.php.net/manual/en/function.mt-getrandmax.php
 */
function mt_getrandmax(): int {}

/**
 * Generate a random value via the Mersenne Twister Random Number Generator
 * @param int $min Optional lowest value to be returned (default: 0)
 * @param int $max Optional highest value to be returned (default: `mt_getrandmax`)
 * @return int A random integer value between `min` (or 0) and `max` (or `mt_getrandmax`,
 *     inclusive).
 * @link https://www.php.net/manual/en/function.mt-rand.php
 */
function mt_rand(int $min = null, int $max = null): int {}

/**
 * Seeds the Mersenne Twister Random Number Generator
 * @param ?int $seed Fills the state with values generated with a linear congruential generator
 *     that was seeded with `seed` interpreted as an unsigned 32 bit integer.
 * @param int $mode Use one of the following constants to specify the implementation of the
 *     algorithm to use. `MT_RAND_MT19937`: The correct Mt19937 implementation, available as of PHP
 *     7.1.0. `MT_RAND_PHP` Uses an incorrect Mersenne Twister implementation which was used as the
 *     default up till PHP 7.1.0.
 * @link https://www.php.net/manual/en/function.mt-srand.php
 */
function mt_srand(?int $seed = NULL, int $mode = MT_RAND_MT19937): void {}

/**
 * Generate a random integer
 * @param int $min The lowest value to return (default: 0)
 * @param int $max The highest value to return (default: `getrandmax`)
 * @return int A pseudo random value between `min` (or 0) and `max` (or `getrandmax`, inclusive).
 * @link https://www.php.net/manual/en/function.rand.php
 */
function rand(int $min = null, int $max = null): int {}

/**
 * Get cryptographically secure random bytes
 * @param int $length The length of the random string that should be returned in bytes; must be
 *     `1` or greater.
 * @return string A string containing the requested number of cryptographically secure random
 *     bytes.
 * @link https://www.php.net/manual/en/function.random-bytes.php
 */
function random_bytes(int $length): string {}

/**
 * Get a cryptographically secure, uniformly selected integer
 * @param int $min The lowest value to be returned.
 * @param int $max The highest value to be returned.
 * @return int A cryptographically secure, uniformly selected integer from the closed interval
 *     [`min`, `max`]. Both `min` and `max` are possible return values.
 * @link https://www.php.net/manual/en/function.random-int.php
 */
function random_int(int $min, int $max): int {}

/**
 * Seed the random number generator
 * @param ?int $seed Fills the state with values generated with a linear congruential generator
 *     that was seeded with `seed` interpreted as an unsigned 32 bit integer.
 * @link https://www.php.net/manual/en/function.srand.php
 */
function srand(?int $seed = NULL, int $mode = MT_RAND_MT19937): void {}
}

/**
 * Random number generation. Create a `Random\Randomizer` to draw values using the
 * selected engine.
 */
namespace Random {
/**
 * Indicates that the used `Random\Engine` is broken, e.g. because it is severely biased.
 * @link https://www.php.net/manual/en/class.random-brokenrandomengineerror.php
 */
class BrokenRandomEngineError extends \Random\RandomError {}

/**
 * A marker interface indicating that the `Random\Engine` returns cryptographically secure
 *     randomness.
 * @link https://www.php.net/manual/en/class.random-cryptosafeengine.php
 */
interface CryptoSafeEngine {}

/**
 * A `Random\Engine` provides a low-level source of randomness by returning random bytes that are
 *     consumed by high-level APIs to perform their operations.
 * @link https://www.php.net/manual/en/class.random-engine.php
 */
interface Engine
{
    /**
     * Generates randomness
     * @return string A non-empty string containing random bytes.
     * @link https://www.php.net/manual/en/random-engine.generate.php
     */
    public function generate(): string;
}

/**
 * Choose which of the two endpoints `Randomizer::getFloat()` may return.
 * @link https://www.php.net/manual/en/enum.random-intervalboundary.php
 */
class IntervalBoundary
{
    /**
     * Name of this enum case as written in its declaration. This can differ from the
     * backing value.
     * @var string
     */
    public $name;

    /**
     * Select interval bounds for `Randomizer::getFloat()`. A closed end is included and
     * an open end is excluded. The first word describes the lower bound.
     * @var Random\IntervalBoundary
     */
    public const ClosedClosed = UNKNOWN;

    /**
     * Select interval bounds for `Randomizer::getFloat()`. A closed end is included and
     * an open end is excluded. The first word describes the lower bound.
     * @var Random\IntervalBoundary
     */
    public const ClosedOpen = UNKNOWN;

    /**
     * Select interval bounds for `Randomizer::getFloat()`. A closed end is included and
     * an open end is excluded. The first word describes the lower bound.
     * @var Random\IntervalBoundary
     */
    public const OpenClosed = UNKNOWN;

    /**
     * Select interval bounds for `Randomizer::getFloat()`. A closed end is included and
     * an open end is excluded. The first word describes the lower bound.
     * @var Random\IntervalBoundary
     */
    public const OpenOpen = UNKNOWN;

    /**
     * Return the enum cases in declaration order.
     */
    public static function cases(): array {}
}

/**
 * The base class for `Error`s that occur during generation or use of randomness.
 * @link https://www.php.net/manual/en/class.random-randomerror.php
 */
class RandomError extends \Error {}

/**
 * The base class for `Exception`s that occur during generation or use of randomness.
 * @link https://www.php.net/manual/en/class.random-randomexception.php
 */
class RandomException extends \Exception {}

/**
 * Provides a high-level API to the randomness provided by an `Random\Engine`.
 * @link https://www.php.net/manual/en/class.random-randomizer.php
 */
class Randomizer
{
    /**
     * The low-level source of randomness for the `Random\Randomizer`’s methods.
     * @var Random\Engine
     */
    public $engine;

    /**
     * Constructs a new Randomizer
     * @param ?Random\Engine $engine The `Random\Engine` to use to generate randomness.
     * @link https://www.php.net/manual/en/random-randomizer.construct.php
     */
    public function __construct(?Random\Engine $engine = NULL) {}

    /**
     * Serializes the Randomizer object
     * @link https://www.php.net/manual/en/random-randomizer.serialize.php
     */
    public function __serialize(): array {}

    /**
     * Deserializes the `data` parameter into a Randomizer object
     * @link https://www.php.net/manual/en/random-randomizer.unserialize.php
     */
    public function __unserialize(array $data): void {}

    /**
     * Get random bytes
     * @param int $length The length of the random `string` that should be returned in bytes; must be
     *     `1` or greater.
     * @return string A `string` containing the requested number of random bytes.
     * @link https://www.php.net/manual/en/random-randomizer.getbytes.php
     */
    public function getBytes(int $length): string {}

    /**
     * Get random bytes from a source string
     * @param string $string The `string` from which the returned bytes are selected.
     * @param int $length The length of the random `string` that should be returned in bytes; must be
     *     `1` or greater.
     * @return string A `string` containing the requested number of random bytes taken from the input
     *     `string`.
     * @link https://www.php.net/manual/en/random-randomizer.getbytesfromstring.php
     */
    public function getBytesFromString(string $string, int $length): string {}

    /**
     * Get a uniformly selected float
     * @param float $min The lower bound of the interval.
     * @param float $max The upper bound of the interval.
     * @param Random\IntervalBoundary $boundary Specifies whether the interval boundaries are possible
     *     return values.
     * @return float A uniformly selected, equidistributed float from the interval specified by `min`,
     *     `max`, and `boundary`. Whether `min` and `max` are possible return values depends on the value
     *     of `boundary`.
     * @link https://www.php.net/manual/en/random-randomizer.getfloat.php
     */
    public function getFloat(float $min, float $max, Random\IntervalBoundary $boundary = Random\IntervalBoundary::ClosedOpen): float {}

    /**
     * Get a uniformly selected integer
     * @param int $min The lowest value to be returned.
     * @param int $max The highest value to be returned.
     * @return int A uniformly selected integer from the closed interval [`min`, `max`]. Both `min`
     *     and `max` are possible return values.
     * @link https://www.php.net/manual/en/random-randomizer.getint.php
     */
    public function getInt(int $min, int $max): int {}

    /**
     * Get a float from the right-open interval [0.0, 1.0)
     * @return float A uniformly selected, equidistributed float from the right-open
     *     (`IntervalBoundary::ClosedOpen`) interval [0.0, 1.0). `0.0` is a possible return value, `1.0`
     *     is not.
     * @link https://www.php.net/manual/en/random-randomizer.nextfloat.php
     */
    public function nextFloat(): float {}

    /**
     * Get a positive integer
     * @return int A positive integer between 0 and a maximum value depending on the number of bytes
     *     returned from `Random\Engine::generate`. The exact maximum can be calculated as 2$engine_bytes
     *     * 8 - 1 - 1.
     * @link https://www.php.net/manual/en/random-randomizer.nextint.php
     */
    public function nextInt(): int {}

    /**
     * Select random array keys
     * @param array $array The array whose array keys are selected.
     * @param int $num The number of array keys to return; must be between `1` and the number of
     *     elements in `array`.
     * @return array An `array` containing `num` distinct array keys of `array`.
     * @link https://www.php.net/manual/en/random-randomizer.pickarraykeys.php
     */
    public function pickArrayKeys(array $array, int $num): array {}

    /**
     * Get a permutation of an array
     * @param array $array The `array` whose values are shuffled.
     * @return array A permutation of the values of `array`.
     * @link https://www.php.net/manual/en/random-randomizer.shufflearray.php
     */
    public function shuffleArray(array $array): array {}

    /**
     * Get a byte-wise permutation of a string
     * @param string $bytes The `string` whose bytes are shuffled.
     * @return string A permutation of the bytes of `bytes`.
     * @link https://www.php.net/manual/en/random-randomizer.shufflebytes.php
     */
    public function shuffleBytes(string $bytes): string {}
}
}

/**
 * Engines for `Random\Randomizer`. Select an engine explicitly when a repeatable
 * sequence is required.
 */
namespace Random\Engine {
/**
 * Implements the Mt19937 (“Mersenne Twister”) algorithm.
 * @link https://www.php.net/manual/en/class.random-engine-mt19937.php
 */
class Mt19937
{
    /**
     * Constructs a new Mt19937 engine
     * @param ?int $seed Fills the state with values generated with a linear congruential generator
     *     that was seeded with `seed` interpreted as an unsigned 32 bit integer.
     * @param int $mode Use one of the following constants to specify the implementation of the
     *     algorithm to use. `MT_RAND_MT19937`: The correct Mt19937 implementation. `MT_RAND_PHP`: An
     *     incorrect implementation for backwards compatibility with `mt_srand` prior to PHP 7.1.0.
     * @link https://www.php.net/manual/en/random-engine-mt19937.construct.php
     */
    public function __construct(?int $seed = NULL, int $mode = MT_RAND_MT19937) {}

    /**
     * Returns the internal state of the engine
     * @link https://www.php.net/manual/en/random-engine-mt19937.debuginfo.php
     */
    public function __debugInfo(): array {}

    /**
     * Serializes the Mt19937 object
     * @link https://www.php.net/manual/en/random-engine-mt19937.serialize.php
     */
    public function __serialize(): array {}

    /**
     * Deserializes the `data` parameter into a Mt19937 object
     * @link https://www.php.net/manual/en/random-engine-mt19937.unserialize.php
     */
    public function __unserialize(array $data): void {}

    /**
     * Generate 32 bits of randomness
     * @return string A string representing an unsigned 32 bit integer in little-endian order.
     * @link https://www.php.net/manual/en/random-engine-mt19937.generate.php
     */
    public function generate(): string {}
}

/**
 * Implements a Permuted congruential generator (PCG) with 128 bits of state, XSL and RR output
 *     transformations, and 64 bits of output.
 * @link https://www.php.net/manual/en/class.random-engine-pcgoneseq128xslrr64.php
 */
class PcgOneseq128XslRr64
{
    /**
     * Constructs a new PCG Oneseq 128 XSL RR 64 engine
     * @param string|int|null $seed How the internal 128 bit (16 byte) state consisting of one
     *     unsigned 128 bit integer is seeded depends on the type used as the `seed`. Type `null` Fills
     *     the state with 16 random bytes generated using the CSPRNG.
     * @link https://www.php.net/manual/en/random-engine-pcgoneseq128xslrr64.construct.php
     */
    public function __construct(string|int|null $seed = NULL) {}

    /**
     * Returns the internal state of the engine
     * @link https://www.php.net/manual/en/random-engine-pcgoneseq128xslrr64.debuginfo.php
     */
    public function __debugInfo(): array {}

    /**
     * Serializes the PcgOneseq128XslRr64 object
     * @link https://www.php.net/manual/en/random-engine-pcgoneseq128xslrr64.serialize.php
     */
    public function __serialize(): array {}

    /**
     * Deserializes the `data` parameter into a PcgOneseq128XslRr64 object
     * @link https://www.php.net/manual/en/random-engine-pcgoneseq128xslrr64.unserialize.php
     */
    public function __unserialize(array $data): void {}

    /**
     * Generate 64 bits of randomness
     * @return string A string representing an unsigned 64 bit integer in little-endian order.
     * @link https://www.php.net/manual/en/random-engine-pcgoneseq128xslrr64.generate.php
     */
    public function generate(): string {}

    /**
     * Efficiently move the engine ahead multiple steps
     * @param int $advance The number of steps to move ahead; must be `0` or greater.
     * @link https://www.php.net/manual/en/random-engine-pcgoneseq128xslrr64.jump.php
     */
    public function jump(int $advance): void {}
}

/**
 * Generates cryptographically secure randomness using the operating system’s CSPRNG.
 * @link https://www.php.net/manual/en/class.random-engine-secure.php
 */
class Secure
{
    /**
     * Generate cryptographically secure randomness
     * @return string A string containing `PHP_INT_SIZE` cryptographically secure random bytes.
     * @link https://www.php.net/manual/en/random-engine-secure.generate.php
     */
    public function generate(): string {}
}

/**
 * Implements the xoshiro256** algorithm.
 * @link https://www.php.net/manual/en/class.random-engine-xoshiro256starstar.php
 */
class Xoshiro256StarStar
{
    /**
     * Constructs a new xoshiro256** engine
     * @param string|int|null $seed How the internal 256 bit (32 byte) state consisting of four
     *     unsigned 64 bit integers is seeded depends on the type used as the `seed`. Type `null` Fills
     *     the state with 32 random bytes generated using the CSPRNG.
     * @link https://www.php.net/manual/en/random-engine-xoshiro256starstar.construct.php
     */
    public function __construct(string|int|null $seed = NULL) {}

    /**
     * Returns the internal state of the engine
     * @link https://www.php.net/manual/en/random-engine-xoshiro256starstar.debuginfo.php
     */
    public function __debugInfo(): array {}

    /**
     * Serializes the Xoshiro256StarStar object
     * @link https://www.php.net/manual/en/random-engine-xoshiro256starstar.serialize.php
     */
    public function __serialize(): array {}

    /**
     * Deserializes the `data` parameter into a Xoshiro256StarStar object
     * @link https://www.php.net/manual/en/random-engine-xoshiro256starstar.unserialize.php
     */
    public function __unserialize(array $data): void {}

    /**
     * Generate 64 bits of randomness
     * @return string A string representing an unsigned 64 bit integer in little-endian order.
     * @link https://www.php.net/manual/en/random-engine-xoshiro256starstar.generate.php
     */
    public function generate(): string {}

    /**
     * Efficiently move the engine ahead by 2^128 steps
     * @link https://www.php.net/manual/en/random-engine-xoshiro256starstar.jump.php
     */
    public function jump(): void {}

    /**
     * Efficiently move the engine ahead by 2^192 steps
     * @link https://www.php.net/manual/en/random-engine-xoshiro256starstar.jumplong.php
     */
    public function jumpLong(): void {}
}
}
