import std/stats

## Statistical analysis framework for performing basic statistical analysis of data. The data is analysed in a single pass, when it is pushed to a `RunningStat` or `RunningRegress` object.
module stats

  ## Resets `s`.
  proc clear*(s: var RunningStat)

  ## Pushes a value `x` for processing.
  proc push*(s: var RunningStat, x: float)

  ## Pushes a value `x` for processing.
  proc push*(s: var RunningStat, x: int)

  ## Pushes all values of `x` for processing.
  proc push*(s: var RunningStat, x: openArray[float|int])

  ## Computes the current mean of `s`.
  proc mean*(s: RunningStat): float

  ## Computes the current population variance of `s`.
  proc variance*(s: RunningStat): float

  ## Computes the current sample variance of `s`.
  proc varianceS*(s: RunningStat): float

  ## Computes the current population standard deviation of `s`.
  proc standardDeviation*(s: RunningStat): float

  ## Computes the current sample standard deviation of `s`.
  proc standardDeviationS*(s: RunningStat): float

  ## Computes the current population skewness of `s`.
  proc skewness*(s: RunningStat): float

  ## Computes the current sample skewness of `s`.
  proc skewnessS*(s: RunningStat): float

  ## Computes the current population kurtosis of `s`.
  proc kurtosis*(s: RunningStat): float

  ## Computes the current sample kurtosis of `s`.
  proc kurtosisS*(s: RunningStat): float

  ## Computes the mean of `x`.
  proc mean*(x: openArray[T]): float

  ## Computes the population variance of `x`.
  proc variance*(x: openArray[T]): float

  ## Computes the sample variance of `x`.
  proc varianceS*(x: openArray[T]): float

  ## Computes the population standard deviation of `x`.
  proc standardDeviation*(x: openArray[T]): float

  ## Computes the sample standard deviation of `x`.
  proc standardDeviationS*(x: openArray[T]): float

  ## Computes the population skewness of `x`.
  proc skewness*(x: openArray[T]): float

  ## Computes the sample skewness of `x`.
  proc skewnessS*(x: openArray[T]): float

  ## Computes the population kurtosis of `x`.
  proc kurtosis*(x: openArray[T]): float

  ## Computes the sample kurtosis of `x`.
  proc kurtosisS*(x: openArray[T]): float

  ## Resets `r`.
  proc clear*(r: var RunningRegress)

  ## Pushes two values `x` and `y` for processing.
  proc push*(r: var RunningRegress, x, y: float)

  ## Pushes two values `x` and `y` for processing.
  proc push*(r: var RunningRegress, x, y: int)

  ## Pushes two sets of values `x` and `y` for processing.
  proc push*(r: var RunningRegress, x, y: openArray[float|int])

  ## Computes the current slope of `r`.
  proc slope*(r: RunningRegress): float

  ## Computes the current intercept of `r`.
  proc intercept*(r: RunningRegress): float

  ## Computes the current correlation of the two data sets pushed into `r`.
  proc correlation*(r: RunningRegress): float
