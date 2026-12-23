"""
Basic statistics module.
"""

class StatisticsError(ValueError):
  """
  Inappropriate argument value (of correct type).
  """

def fmean(data: Iterable[SupportsFloat], weights: Iterable[SupportsFloat] | None=None) -> float:
  """
  Convert data to floats and compute the arithmetic mean.
  """
  ...

def fmean(data: Iterable[SupportsFloat]) -> float:
  """
  Convert data to floats and compute the arithmetic mean.
  """
  ...

def geometric_mean(data: Iterable[SupportsFloat]) -> float:
  """
  Convert data to floats and compute the geometric mean.
  """
  ...

def mean(data: Iterable[_NumberT]) -> _NumberT:
  """
  Return the sample arithmetic mean of data.
  """
  ...

def harmonic_mean(data: Iterable[_NumberT], weights: Iterable[_Number] | None=None) -> _NumberT:
  """
  Return the harmonic mean of data.
  """
  ...

def median(data: Iterable[_NumberT]) -> _NumberT:
  """
  Return the median (middle value) of numeric data.
  """
  ...

def median_low(data: Iterable[SupportsRichComparisonT]) -> SupportsRichComparisonT:
  """
  Return the low median of numeric data.
  """
  ...

def median_high(data: Iterable[SupportsRichComparisonT]) -> SupportsRichComparisonT:
  """
  Return the high median of data.
  """
  ...

def median_grouped(data: Iterable[SupportsFloat], interval: SupportsFloat=1.0) -> float:
  """
  Estimates the median for numeric data binned around the midpoints of consecutive, fixed-width intervals.
  """
  ...

def median_grouped(data: Iterable[_NumberT], interval: _NumberT | float=1) -> _NumberT | float:
  """
  Estimates the median for numeric data binned around the midpoints of consecutive, fixed-width intervals.
  """
  ...

def mode(data: Iterable[_HashableT]) -> _HashableT:
  """
  Return the most common data point from discrete or nominal data.
  """
  ...

def multimode(data: Iterable[_HashableT]) -> list[_HashableT]:
  """
  Return a list of the most frequently occurring values.
  """
  ...

def pstdev(data: Iterable[_NumberT], mu: _NumberT | None=None) -> _NumberT:
  """
  Return the square root of the population variance.
  """
  ...

def pvariance(data: Iterable[_NumberT], mu: _NumberT | None=None) -> _NumberT:
  """
  Return the population variance of ``data``.
  """
  ...

def quantiles(data: Iterable[_NumberT], *, n: int=4, method: Literal['inclusive', 'exclusive']='exclusive') -> list[_NumberT]:
  """
  Divide *data* into *n* continuous intervals with equal probability.
  """
  ...

def stdev(data: Iterable[_NumberT], xbar: _NumberT | None=None) -> _NumberT:
  """
  Return the square root of the sample variance.
  """
  ...

def variance(data: Iterable[_NumberT], xbar: _NumberT | None=None) -> _NumberT:
  """
  Return the sample variance of data.
  """
  ...

class NormalDist:
  """
  Normal distribution of a random variable
  """

  mean: float
  """
  Arithmetic mean of the normal distribution.
  """

  median: float
  """
  Return the median of the normal distribution
  """

  mode: float
  """
  Return the mode of the normal distribution
  """

  stdev: float
  """
  Standard deviation of the normal distribution.
  """

  variance: float
  """
  Square of the standard deviation.
  """

  def from_samples(self, data: Iterable[SupportsFloat]) -> NormalDist:
    """
    Make a normal distribution instance from sample data.
    """
    ...

  def samples(self, n: SupportsIndex, *, seed: _Seed | None=None) -> list[float]:
    """
    Generate *n* samples for a given mean and standard deviation.
    """
    ...

  def pdf(self, x: float) -> float:
    """
    Probability density function. P(x <= X < x+dx) / dx
    """
    ...

  def cdf(self, x: float) -> float:
    """
    Cumulative distribution function. P(X <= x)
    """
    ...

  def inv_cdf(self, p: float) -> float:
    """
    Inverse cumulative distribution function. x : P(X <= x) = p
    """
    ...

  def overlap(self, other: NormalDist) -> float:
    """
    Compute the overlapping coefficient (OVL) between two normal distributions.
    """
    ...

  def quantiles(self, n: int=4) -> list[float]:
    """
    Divide into *n* continuous intervals with equal probability.
    """
    ...

  def zscore(self, x: float) -> float:
    """
    Compute the Standard Score. (x - mean) / stdev
    """
    ...

def correlation(x: Sequence[_Number], y: Sequence[_Number], /, *, method: Literal['linear', 'ranked']='linear') -> float:
  """
  Pearson's correlation coefficient
  """
  ...

def correlation(x: Sequence[_Number], y: Sequence[_Number], /) -> float:
  """
  Pearson's correlation coefficient
  """
  ...

def covariance(x: Sequence[_Number], y: Sequence[_Number], /) -> float:
  """
  Return the sample covariance of two inputs *x* and *y*. Covariance is a measure of the joint variability of two inputs.
  """
  ...

class LinearRegression(NamedTuple):
  """
  Extends `NamedTuple` for linear regression. Returned by `statistics.linear_regression()`.
  """

  slope: float
  """
  Read `value.slope` on a `LinearRegression` instance. The annotated type is `float`.
  """

  intercept: float
  """
  Read `value.intercept` on a `LinearRegression` instance. The annotated type is `float`.
  """

def linear_regression(regressor: _SizedIterable[_Number], dependent_variable: _SizedIterable[_Number], /, *, proportional: bool=False) -> LinearRegression:
  """
  Slope and intercept for simple linear regression.
  """
  ...

def linear_regression(regressor: _SizedIterable[_Number], dependent_variable: _SizedIterable[_Number], /) -> LinearRegression:
  """
  Slope and intercept for simple linear regression.
  """
  ...

def kde(data: Sequence[float], h: float, kernel: _Kernel='normal', *, cumulative: bool=False) -> Callable[[float], float]:
  """
  Kernel Density Estimation: Create a continuous probability density function or cumulative distribution function from discrete samples.
  """
  ...

def kde_random(data: Sequence[float], h: float, kernel: _Kernel='normal', *, seed: _Seed | None=None) -> Callable[[], float]:
  """
  Return a function that makes a random selection from the estimated probability density function created by kde(data, h, kernel).
  """
  ...
