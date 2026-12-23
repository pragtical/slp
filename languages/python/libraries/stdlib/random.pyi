"""
Random variable generators.
"""

class Random:
  """
  Random number generator base class used by bound module functions.
  """

  VERSION: ClassVar[int]
  """
  Class attribute. Access it on the class with `random.Random.VERSION`.
  """

  def seed(self, a: int | float | str | bytes | bytearray | None=None, version: int=2) -> None:
    """
    Initialize internal state from a seed.
    """
    ...

  def getstate(self) -> tuple[Any, ...]:
    """
    Return internal state; can be passed to setstate() later.
    """
    ...

  def setstate(self, state: tuple[Any, ...]) -> None:
    """
    Restore internal state from object returned by getstate().
    """
    ...

  def randrange(self, start: int, stop: int | None=None, step: int=1) -> int:
    """
    Choose a random item from range(stop) or range(start, stop[, step]).
    """
    ...

  def randint(self, a: int, b: int) -> int:
    """
    Return random integer in range [a, b], including both end points.
    """
    ...

  def randbytes(self, n: int) -> bytes:
    """
    Generate n random bytes.
    """
    ...

  def choice(self, seq: SupportsLenAndGetItem[_T]) -> _T:
    """
    Choose a random element from a non-empty sequence.
    """
    ...

  def choices(self, population: SupportsLenAndGetItem[_T], weights: Sequence[float | Fraction] | None=None, *, cum_weights: Sequence[float | Fraction] | None=None, k: int=1) -> list[_T]:
    """
    Return a k sized list of population elements chosen with replacement.
    """
    ...

  def shuffle(self, x: MutableSequence[Any]) -> None:
    """
    Shuffle list x in place, and return None.
    """
    ...

  def shuffle(self, x: MutableSequence[Any], random: Callable[[], float] | None=None) -> None:
    """
    Shuffle list x in place, and return None.
    """
    ...

  def sample(self, population: Sequence[_T], k: int, *, counts: Iterable[int] | None=None) -> list[_T]:
    """
    Chooses k unique random elements from a population sequence.
    """
    ...

  def sample(self, population: Sequence[_T] | AbstractSet[_T], k: int, *, counts: Iterable[int] | None=None) -> list[_T]:
    """
    Chooses k unique random elements from a population sequence.
    """
    ...

  def uniform(self, a: float, b: float) -> float:
    """
    Get a random number in the range [a, b) or [a, b] depending on rounding.
    """
    ...

  def triangular(self, low: float=0.0, high: float=1.0, mode: float | None=None) -> float:
    """
    Triangular distribution.
    """
    ...

  def binomialvariate(self, n: int=1, p: float=0.5) -> int:
    """
    Binomial random variable.
    """
    ...

  def betavariate(self, alpha: float, beta: float) -> float:
    """
    Beta distribution.
    """
    ...

  def expovariate(self, lambd: float=1.0) -> float:
    """
    Exponential distribution.
    """
    ...

  def expovariate(self, lambd: float) -> float:
    """
    Exponential distribution.
    """
    ...

  def gammavariate(self, alpha: float, beta: float) -> float:
    """
    Gamma distribution. Not the gamma function!
    """
    ...

  def gauss(self, mu: float=0.0, sigma: float=1.0) -> float:
    """
    Gaussian distribution.
    """
    ...

  def normalvariate(self, mu: float=0.0, sigma: float=1.0) -> float:
    """
    Normal distribution.
    """
    ...

  def gauss(self, mu: float, sigma: float) -> float:
    """
    Gaussian distribution.
    """
    ...

  def normalvariate(self, mu: float, sigma: float) -> float:
    """
    Normal distribution.
    """
    ...

  def lognormvariate(self, mu: float, sigma: float) -> float:
    """
    Log normal distribution.
    """
    ...

  def vonmisesvariate(self, mu: float, kappa: float) -> float:
    """
    Circular data distribution.
    """
    ...

  def paretovariate(self, alpha: float) -> float:
    """
    Pareto distribution. alpha is the shape parameter.
    """
    ...

  def weibullvariate(self, alpha: float, beta: float) -> float:
    """
    Weibull distribution.
    """
    ...

class SystemRandom(Random):
  """
  Alternate random number generator using sources provided by the operating system (such as /dev/urandom on Unix or CryptGenRandom on Windows).
  """

  def getrandbits(self, k: int) -> int:
    """
    getrandbits(k) -> x. Generates an int with k random bits.
    """
    ...

  def getstate(self, *args: Any, **kwds: Any) -> NoReturn:
    """
    Method should not be called for a system random number generator.
    """
    ...

  def setstate(self, *args: Any, **kwds: Any) -> NoReturn:
    """
    Method should not be called for a system random number generator.
    """
    ...

seed: _inst.seed
"""
Declared as `seed = _inst.seed`.
"""

random: _inst.random
"""
Declared as `random = _inst.random`.
"""

uniform: _inst.uniform
"""
Declared as `uniform = _inst.uniform`.
"""

triangular: _inst.triangular
"""
Declared as `triangular = _inst.triangular`.
"""

randint: _inst.randint
"""
Declared as `randint = _inst.randint`.
"""

choice: _inst.choice
"""
Declared as `choice = _inst.choice`.
"""

randrange: _inst.randrange
"""
Declared as `randrange = _inst.randrange`.
"""

sample: _inst.sample
"""
Declared as `sample = _inst.sample`.
"""

shuffle: _inst.shuffle
"""
Declared as `shuffle = _inst.shuffle`.
"""

choices: _inst.choices
"""
Declared as `choices = _inst.choices`.
"""

normalvariate: _inst.normalvariate
"""
Declared as `normalvariate = _inst.normalvariate`.
"""

lognormvariate: _inst.lognormvariate
"""
Declared as `lognormvariate = _inst.lognormvariate`.
"""

expovariate: _inst.expovariate
"""
Declared as `expovariate = _inst.expovariate`.
"""

vonmisesvariate: _inst.vonmisesvariate
"""
Declared as `vonmisesvariate = _inst.vonmisesvariate`.
"""

gammavariate: _inst.gammavariate
"""
Declared as `gammavariate = _inst.gammavariate`.
"""

gauss: _inst.gauss
"""
Declared as `gauss = _inst.gauss`.
"""

binomialvariate: _inst.binomialvariate
"""
Declared as `binomialvariate = _inst.binomialvariate`.
"""

betavariate: _inst.betavariate
"""
Declared as `betavariate = _inst.betavariate`.
"""

paretovariate: _inst.paretovariate
"""
Declared as `paretovariate = _inst.paretovariate`.
"""

weibullvariate: _inst.weibullvariate
"""
Declared as `weibullvariate = _inst.weibullvariate`.
"""

getstate: _inst.getstate
"""
Declared as `getstate = _inst.getstate`.
"""

setstate: _inst.setstate
"""
Declared as `setstate = _inst.setstate`.
"""

getrandbits: _inst.getrandbits
"""
Declared as `getrandbits = _inst.getrandbits`.
"""

randbytes: _inst.randbytes
"""
Declared as `randbytes = _inst.randbytes`.
"""
