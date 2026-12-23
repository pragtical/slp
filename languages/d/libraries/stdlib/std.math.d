import std.math;
/// Return the value that lies halfway between x and y on the IEEE number line. Formally, the result is the arithmetic mean of the binary significands of x and y, multiplied by the geometric mean of the binary exponents of x and y. x and y must have the same sign, and must not be NaN. Note: this function is useful for ensuring O(log n) behaviour in algorithms involving a 'binary chop'. `ieeeMean(1.0L,4.0L)==2L`.
T ieeeMean(T)(const T x, const T y);
