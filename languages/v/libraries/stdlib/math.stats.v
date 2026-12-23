// `correlation` computes the Pearson coefficient for paired numeric samples and returns `f64`. Lengths must match; empty or constant input returns NaN. `linear_regression` returns a `LinearRegression[T]` with `f64` coefficients and predictions, including for integer samples. It needs at least two paired samples with distinct x values.
module stats

  // predict returns the fitted value at x as f64.
  pub fn (s LinearRegression) predict(x T) f64

  // cdf returns the cumulative probability P(X <= x).
  pub fn (s NormalDist) cdf(x f64) f64

  // inv_cdf returns the value x with P(X <= x) == p (p must be in (0, 1)).
  // It uses the Acklam inverse-normal approximation followed by one
  // Halley refinement step where its exponential remains finite.
  pub fn (s NormalDist) inv_cdf(p f64) !f64

  // pdf returns the probability density at x.
  pub fn (s NormalDist) pdf(x f64) f64

  // absdev calculates the average distance between each data point and the mean
  // Based on
  // https://en.wikipedia.org/wiki/Average_absolute_deviation
  pub fn absdev(data []T) T

  // absdev_mean calculates the average distance between each data point and the provided mean
  // Based on
  // https://en.wikipedia.org/wiki/Average_absolute_deviation
  pub fn absdev_mean(data []T, mean T) T

  // correlation returns the Pearson correlation coefficient as f64, including
  // for integer samples. Empty or constant input returns NaN; lengths must match.
  pub fn correlation(data1 []T, data2 []T) f64

  // covariance calculates directional association between datasets
  // positive value denotes variables move in same direction and negative denotes variables move in opposite directions
  pub fn covariance(data1 []T, data2 []T) T

  // covariance_mean computes the covariance of a dataset with means provided
  // the recurrence relation
  pub fn covariance_mean(data1 []T, data2 []T, mean1 T, mean2 T) T

  // freq calculates the Measure of Occurrence
  // Frequency of a given number
  // Based on
  // https://www.mathsisfun.com/data/frequency-distribution.html
  pub fn freq(data []T, val T) int

  // geometric_mean calculates the central tendency
  // of the given input array, product(data)**1/data.len
  // Based on
  // https://www.mathsisfun.com/numbers/geometric-mean.html
  pub fn geometric_mean(data []T) T

  // harmonic_mean calculates the reciprocal of the average of reciprocals
  // of the given input array
  // Based on
  // https://www.mathsisfun.com/numbers/harmonic-mean.html
  pub fn harmonic_mean(data []T) T

  // kurtosis calculates the measure of the 'tailedness' of the data by finding mean and standard of deviation
  pub fn kurtosis(data []T) T

  // kurtosis_mean_stddev calculates the measure of the 'tailedness' of the data
  // using the fourth moment the deviations, normalized by the sd
  pub fn kurtosis_mean_stddev(data []T, mean T, sd T) T

  // lag1_autocorrelation_mean calculates the correlation between values that are one time period apart
  // of a dataset, based on the mean
  pub fn lag1_autocorrelation(data []T) T

  // lag1_autocorrelation_mean calculates the correlation between values that are one time period apart
  // of a dataset, using
  // the recurrence relation
  pub fn lag1_autocorrelation_mean(data []T, mean T) T

  // linear_regression fits paired numeric samples by ordinary least squares.
  // Fewer than two samples or identical x values return an error.
  pub fn linear_regression(data1 []T, data2 []T) !LinearRegression[T]

  // max finds the maximum value from the dataset
  pub fn max(data []T) T

  // max_index finds the first index of the maximum value
  pub fn max_index(data []T) int

  // mean calculates the average
  // of the given input array, sum(data)/data.len
  // Based on
  // https://www.mathsisfun.com/data/central-measures.html
  pub fn mean(data []T) T

  // median returns the middlemost value of the given input array ( input array is assumed to be sorted )
  // Based on
  // https://www.mathsisfun.com/data/central-measures.html
  pub fn median(sorted_data []T) T

  // min finds the minimum value from the dataset
  pub fn min(data []T) T

  // min_index finds the first index of the minimum value
  pub fn min_index(data []T) int

  // minmax finds the minimum and maximum value from the dataset
  pub fn minmax(data []T) (T, T)

  // minmax_index finds the first index of the minimum and maximum value
  pub fn minmax_index(data []T) (int, int)

  // mode calculates the highest occurring value of the given input array
  // Based on
  // https://www.mathsisfun.com/data/central-measures.html
  pub fn mode(data []T) T

  // multimode returns every value occurring with the highest frequency, in
  // first-seen order. Values are grouped by equality, not by their string form.
  pub fn multimode(data []T) []T

  // new_normal_dist creates a distribution with finite mean and std >= 0.
  // A zero standard deviation represents a point mass at the mean.
  pub fn new_normal_dist(mean f64, std f64) !NormalDist

  // population_stddev calculates how spread out the dataset is
  // Based on
  // https://www.mathsisfun.com/data/standard-deviation.html
  pub fn population_stddev(data []T) T

  // population_stddev_mean calculates how spread out the dataset is, with the provide mean
  // Based on
  // https://www.mathsisfun.com/data/standard-deviation.html
  pub fn population_stddev_mean(data []T, mean T) T

  // population_variance is the Measure of Dispersion / Spread
  // of the given input array
  // Based on
  // https://www.mathsisfun.com/data/standard-deviation.html
  pub fn population_variance(data []T) T

  // population_variance_mean is the Measure of Dispersion / Spread
  // of the given input array, with the provided mean
  // Based on
  // https://www.mathsisfun.com/data/standard-deviation.html
  pub fn population_variance_mean(data []T, mean T) T

  // quantile calculates quantile points
  // for more reference
  // https://en.wikipedia.org/wiki/Quantile
  pub fn quantile(sorted_data []T, f T) !T

  // quantiles returns n-1 cut points as f64 using inclusive linear interpolation
  // between the ordered samples. Input must be sorted in ascending order.
  pub fn quantiles(sorted_data []T, n int) ![]f64

  // range calculates the difference between the min and max
  // Range ( Maximum - Minimum ) of the given input array
  // Based on
  // https://www.mathsisfun.com/data/range.html
  pub fn range(data []T) T

  // rms, Root Mean Square, calculates the sqrt of the mean of the squares of the given input array
  // Based on
  // https://en.wikipedia.org/wiki/Root_mean_square
  pub fn rms(data []T) T

  // Measure of Dispersion / Spread
  // Sample Standard Deviation of the given input array
  // Based on
  // https://www.mathsisfun.com/data/standard-deviation.html
  pub fn sample_stddev(data []T) T

  // Measure of Dispersion / Spread
  // Sample Standard Deviation of the given input array
  // Based on
  // https://www.mathsisfun.com/data/standard-deviation.html
  pub fn sample_stddev_mean(data []T, mean T) T

  // sample_variance calculates the spread of dataset around the mean
  // Based on
  // https://www.mathsisfun.com/data/standard-deviation.html
  pub fn sample_variance(data []T) T

  // sample_variance calculates the spread of dataset around the provided mean
  // Based on
  // https://www.mathsisfun.com/data/standard-deviation.html
  pub fn sample_variance_mean(data []T, mean T) T

  // skew calculates the mean and standard of deviation to find the skew from the data
  pub fn skew(data []T) T

  // skew_mean_stddev calculates the skewness of data
  pub fn skew_mean_stddev(data []T, mean T, sd T) T

  // tts, Sum of squares, calculates the sum over all squared differences between values and overall mean
  pub fn tss(data []T) T

  // tts_mean, Sum of squares, calculates the sum over all squared differences between values and the provided mean
  pub fn tss_mean(data []T, mean T) T

  // LinearRegression is the least-squares fit of y = intercept + slope * x.
  // Coefficients are f64 even when the input samples are integers.
  pub struct LinearRegression {
  pub:
    // Intercept of `LinearRegression`. Used by `predict()`.
    intercept f64
    // Slope of `LinearRegression`. Used by `predict()`.
    slope f64
  }

  // NormalDist is the normal (Gaussian) distribution with the given mean and
  // standard deviation, the V-idiomatic equivalent of Python's
  // statistics.NormalDist.
  pub struct NormalDist {
  pub:
    // Mean of `NormalDist`. Used by `pdf()` and `cdf()`.
    mean f64
    // Std of `NormalDist`. Used by `pdf()` and `cdf()`.
    std f64
  }
