import java.util.concurrent.ThreadLocalRandom;

/**
 * A random number generator (with period 2^(64)) isolated to the current thread.
 */
public class ThreadLocalRandom extends Random {

  /**
   * Returns the current thread's `ThreadLocalRandom` object.
   * @return the current thread's `ThreadLocalRandom`
   */
  public static ThreadLocalRandom current();

  /**
   * Throws `UnsupportedOperationException`.
   * @throws UnsupportedOperationException always
   */
  public void setSeed(long seed);

  /**
   * Returns the next pseudorandom, uniformly distributed `boolean` value from this random number generator's sequence.
   * @return the next pseudorandom, uniformly distributed `boolean` value from this random number generator's sequence
   */
  public boolean nextBoolean();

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
   * Returns a pseudorandomly chosen `int` value between the specified origin (inclusive) and the specified bound (exclusive).
   * @param origin the least value that can be returned
   * @param bound the upper bound (exclusive) for the returned value
   * @return a pseudorandomly chosen `int` value between the origin (inclusive) and the bound (exclusive)
   * @throws IllegalArgumentException if `origin` is greater than or equal to `bound`
   */
  public int nextInt(int origin, int bound);

  /**
   * Returns the next pseudorandom, uniformly distributed `long` value from this random number generator's sequence.
   * @return the next pseudorandom, uniformly distributed `long` value from this random number generator's sequence
   */
  public long nextLong();

  /**
   * Returns a pseudorandomly chosen `long` value between zero (inclusive) and the specified bound (exclusive).
   * @param bound the upper bound (exclusive) for the returned value. Must be positive.
   * @return a pseudorandomly chosen `long` value between zero (inclusive) and the bound (exclusive)
   * @throws IllegalArgumentException if `bound` is not positive
   */
  public long nextLong(long bound);

  /**
   * Returns a pseudorandomly chosen `long` value between the specified origin (inclusive) and the specified bound (exclusive).
   * @param origin the least value that can be returned
   * @param bound the upper bound (exclusive) for the returned value
   * @return a pseudorandomly chosen `long` value between the origin (inclusive) and the bound (exclusive)
   * @throws IllegalArgumentException if `origin` is greater than or equal to `bound`
   */
  public long nextLong(long origin, long bound);

  /**
   * Returns a `double` value pseudorandomly chosen from a Gaussian (normal) distribution whose mean is 0 and whose standard deviation is 1.
   * @return a `double` value pseudorandomly chosen from a Gaussian distribution
   */
  public double nextGaussian();

  /**
   * Returns the next pseudorandom, uniformly distributed `float` value between `0.0` and `1.0` from this random number generator's sequence.
   * @return the next pseudorandom, uniformly distributed `float` value between `0.0f` and `1.0f` from this random number generator's sequence
   */
  public float nextFloat();

  /**
   * Returns a pseudorandomly chosen `float` value between zero (inclusive) and the specified bound (exclusive).
   * @param bound the upper bound (exclusive) for the returned value. Must be positive and finite
   * @return a pseudorandomly chosen `float` value between zero (inclusive) and the bound (exclusive)
   * @throws IllegalArgumentException if `bound` is not both positive and finite
   */
  public float nextFloat(float bound);

  /**
   * Returns a pseudorandomly chosen `float` value between the specified origin (inclusive) and the specified bound (exclusive).
   * @param origin the least value that can be returned
   * @param bound the upper bound (exclusive)
   * @return a pseudorandomly chosen `float` value between the origin (inclusive) and the bound (exclusive)
   * @throws IllegalArgumentException if `origin` is not finite, or `bound` is not finite, or `origin` is greater than or equal to `bound`
   */
  public float nextFloat(float origin, float bound);

  /**
   * Returns the next pseudorandom, uniformly distributed `double` value between `0.0` and `1.0` from this random number generator's sequence.
   * @return the next pseudorandom, uniformly distributed `double` value between `0.0` and `1.0` from this random number generator's sequence
   */
  public double nextDouble();

  /**
   * Returns a pseudorandomly chosen `double` value between zero (inclusive) and the specified bound (exclusive).
   * @param bound the upper bound (exclusive) for the returned value. Must be positive and finite
   * @return a pseudorandomly chosen `double` value between zero (inclusive) and the bound (exclusive)
   * @throws IllegalArgumentException if `bound` is not both positive and finite
   */
  public double nextDouble(double bound);

  /**
   * Returns a pseudorandomly chosen `double` value between the specified origin (inclusive) and the specified bound (exclusive).
   * @param origin the least value that can be returned
   * @param bound the upper bound (exclusive) for the returned value
   * @return a pseudorandomly chosen `double` value between the origin (inclusive) and the bound (exclusive)
   * @throws IllegalArgumentException if `origin` is not finite, or `bound` is not finite, or `origin` is greater than or equal to `bound`
   */
  public double nextDouble(double origin, double bound);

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
