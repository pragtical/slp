import java.util.Random;

/**
 * An instance of this class is used to generate a stream of pseudorandom numbers; its period is only 2^(48).
 */
public class Random extends RandomGenerator, Serializable {

  /**
   * Creates a new random number generator.
   */
  public Random();

  /**
   * Creates a new random number generator using a single `long` seed.
   * @param seed the initial seed
   */
  public Random(long seed);

  /**
   * Returns an instance of `Random` that delegates method calls to the `RandomGenerator` argument.
   * @param generator the `RandomGenerator` calls are delegated to
   * @return the delegating `Random` instance
   * @throws NullPointerException if generator is null
   */
  public static Random from(RandomGenerator generator);

  /**
   * Sets or updates the seed of this random number generator using the provided `long` seed value (optional operation).
   * @param seed the seed value
   * @throws UnsupportedOperationException if the `setSeed` operation is not supported by this random number generator
   */
  public void setSeed(long seed);

  /**
   * Generates random bytes and places them into a user-supplied byte array.
   * @param bytes the byte array to fill with random bytes
   * @throws NullPointerException if the byte array is null
   */
  public void nextBytes(byte[] bytes);

  /**
   * Returns the next pseudorandom, uniformly distributed `int` value from this random number generator's sequence.
   * @return the next pseudorandom, uniformly distributed `int` value from this random number generator's sequence
   */
  public int nextInt();

  /**
   * Returns a pseudorandom, uniformly distributed `int` value between 0 (inclusive) and the specified value (exclusive), drawn from this random number generator's sequence.
   * @param bound the upper bound (exclusive). Must be positive.
   * @return the next pseudorandom, uniformly distributed `int` value between zero (inclusive) and `bound` (exclusive) from this random number generator's sequence
   * @throws IllegalArgumentException if bound is not positive
   */
  public int nextInt(int bound);

  /**
   * Returns the next pseudorandom, uniformly distributed `long` value from this random number generator's sequence.
   * @return the next pseudorandom, uniformly distributed `long` value from this random number generator's sequence
   */
  public long nextLong();

  /**
   * Returns the next pseudorandom, uniformly distributed `boolean` value from this random number generator's sequence.
   * @return the next pseudorandom, uniformly distributed `boolean` value from this random number generator's sequence
   */
  public boolean nextBoolean();

  /**
   * Returns the next pseudorandom, uniformly distributed `float` value between `0.0` and `1.0` from this random number generator's sequence.
   * @return the next pseudorandom, uniformly distributed `float` value between `0.0f` and `1.0f` from this random number generator's sequence
   */
  public float nextFloat();

  /**
   * Returns the next pseudorandom, uniformly distributed `double` value between `0.0` and `1.0` from this random number generator's sequence.
   * @return the next pseudorandom, uniformly distributed `double` value between `0.0` and `1.0` from this random number generator's sequence
   */
  public double nextDouble();

  /**
   * Returns the next pseudorandom, Gaussian ("normally") distributed `double` value with mean `0.0` and standard deviation `1.0` from this random number generator's sequence.
   * @return the next pseudorandom, Gaussian ("normally") distributed `double` value with mean `0.0` and standard deviation `1.0` from this random number generator's sequence
   */
  public double nextGaussian();

  /**
   * Returns a stream producing the given `streamSize` number of pseudorandom `int` values.
   * @param streamSize the number of values to generate
   * @return a stream of pseudorandom `int` values
   * @throws IllegalArgumentException if `streamSize` is less than zero
   */
  public IntStream ints(long streamSize);

  /**
   * Returns an effectively unlimited stream of pseudorandom `int` values.
   * @return a stream of pseudorandom `int` values
   */
  public IntStream ints();

  /**
   * Returns a stream producing the given `streamSize` number of pseudorandom `int` values, each conforming to the given origin (inclusive) and bound (exclusive).
   * @param streamSize the number of values to generate
   * @param randomNumberOrigin the origin (inclusive) of each random value
   * @param randomNumberBound the bound (exclusive) of each random value
   * @return a stream of pseudorandom `int` values, each with the given origin (inclusive) and bound (exclusive)
   * @throws IllegalArgumentException if `streamSize` is less than zero, or `randomNumberOrigin` is greater than or equal to `randomNumberBound`
   */
  public IntStream ints(long streamSize, int randomNumberOrigin, int randomNumberBound);

  /**
   * Returns an effectively unlimited stream of pseudorandom `int` values, each conforming to the given origin (inclusive) and bound (exclusive).
   * @param randomNumberOrigin the origin (inclusive) of each random value
   * @param randomNumberBound the bound (exclusive) of each random value
   * @return a stream of pseudorandom `int` values, each with the given origin (inclusive) and bound (exclusive)
   * @throws IllegalArgumentException if `randomNumberOrigin` is greater than or equal to `randomNumberBound`
   */
  public IntStream ints(int randomNumberOrigin, int randomNumberBound);

  /**
   * Returns a stream producing the given `streamSize` number of pseudorandom `long` values.
   * @param streamSize the number of values to generate
   * @return a stream of pseudorandom `long` values
   * @throws IllegalArgumentException if `streamSize` is less than zero
   */
  public LongStream longs(long streamSize);

  /**
   * Returns an effectively unlimited stream of pseudorandom `long` values.
   * @return a stream of pseudorandom `long` values
   */
  public LongStream longs();

  /**
   * Returns a stream producing the given `streamSize` number of pseudorandom `long`, each conforming to the given origin (inclusive) and bound (exclusive).
   * @param streamSize the number of values to generate
   * @param randomNumberOrigin the origin (inclusive) of each random value
   * @param randomNumberBound the bound (exclusive) of each random value
   * @return a stream of pseudorandom `long` values, each with the given origin (inclusive) and bound (exclusive)
   * @throws IllegalArgumentException if `streamSize` is less than zero, or `randomNumberOrigin` is greater than or equal to `randomNumberBound`
   */
  public LongStream longs(long streamSize, long randomNumberOrigin, long randomNumberBound);

  /**
   * Returns an effectively unlimited stream of pseudorandom `long` values, each conforming to the given origin (inclusive) and bound (exclusive).
   * @param randomNumberOrigin the origin (inclusive) of each random value
   * @param randomNumberBound the bound (exclusive) of each random value
   * @return a stream of pseudorandom `long` values, each with the given origin (inclusive) and bound (exclusive)
   * @throws IllegalArgumentException if `randomNumberOrigin` is greater than or equal to `randomNumberBound`
   */
  public LongStream longs(long randomNumberOrigin, long randomNumberBound);

  /**
   * Returns a stream producing the given `streamSize` number of pseudorandom `double` values, each between zero (inclusive) and one (exclusive).
   * @param streamSize the number of values to generate
   * @return a stream of `double` values
   * @throws IllegalArgumentException if `streamSize` is less than zero
   */
  public DoubleStream doubles(long streamSize);

  /**
   * Returns an effectively unlimited stream of pseudorandom `double` values, each between zero (inclusive) and one (exclusive).
   * @return a stream of pseudorandom `double` values
   */
  public DoubleStream doubles();

  /**
   * Returns a stream producing the given `streamSize` number of pseudorandom `double` values, each conforming to the given origin (inclusive) and bound (exclusive).
   * @param streamSize the number of values to generate
   * @param randomNumberOrigin the origin (inclusive) of each random value
   * @param randomNumberBound the bound (exclusive) of each random value
   * @return a stream of pseudorandom `double` values, each with the given origin (inclusive) and bound (exclusive)
   */
  public DoubleStream doubles(long streamSize, double randomNumberOrigin, double randomNumberBound);

  /**
   * Returns an effectively unlimited stream of pseudorandom `double` values, each conforming to the given origin (inclusive) and bound (exclusive).
   * @param randomNumberOrigin the origin (inclusive) of each random value
   * @param randomNumberBound the bound (exclusive) of each random value
   * @return a stream of pseudorandom `double` values, each with the given origin (inclusive) and bound (exclusive)
   */
  public DoubleStream doubles(double randomNumberOrigin, double randomNumberBound);
}
