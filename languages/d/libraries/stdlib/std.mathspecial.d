import std.mathspecial;
/// Evaluate the gamma function, which extends the factorial via `Γ(n + 1) = n!`.
real gamma(real x);
/// Natural logarithm of the gamma function, $(GAMMA)(x) Returns the base e (2.718...) logarithm of the absolute value of the gamma function of the argument. For reals, logGamma is equivalent to log(fabs(gamma(x))). $(TABLE_SV $(SVH x, logGamma(x) ) $(SV $(NAN), $(NAN) ) $(SV integer <= 0, +$(INFIN) ) $(SV $(PLUSMNINF), +$(INFIN) ) )
real logGamma(real x);
/// Evaluate the logarithmic derivative of the gamma function. `digamma(+0.) == -real.infinity`.
real digamma(real x);

/// Log Minus Digamma function
real logmdigamma(real x);

/// Inverse of the Log Minus Digamma function
real logmdigammaInverse(real x);

/// Regularized incomplete beta function `I, x`(a,b)
real betaIncomplete(real a, real b, real x );
/// Evaluate the complementary incomplete beta function directly to avoid cancellation near the upper tail. `betaIncompleteCompl(0.01L, 1, 0) == 1`.
real betaIncompleteCompl(real a, real b, real x);

/// Inverse of incomplete beta integral
real betaIncompleteInverse(real a, real b, real y );

/// Regularized lower incomplete gamma function P(a,x)
real gammaIncomplete(real a, real x );

/// Inverse regularized upper incomplete gamma function Q`-1`(a,p) with respect to p
real gammaIncompleteComplInverse(real a, real p);
/// Error function The integral is erf(x) = 2/ $(SQRT)($(PI)) $(INTEGRATE 0, x) exp( - $(POWER t, 2)) dt The magnitude of x is limited to about 106.56 for IEEE 80-bit arithmetic; 1 or -1 is returned outside this range.
real erf(real x);

/// Complementary error function
real erfc(real x);

/// Standard normal distribution function.
real normalDistribution(real x);

/// Inverse of Standard normal distribution function
real normalDistributionInverse(real p);
