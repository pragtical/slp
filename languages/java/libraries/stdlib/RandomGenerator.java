import java.util.random.RandomGenerator;

/**
 * The `RandomGenerator` interface is designed to provide a common protocol for objects that generate random or (more typically) pseudorandom sequences of numbers (or Boolean values).
 */
public interface RandomGenerator {

  /**
   * Returns an instance of `RandomGenerator` that utilizes the `name` algorithm.
   * @param name Name of random number generator algorithm
   * @return An instance of `RandomGenerator`
   * @throws NullPointerException if name is null
   * @throws IllegalArgumentException if the named algorithm is not found
   */
  public static RandomGenerator of(String name);

  /**
   * Returns a `RandomGenerator` meeting the minimal requirement of having an algorithm whose state bits are greater than or equal 64.
   * @return a `RandomGenerator`
   */
  public static RandomGenerator getDefault();

  /**
   * Return true if the implementation of RandomGenerator (algorithm) has been marked for deprecation.
   * @return true if the implementation of RandomGenerator (algorithm) has been marked for deprecation
   */
  public boolean isDeprecated();

  /**
   * Returns an effectively unlimited stream of pseudorandomly chosen `double` values.
   * @return a stream of pseudorandomly chosen `double` values
   */
  public DoubleStream doubles();

  /**
   * Returns an effectively unlimited stream of pseudorandomly chosen `double` values, where each value is between the specified origin (inclusive) and the specified bound (exclusive).
   * @param randomNumberOrigin the least value that can be produced
   * @param randomNumberBound the upper bound (exclusive) for each value produced
   * @return a stream of pseudorandomly chosen `double` values, each between the specified origin (inclusive) and the specified bound (exclusive)
   * @throws IllegalArgumentException if `randomNumberOrigin` is not finite, or `randomNumberBound` is not finite, or `randomNumberOrigin` is greater than or equal to `randomNumberBound`
   */
  public DoubleStream doubles(double randomNumberOrigin, double randomNumberBound);

  /**
   * Returns a stream producing the given `streamSize` number of pseudorandomly chosen `double` values.
   * @param streamSize the number of values to generate
   * @return a stream of pseudorandomly chosen `double` values
   * @throws IllegalArgumentException if `streamSize` is less than zero
   */
  public DoubleStream doubles(long streamSize);

  /**
   * Returns a stream producing the given `streamSize` number of pseudorandomly chosen `double` values, where each value is between the specified origin (inclusive) and the specified bound (exclusive).
   * @param streamSize the number of values to generate
   * @param randomNumberOrigin the least value that can be produced
   * @param randomNumberBound the upper bound (exclusive) for each value produced
   * @return a stream of pseudorandomly chosen `double` values, each between the specified origin (inclusive) and the specified bound (exclusive)
   * @throws IllegalArgumentException if `streamSize` is less than zero, or `randomNumberOrigin` is not finite, or `randomNumberBound` is not finite, or `randomNumberOrigin` is greater than or equal to `randomNumberBound`
   */
  public DoubleStream doubles(long streamSize, double randomNumberOrigin, double randomNumberBound);

  /**
   * Returns an effectively unlimited stream of pseudorandomly chosen `double` values, where each value is between the specified `left` boundary and the specified `right` boundary.
   * @param left the left boundary
   * @param right the right boundary
   * @param isLeftIncluded whether the `left` boundary is included
   * @param isRightIncluded whether the `right` boundary is included
   * @return a stream of pseudorandomly chosen `double` values, each between `left` and `right`, as specified above.
   * @throws IllegalArgumentException if `left` is not finite, or `right` is not finite, or if the specified interval is empty.
   */
  public DoubleStream equiDoubles(double left, double right, boolean isLeftIncluded, boolean isRightIncluded);

  /**
   * Returns an effectively unlimited stream of pseudorandomly chosen `int` values.
   * @return a stream of pseudorandomly chosen `int` values
   */
  public IntStream ints();

  /**
   * Returns an effectively unlimited stream of pseudorandomly chosen `int` values, where each value is between the specified origin (inclusive) and the specified bound (exclusive).
   * @param randomNumberOrigin the least value that can be produced
   * @param randomNumberBound the upper bound (exclusive) for each value produced
   * @return a stream of pseudorandomly chosen `int` values, each between the specified origin (inclusive) and the specified bound (exclusive)
   * @throws IllegalArgumentException if `randomNumberOrigin` is greater than or equal to `randomNumberBound`
   */
  public IntStream ints(int randomNumberOrigin, int randomNumberBound);

  /**
   * Returns a stream producing the given `streamSize` number of pseudorandomly chosen `int` values.
   * @param streamSize the number of values to generate
   * @return a stream of pseudorandomly chosen `int` values
   * @throws IllegalArgumentException if `streamSize` is less than zero
   */
  public IntStream ints(long streamSize);

  /**
   * Returns a stream producing the given `streamSize` number of pseudorandomly chosen `int` values, where each value is between the specified origin (inclusive) and the specified bound (exclusive).
   * @param streamSize the number of values to generate
   * @param randomNumberOrigin the least value that can be produced
   * @param randomNumberBound the upper bound (exclusive) for each value produced
   * @return a stream of pseudorandomly chosen `int` values, each between the specified origin (inclusive) and the specified bound (exclusive)
   * @throws IllegalArgumentException if `streamSize` is less than zero, or `randomNumberOrigin` is greater than or equal to `randomNumberBound`
   */
  public IntStream ints(long streamSize, int randomNumberOrigin, int randomNumberBound);

  /**
   * Returns an effectively unlimited stream of pseudorandomly chosen `long` values.
   * @return a stream of pseudorandomly chosen `long` values
   */
  public LongStream longs();

  /**
   * Returns an effectively unlimited stream of pseudorandomly chosen `long` values, where each value is between the specified origin (inclusive) and the specified bound (exclusive).
   * @param randomNumberOrigin the least value that can be produced
   * @param randomNumberBound the upper bound (exclusive) for each value produced
   * @return a stream of pseudorandomly chosen `long` values, each between the specified origin (inclusive) and the specified bound (exclusive)
   * @throws IllegalArgumentException if `randomNumberOrigin` is greater than or equal to `randomNumberBound`
   */
  public LongStream longs(long randomNumberOrigin, long randomNumberBound);

  /**
   * Returns a stream producing the given `streamSize` number of pseudorandomly chosen `long` values.
   * @param streamSize the number of values to generate
   * @return a stream of pseudorandomly chosen `long` values
   * @throws IllegalArgumentException if `streamSize` is less than zero
   */
  public LongStream longs(long streamSize);

  /**
   * Returns a stream producing the given `streamSize` number of pseudorandomly chosen `long` values, where each value is between the specified origin (inclusive) and the specified bound (exclusive).
   * @param streamSize the number of values to generate
   * @param randomNumberOrigin the least value that can be produced
   * @param randomNumberBound the upper bound (exclusive) for each value produced
   * @return a stream of pseudorandomly chosen `long` values, each between the specified origin (inclusive) and the specified bound (exclusive)
   * @throws IllegalArgumentException if `streamSize` is less than zero, or `randomNumberOrigin` is greater than or equal to `randomNumberBound`
   */
  public LongStream longs(long streamSize, long randomNumberOrigin, long randomNumberBound);

  /**
   * Returns a pseudorandomly chosen `boolean` value.
   * @return a pseudorandomly chosen `boolean` value
   */
  public boolean nextBoolean();

  /**
   * Fills a user-supplied byte array with generated byte values pseudorandomly chosen uniformly from the range of values between -128 (inclusive) and 127 (inclusive).
   * @param bytes the byte array to fill with pseudorandom bytes
   * @throws NullPointerException if bytes is null
   */
  public void nextBytes(byte[] bytes);

  /**
   * Returns a pseudorandom `float` value between zero (inclusive) and one (exclusive).
   * @return a pseudorandom `float` value between zero (inclusive) and one (exclusive)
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
   * Returns a pseudorandom `double` value between zero (inclusive) and one (exclusive).
   * @return a pseudorandom `double` value between zero (inclusive) and one (exclusive)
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
   * Returns a pseudorandomly chosen `int` value.
   * @return a pseudorandomly chosen `int` value
   */
  public int nextInt();

  /**
   * Returns a pseudorandomly chosen `int` value between zero (inclusive) and the specified bound (exclusive).
   * @param bound the upper bound (exclusive) for the returned value. Must be positive.
   * @return a pseudorandomly chosen `int` value between zero (inclusive) and the bound (exclusive)
   * @throws IllegalArgumentException if `bound` is not positive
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
   * Returns a pseudorandomly chosen `long` value.
   * @return a pseudorandomly chosen `long` value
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
   * Returns a `double` value pseudorandomly chosen from a Gaussian (normal) distribution with a mean and standard deviation specified by the arguments.
   * @param mean the mean of the Gaussian distribution to be drawn from
   * @param stddev the standard deviation (square root of the variance) of the Gaussian distribution to be drawn from
   * @return a `double` value pseudorandomly chosen from the specified Gaussian distribution
   * @throws IllegalArgumentException if `stddev` is negative
   */
  public double nextGaussian(double mean, double stddev);

  /**
   * Returns a nonnegative `double` value pseudorandomly chosen from an exponential distribution whose mean is 1.
   * @return a nonnegative `double` value pseudorandomly chosen from an exponential distribution
   */
  public double nextExponential();
}
