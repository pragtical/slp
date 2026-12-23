uses Math;

/// Return smallest value in integer array. MinIntvalue returns the smallest value in the Data array.
function MinIntValue(const Data: array of Integer): Integer;

/// Return largest element in integer array. MaxIntValue returns the largest integer out of the Data array.
function MaxIntValue(const Data: array of Integer): Integer;

/// Return smallest of two values. Min returns the smallest of the two values in the a and b arguments. The overloaded variants use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Min(a, b: Integer): Integer;

/// Returns the largest of two values. Max returns the largest of the two values in the a and b arguments. The overloaded routines use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Max(a, b: Integer): Integer;

/// Return smallest of two values. Min returns the smallest of the two values in the a and b arguments. The overloaded variants use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Min(a, b: Cardinal): Cardinal;

/// Returns the largest of two values. Max returns the largest of the two values in the a and b arguments. The overloaded routines use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Max(a, b: Cardinal): Cardinal;

/// Return smallest of two values. Min returns the smallest of the two values in the a and b arguments. The overloaded variants use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Min(a, b: Int64): Int64;

/// Returns the largest of two values. Max returns the largest of the two values in the a and b arguments. The overloaded routines use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Max(a, b: Int64): Int64;

/// Return smallest of two values. Min returns the smallest of the two values in the a and b arguments. The overloaded variants use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Min(a, b: QWord): QWord;

/// Returns the largest of two values. Max returns the largest of the two values in the a and b arguments. The overloaded routines use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Max(a, b: QWord): QWord;

/// Return smallest of two values. Min returns the smallest of the two values in the a and b arguments. The overloaded variants use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Min(a, b: Single): Single;

/// Returns the largest of two values. Max returns the largest of the two values in the a and b arguments. The overloaded routines use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Max(a, b: Single): Single;

/// Return smallest of two values. Min returns the smallest of the two values in the a and b arguments. The overloaded variants use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Min(a, b: Double): Double;

/// Returns the largest of two values. Max returns the largest of the two values in the a and b arguments. The overloaded routines use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Max(a, b: Double): Double;

/// Return smallest of two values. Min returns the smallest of the two values in the a and b arguments. The overloaded variants use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Min(a, b: Extended): Extended;

/// Returns the largest of two values. Max returns the largest of the two values in the a and b arguments. The overloaded routines use the same type for both of the compared arguments. The type for the first argument determines the overloaded function used for the comparison.
function Max(a, b: Extended): Extended;

/// Check whether value is in range.
function InRange(const AValue, AMin, AMax: Integer): Boolean;

/// Check whether value is in range.
function InRange(const AValue, AMin, AMax: Int64): Boolean;

/// Check whether value is in range.
function InRange(const AValue, AMin, AMax: Double): Boolean;

/// Change value so it fits in a specified range.
function EnsureRange(const AValue, AMin, AMax: Integer): Integer;

/// Change value so it fits in a specified range.
function EnsureRange(const AValue, AMin, AMax: Int64): Int64;

/// Change value so it fits in a specified range.
function EnsureRange(const AValue, AMin, AMax: Double): Double;

/// Return DIV and MOD of arguments.
procedure DivMod(Dividend: LongInt; Divisor: Word; var Result, Remainder: Word);

/// Return DIV and MOD of arguments.
procedure DivMod(Dividend: LongInt; Divisor: Word; var Result, Remainder: SmallInt);

/// Return DIV and MOD of arguments.
procedure DivMod(Dividend: DWord; Divisor: DWord; var Result, Remainder: DWord);

/// Return DIV and MOD of arguments.
procedure DivMod(Dividend: LongInt; Divisor: LongInt; var Result, Remainder: LongInt);

/// Return DIV and MOD of arguments.
procedure DivMod(Dividend: QWord; Divisor: QWord; var Result, Remainder: QWord);

/// Return DIV and MOD of arguments.
procedure DivMod(Dividend: Int64; Divisor: Int64; var Result, Remainder: Int64);

/// Floatin point modulo. FMod is the floating-point equivalent of the modulo operation a mod b. It returns the result of
function FMod(const a, b: Single): Single;

/// Floatin point modulo. FMod is the floating-point equivalent of the modulo operation a mod b. It returns the result of
function FMod(const a, b: Double): Double;

/// Floatin point modulo. FMod is the floating-point equivalent of the modulo operation a mod b. It returns the result of
function FMod(const a, b: Extended): Extended;

/// Return sign of argument.
function Sign(const AValue: Integer): TValueSign;

/// Return sign of argument.
function Sign(const AValue: Int64): TValueSign;

/// Return sign of argument.
function Sign(const AValue: Single): TValueSign;

/// Return sign of argument.
function Sign(const AValue: Double): TValueSign;

/// Return sign of argument.
function Sign(const AValue: Extended): TValueSign;

/// Check whether value is zero. IsZero checks whether the float value A is zero, up to a precision of Epsilon. It returns True if Abs(A) is less than Epsilon.
function IsZero(const A: Single; Epsilon: Single): Boolean;

/// Check whether value is zero. IsZero checks whether the float value A is zero, up to a precision of Epsilon. It returns True if Abs(A) is less than Epsilon.
function IsZero(const A: Single): Boolean;

/// Check whether value is zero. IsZero checks whether the float value A is zero, up to a precision of Epsilon. It returns True if Abs(A) is less than Epsilon.
function IsZero(const A: Double; Epsilon: Double): Boolean;

/// Check whether value is zero. IsZero checks whether the float value A is zero, up to a precision of Epsilon. It returns True if Abs(A) is less than Epsilon.
function IsZero(const A: Double): Boolean;

/// Check whether value is zero. IsZero checks whether the float value A is zero, up to a precision of Epsilon. It returns True if Abs(A) is less than Epsilon.
function IsZero(const A: Extended; Epsilon: Extended): Boolean;

/// Check whether value is zero. IsZero checks whether the float value A is zero, up to a precision of Epsilon. It returns True if Abs(A) is less than Epsilon.
function IsZero(const A: Extended): Boolean;

/// Check whether value is Not a Number.
function IsNan(const d : Single): Boolean;

/// Check whether value is Not a Number.
function IsNan(const d : Double): Boolean;

/// Check whether value is Not a Number.
function IsNan(const d : Extended): Boolean;

/// Check whether value is infinite.
function IsInfinite(const d : Single): Boolean;

/// Check whether value is infinite.
function IsInfinite(const d : Double): Boolean;

/// Check whether value is infinite.
function IsInfinite(const d : Extended): Boolean;

/// Check whether 2 float values are the same. SameValue returns True if the floating-point values A and B are the same, i.e. whether the absolute value of their their difference is smaller than Epsilon. If their difference is larger, then False is returned.
function SameValue(const A, B: Extended): Boolean;

/// Check whether 2 float values are the same. SameValue returns True if the floating-point values A and B are the same, i.e. whether the absolute value of their their difference is smaller than Epsilon. If their difference is larger, then False is returned.
function SameValue(const A, B: Double): Boolean;

/// Check whether 2 float values are the same. SameValue returns True if the floating-point values A and B are the same, i.e. whether the absolute value of their their difference is smaller than Epsilon. If their difference is larger, then False is returned.
function SameValue(const A, B: Single): Boolean;

/// Check whether 2 float values are the same. SameValue returns True if the floating-point values A and B are the same, i.e. whether the absolute value of their their difference is smaller than Epsilon. If their difference is larger, then False is returned.
function SameValue(const A, B: Extended; Epsilon: Extended): Boolean;

/// Check whether 2 float values are the same. SameValue returns True if the floating-point values A and B are the same, i.e. whether the absolute value of their their difference is smaller than Epsilon. If their difference is larger, then False is returned.
function SameValue(const A, B: Double; Epsilon: Double): Boolean;

/// Check whether 2 float values are the same. SameValue returns True if the floating-point values A and B are the same, i.e. whether the absolute value of their their difference is smaller than Epsilon. If their difference is larger, then False is returned.
function SameValue(const A, B: Single; Epsilon: Single): Boolean;

/// Round to the specified number of digits.
function RoundTo(const AValue: Double; const Digits: TRoundToRange): Double;

/// Round to the specified number of digits.
function RoundTo(const AVAlue: Extended; const Digits: TRoundToRange): Extended;

/// Round to the specified number of digits.
function RoundTo(const AValue: Single; const Digits: TRoundToRange): Single;

/// Round to the specified number of digits (rounding up if needed).
function SimpleRoundTo(const AValue: Single; const Digits: TRoundToRange = -2): Single;

/// Round to the specified number of digits (rounding up if needed).
function SimpleRoundTo(const AValue: Double; const Digits: TRoundToRange = -2): Double;

/// Round to the specified number of digits (rounding up if needed).
function SimpleRoundTo(const AValue: Extended; const Digits: TRoundToRange = -2): Extended;

/// Convert degree angle to radians angle.
function DegToRad(deg : float): float;

/// Convert radians angle to degrees angle.
function RadToDeg(rad : float): float;

/// Convert grads angle to radians angle.
function GradToRad(grad : float): float;

/// Convert radians angle to grads angle. Radtodeg converts its argument rad (an angle expressed in radians) to an angle in grads.
function RadToGrad(rad : float): float;

/// Convert degree angle to grads angle.
function DegToGrad(deg : float): float;

/// Convert grads angle to degrees angle.
function GradToDeg(grad : float): float;

/// Convert cycle angle to radians angle.
function CycleToRad(const Cycles: Single): Single;

/// Convert cycle angle to radians angle.
function CycleToRad(const Cycles: Double): Double;

/// Convert cycle angle to radians angle.
function CycleToRad(const Cycles: Extended): Extended;

/// Convert radians angle to cycle angle. Radtocycle converts its argument rad (an angle expressed in radians) to an angle in cycles.
function RadToCycle(const Rads: Single): Single;

/// Convert radians angle to cycle angle. Radtocycle converts its argument rad (an angle expressed in radians) to an angle in cycles.
function RadToCycle(const Rads: Double): Double;

/// Convert radians angle to cycle angle. Radtocycle converts its argument rad (an angle expressed in radians) to an angle in cycles.
function RadToCycle(const Rads: Extended): Extended;

/// Normalize an angle measured in degrees.
function DegNormalize(deg : single): single;

/// Normalize an angle measured in degrees.
function DegNormalize(deg : double): double;

/// Normalize an angle measured in degrees.
function DegNormalize(deg : extended): extended;

/// Return tangent.
function Tan(x : float): float;

/// Return cotangent.
function Cotan(x : float): float;

/// Alias for Cotan.
function Cot(x : float): float;

/// Return sine and cosine of argument. Sincos calculates the sine and cosine of the angle theta, and returns the result in sinus and cosinus.
procedure SinCos(theta : single;out sinus,cosinus : single);

/// Return sine and cosine of argument. Sincos calculates the sine and cosine of the angle theta, and returns the result in sinus and cosinus.
procedure SinCos(theta : double;out sinus,cosinus : double);

/// Return sine and cosine of argument. Sincos calculates the sine and cosine of the angle theta, and returns the result in sinus and cosinus.
procedure SinCos(theta : extended;out sinus,cosinus : extended);

/// Calculate secant.
function Secant(x : float): float;

/// Calculate cosecant.
function Cosecant(x : float): float;

/// Alias for secant.
function Sec(x : float): float;

/// Alias for cosecant.
function Csc(x : float): float;

/// Return inverse cosine.
function ArcCos(x : Single): Single;

/// Return inverse cosine.
function ArcCos(x : Double): Double;

/// Return inverse cosine.
function ArcCos(x : Extended): Extended;

/// Return inverse sine.
function ArcSin(x : Single): Single;

/// Return inverse sine.
function ArcSin(x : Double): Double;

/// Return inverse sine.
function ArcSin(x : Extended): Extended;

/// Return arctangent of (y/x).
function ArcTan2(y,x : float): float;

/// Return hyperbolic cosine.
function cosh(x : Single): Single;

/// Return hyperbolic cosine.
function cosh(x : Double): Double;

/// Return hyperbolic cosine.
function cosh(x : Extended): Extended;

/// Return hyperbolic sine.
function sinh(x : Single): Single;

/// Return hyperbolic sine.
function sinh(x : Double): Double;

/// Return hyperbolic sine.
function sinh(x : Extended): Extended;

/// Return hyperbolic tangent.
function tanh(x : Single): Single;

/// Return hyperbolic tangent.
function tanh(x : Double): Double;

/// Return hyperbolic tangent.
function tanh(x : Extended): Extended;

/// Return inverse hyperbolic cosine. arccosh returns the inverse hyperbolic cosine of it's argument x.
function ArcCosH(x : float): float;

/// Return inverse hyperbolic sine. arcsinh returns the inverse hyperbolic sine of it's argument x.
function ArcSinH(x : float): float;

/// Return inverse hyperbolic tangent. arcsinh returns the inverse hyperbolic tangent of it's argument x.
function ArcTanH(x : float): float;

/// Return inverse hyperbolic cosine.
function ArCosH(x : float): float;

/// Return inverse hyperbolic sine.
function ArSinH(x : float): float;

/// Return inverse hyperbolic tangent.
function ArTanH(x : float): float;

/// Return hypotenuse of triangle.
function Hypot(x,y : float): float;

/// Return 10-Based logarithm.
function Log10(x : float): float;

/// Return 2-based logarithm.
function Log2(x : float): float;

/// Return N-based logarithm.
function LogN(n,x : float): float;

/// Return natural logarithm of 1+X.
function LnXP1(x : float): float;

/// Return real power.
function Power(base,exponent : float): float;

/// Return integer power.
function IntPower(base : float;exponent : longint): float;

/// Return the lowest integer number greater than or equal to argument.
function Ceil(x : float): Integer;

/// Round to the nearest bigger int64 value.
function Ceil64(x: float): Int64;

/// Return the largest integer smaller than or equal to argument.
function Floor(x : float): Integer;

/// Round to the nearest smaller int64 value.
function Floor64(x: float): Int64;

/// Return mantissa and exponent.
procedure Frexp(X: single; out Mantissa: single; out Exponent: integer);

/// Return (2 to the power p) times x.
function Ldexp(X: single; p: Integer): single;

/// Return mantissa and exponent.
procedure Frexp(X: double; out Mantissa: double; out Exponent: integer);

/// Return (2 to the power p) times x.
function Ldexp(X: double; p: Integer): double;

/// Return mantissa and exponent.
procedure Frexp(X: extended; out Mantissa: extended; out Exponent: integer);

/// Return (2 to the power p) times x.
function Ldexp(X: extended; p: Integer): extended;

/// Return mean value of array.
function Mean(const data : array of Single): float;

/// Return sum of values. Sum returns the sum of the values in the data array.
function Sum(const data : array of Single): float;

/// Return mean value of array.
function Mean(const data : PSingle; Const N : longint): float;

/// Return sum of values. Sum returns the sum of the values in the data array.
function Sum(const data : PSingle; Const N : Longint): float;

/// Return mean value of array.
function Mean(const data : array of double): float;

/// Return sum of values. Sum returns the sum of the values in the data array.
function Sum(const data : array of double): float;

/// Return mean value of array.
function Mean(const data : PDouble; Const N : longint): float;

/// Return sum of values. Sum returns the sum of the values in the data array.
function Sum(const data : PDouble; Const N : Longint): float;

/// Return mean value of array.
function Mean(const data : array of Extended): float;

/// Return sum of values. Sum returns the sum of the values in the data array.
function Sum(const data : array of Extended): float;

/// Return mean value of array.
function Mean(const data : PExtended; Const N : longint): float;

/// Return sum of values. Sum returns the sum of the values in the data array.
function Sum(const data : PExtended; Const N : Longint): float;

/// Return the sum of an array of integers.
function SumInt(const data : PInt64;Const N : longint): Int64;

/// Return the sum of an array of integers.
function SumInt(const data : array of Int64): Int64;

/// Return mean value of array.
function Mean(const data : PInt64; const N : Longint): Float;

/// Return mean value of array.
function Mean(const data: array of Int64): Float;

/// Return the sum of an array of integers.
function SumInt(const data : PInteger; Const N : longint): Int64;

/// Return the sum of an array of integers.
function SumInt(const data : array of Integer): Int64;

/// Return mean value of array.
function Mean(const data : PInteger; const N : Longint): Float;

/// Return mean value of array.
function Mean(const data: array of Integer): Float;

/// Return sum of squares of values. Sumofsquares returns the sum of the squares of the values in the data array.
function SumOfSquares(const data : array of Single): float;

/// Return sum of squares of values. Sumofsquares returns the sum of the squares of the values in the data array.
function SumOfSquares(const data : PSingle; Const N : Integer): float;

/// Return sum and sum of squares of values. sumsandsquares calculates the sum of the values and the sum of the squares of the values in the data array and returns the results in sum and sumofsquares.
procedure SumsAndSquares(const data : array of Single; var sum,sumofsquares : float);

/// Return sum and sum of squares of values. sumsandsquares calculates the sum of the values and the sum of the squares of the values in the data array and returns the results in sum and sumofsquares.
procedure SumsAndSquares(const data : PSingle; Const N : Integer; var sum,sumofsquares : float);

/// Return sum of squares of values. Sumofsquares returns the sum of the squares of the values in the data array.
function SumOfSquares(const data : array of double): float;

/// Return sum of squares of values. Sumofsquares returns the sum of the squares of the values in the data array.
function SumOfSquares(const data : PDouble; Const N : Integer): float;

/// Return sum and sum of squares of values. sumsandsquares calculates the sum of the values and the sum of the squares of the values in the data array and returns the results in sum and sumofsquares.
procedure SumsAndSquares(const data : array of Double; var sum,sumofsquares : float);

/// Return sum and sum of squares of values. sumsandsquares calculates the sum of the values and the sum of the squares of the values in the data array and returns the results in sum and sumofsquares.
procedure SumsAndSquares(const data : PDouble; Const N : Integer; var sum,sumofsquares : float);

/// Return sum of squares of values. Sumofsquares returns the sum of the squares of the values in the data array.
function SumOfSquares(const data : array of Extended): float;

/// Return sum of squares of values. Sumofsquares returns the sum of the squares of the values in the data array.
function SumOfSquares(const data : PExtended; Const N : Integer): float;

/// Return sum and sum of squares of values. sumsandsquares calculates the sum of the values and the sum of the squares of the values in the data array and returns the results in sum and sumofsquares.
procedure SumsAndSquares(const data : array of Extended; var sum,sumofsquares : float);

/// Return sum and sum of squares of values. sumsandsquares calculates the sum of the values and the sum of the squares of the values in the data array and returns the results in sum and sumofsquares.
procedure SumsAndSquares(const data : PExtended; Const N : Integer; var sum,sumofsquares : float);

/// Return smallest value in array. Minvalue returns the smallest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MinValue(const data : array of Single): Single;

/// Return smallest value in array. Minvalue returns the smallest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MinValue(const data : PSingle; Const N : Integer): Single;

/// Return largest value in array. Maxvalue returns the largest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MaxValue(const data : array of Single): Single;

/// Return largest value in array. Maxvalue returns the largest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MaxValue(const data : PSingle; Const N : Integer): Single;

/// Return smallest value in array. Minvalue returns the smallest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MinValue(const data : array of Double): Double;

/// Return smallest value in array. Minvalue returns the smallest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MinValue(const data : PDouble; Const N : Integer): Double;

/// Return largest value in array. Maxvalue returns the largest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MaxValue(const data : array of Double): Double;

/// Return largest value in array. Maxvalue returns the largest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MaxValue(const data : PDouble; Const N : Integer): Double;

/// Return smallest value in array. Minvalue returns the smallest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MinValue(const data : array of Extended): Extended;

/// Return smallest value in array. Minvalue returns the smallest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MinValue(const data : PExtended; Const N : Integer): Extended;

/// Return largest value in array. Maxvalue returns the largest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MaxValue(const data : array of Extended): Extended;

/// Return largest value in array. Maxvalue returns the largest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MaxValue(const data : PExtended; Const N : Integer): Extended;

/// Return smallest value in array. Minvalue returns the smallest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MinValue(const data : array of integer): Integer;

/// Return smallest value in array. Minvalue returns the smallest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MinValue(const Data : PInteger; Const N : Integer): Integer;

/// Return largest value in array. Maxvalue returns the largest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MaxValue(const data : array of integer): Integer;

/// Return largest value in array. Maxvalue returns the largest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MaxValue(const data : PInteger; Const N : Integer): Integer;

/// Return gaussian distributed random number.
function RandG(mean,stddev : float): float;

/// Return a random number in a range.
function RandomRange(const aFrom, aTo: Integer): Integer;

/// Return a random number in a range.
function RandomRange(const aFrom, aTo: Int64): Int64;

/// Return standard deviation of data. Stddev returns the standard deviation of the values in Data. It returns zero if there is only one value.
function StdDev(const data : array of Single): float;

/// Return standard deviation of data. Stddev returns the standard deviation of the values in Data. It returns zero if there is only one value.
function StdDev(const data : PSingle; Const N : Integer): float;

/// Return mean and standard deviation of array.
procedure MeanAndStdDev(const data : array of Single; var mean,stddev : float);

/// Return mean and standard deviation of array.
procedure MeanAndStdDev(const data : PSingle; Const N : Longint;var mean,stddev : float);

/// Return variance of values. Variance returns the variance of the values in the data array. It returns zero if there is only one value.
function Variance(const data : array of Single): float;

/// Return total variance of values. TotalVariance returns the total variance of the values in the data array. It returns zero if there is only one value.
function TotalVariance(const data : array of Single): float;

/// Return variance of values. Variance returns the variance of the values in the data array. It returns zero if there is only one value.
function Variance(const data : PSingle; Const N : Integer): float;

/// Return total variance of values. TotalVariance returns the total variance of the values in the data array. It returns zero if there is only one value.
function TotalVariance(const data : PSingle; Const N : Integer): float;

/// Return Population standard deviation. Popnstddev returns the square root of the population variance of the values in the Data array. It returns zero if there is only one value.
function PopnStdDev(const data : array of Single): float;

/// Return Population standard deviation. Popnstddev returns the square root of the population variance of the values in the Data array. It returns zero if there is only one value.
function PopnStdDev(const data : PSingle; Const N : Integer): float;

/// Return population variance. Popnvariance the population variance of the values in the Data array. It returns zero if there is only one value.
function PopnVariance(const data : PSingle; Const N : Integer): float;

/// Return population variance. Popnvariance the population variance of the values in the Data array. It returns zero if there is only one value.
function PopnVariance(const data : array of Single): float;

/// Return 4 first moments of distribution.
procedure MomentSkewKurtosis(const data : array of Single; out m1,m2,m3,m4,skew,kurtosis : float);

/// Return 4 first moments of distribution.
procedure MomentSkewKurtosis(const data : PSingle; Const N : Integer; out m1,m2,m3,m4,skew,kurtosis : float);

/// Return Euclidean norm. Norm calculates the Euclidean norm of the array of data. This equals sqrt(sumofsquares(data)).
function Norm(const data : array of Single): float;

/// Return Euclidean norm. Norm calculates the Euclidean norm of the array of data. This equals sqrt(sumofsquares(data)).
function Norm(const data : PSingle; Const N : Integer): float;

/// Return standard deviation of data. Stddev returns the standard deviation of the values in Data. It returns zero if there is only one value.
function StdDev(const data : array of Double): float;

/// Return standard deviation of data. Stddev returns the standard deviation of the values in Data. It returns zero if there is only one value.
function StdDev(const data : PDouble; Const N : Integer): float;

/// Return mean and standard deviation of array.
procedure MeanAndStdDev(const data : array of Double; var mean,stddev : float);

/// Return mean and standard deviation of array.
procedure MeanAndStdDev(const data : PDouble; Const N : Longint;var mean,stddev : float);

/// Return variance of values. Variance returns the variance of the values in the data array. It returns zero if there is only one value.
function Variance(const data : array of Double): float;

/// Return total variance of values. TotalVariance returns the total variance of the values in the data array. It returns zero if there is only one value.
function TotalVariance(const data : array of Double): float;

/// Return variance of values. Variance returns the variance of the values in the data array. It returns zero if there is only one value.
function Variance(const data : PDouble; Const N : Integer): float;

/// Return total variance of values. TotalVariance returns the total variance of the values in the data array. It returns zero if there is only one value.
function TotalVariance(const data : PDouble; Const N : Integer): float;

/// Return Population standard deviation. Popnstddev returns the square root of the population variance of the values in the Data array. It returns zero if there is only one value.
function PopnStdDev(const data : array of Double): float;

/// Return Population standard deviation. Popnstddev returns the square root of the population variance of the values in the Data array. It returns zero if there is only one value.
function PopnStdDev(const data : PDouble; Const N : Integer): float;

/// Return population variance. Popnvariance the population variance of the values in the Data array. It returns zero if there is only one value.
function PopnVariance(const data : PDouble; Const N : Integer): float;

/// Return population variance. Popnvariance the population variance of the values in the Data array. It returns zero if there is only one value.
function PopnVariance(const data : array of Double): float;

/// Return 4 first moments of distribution.
procedure MomentSkewKurtosis(const data : array of Double; out m1,m2,m3,m4,skew,kurtosis : float);

/// Return 4 first moments of distribution.
procedure MomentSkewKurtosis(const data : PDouble; Const N : Integer; out m1,m2,m3,m4,skew,kurtosis : float);

/// Return Euclidean norm. Norm calculates the Euclidean norm of the array of data. This equals sqrt(sumofsquares(data)).
function Norm(const data : array of double): float;

/// Return Euclidean norm. Norm calculates the Euclidean norm of the array of data. This equals sqrt(sumofsquares(data)).
function Norm(const data : PDouble; Const N : Integer): float;

/// Return standard deviation of data. Stddev returns the standard deviation of the values in Data. It returns zero if there is only one value.
function StdDev(const data : array of Extended): float;

/// Return standard deviation of data. Stddev returns the standard deviation of the values in Data. It returns zero if there is only one value.
function StdDev(const data : PExtended; Const N : Integer): float;

/// Return mean and standard deviation of array.
procedure MeanAndStdDev(const data : array of Extended; var mean,stddev : float);

/// Return mean and standard deviation of array.
procedure MeanAndStdDev(const data : PExtended; Const N : Longint;var mean,stddev : float);

/// Return variance of values. Variance returns the variance of the values in the data array. It returns zero if there is only one value.
function Variance(const data : array of Extended): float;

/// Return total variance of values. TotalVariance returns the total variance of the values in the data array. It returns zero if there is only one value.
function TotalVariance(const data : array of Extended): float;

/// Return variance of values. Variance returns the variance of the values in the data array. It returns zero if there is only one value.
function Variance(const data : PExtended; Const N : Integer): float;

/// Return total variance of values. TotalVariance returns the total variance of the values in the data array. It returns zero if there is only one value.
function TotalVariance(const data : PExtended; Const N : Integer): float;

/// Return Population standard deviation. Popnstddev returns the square root of the population variance of the values in the Data array. It returns zero if there is only one value.
function PopnStdDev(const data : array of Extended): float;

/// Return Population standard deviation. Popnstddev returns the square root of the population variance of the values in the Data array. It returns zero if there is only one value.
function PopnStdDev(const data : PExtended; Const N : Integer): float;

/// Return population variance. Popnvariance the population variance of the values in the Data array. It returns zero if there is only one value.
function PopnVariance(const data : PExtended; Const N : Integer): float;

/// Return population variance. Popnvariance the population variance of the values in the Data array. It returns zero if there is only one value.
function PopnVariance(const data : array of Extended): float;

/// Return 4 first moments of distribution.
procedure MomentSkewKurtosis(const data : array of Extended; out m1,m2,m3,m4,skew,kurtosis : float);

/// Return 4 first moments of distribution.
procedure MomentSkewKurtosis(const data : PExtended; Const N : Integer; out m1,m2,m3,m4,skew,kurtosis : float);

/// Return Euclidean norm. Norm calculates the Euclidean norm of the array of data. This equals sqrt(sumofsquares(data)).
function Norm(const data : array of Extended): float;

/// Return Euclidean norm. Norm calculates the Euclidean norm of the array of data. This equals sqrt(sumofsquares(data)).
function Norm(const data : PExtended; Const N : Integer): float;

/// Calculate the future value of an investment. FutureValue calculates the future value of an investment (FV) in the cash flow formula (see ) The function result is the future value of an investment of APresentValue (PV), where APayment (PMT) is invested for NPeriods (n) at the rate of ARate (q) per period.
function FutureValue(ARate: Float; NPeriods: Integer; APayment, APresentValue: Float; APaymentTime: TPaymentTime): Float;

/// Calculate the interest rate value of an investment. InterestRate calculates the future value of an investment (q) in the cash flow formula (see ). The function result is the interest rate value in case of a future value AFutureValue for an investment of a start value APresentValue (PV), where APayment (PMT) is invested for NPeriods (n).
function InterestRate(NPeriods: Integer; APayment, APresentValue, AFutureValue: Float; APaymentTime: TPaymentTime): Float;

/// Calculate the number of periods for an investment.
function NumberOfPeriods(ARate, APayment, APresentValue, AFutureValue: Float; APaymentTime: TPaymentTime): Float;

/// Calculate the payment for an investment.
function Payment(ARate: Float; NPeriods: Integer; APresentValue, AFutureValue: Float; APaymentTime: TPaymentTime): Float;

/// Calculate the present value given the future value of an investment. PresentValue calculates the present (start) value of an investment (PV) in the cash flow formula (see ) The function result is the start value of an investment, when the future value is AFutureValue (FV) and APayment (PMT) is invested for NPeriods (n) at the rate of ARate (q) per period.
function PresentValue(ARate: Float; NPeriods: Integer; APayment, AFutureValue: Float; APaymentTime: TPaymentTime): Float;

/// Return one of two values, depending on a boolean condition. ifthen returns iftrue if val is True, and iffalse if val is False.
function IfThen(val:boolean;const iftrue:integer; const iffalse:integer= 0): integer;

/// Return one of two values, depending on a boolean condition. ifthen returns iftrue if val is True, and iffalse if val is False.
function IfThen(val:boolean;const iftrue:int64 ; const iffalse:int64 = 0): int64;

/// Return one of two values, depending on a boolean condition. ifthen returns iftrue if val is True, and iffalse if val is False.
function IfThen(val:boolean;const iftrue:double ; const iffalse:double =0.0): double;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue( const A, B : Integer): TValueRelationship;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue( const A, B : Int64): TValueRelationship;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue( const A, B : QWord): TValueRelationship;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue(const A, B: Currency): TValueRelationship;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue( const A, B : Single; delta : Single = 0.0 ): TValueRelationship;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue( const A, B : Double; delta : Double = 0.0): TValueRelationship;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue( const A, B : Extended; delta : Extended = 0.0 ): TValueRelationship;

/// Return a random element of an array of numbers.
function RandomFrom(const AValues: array of Single): Single;

/// Return a random element of an array of numbers.
function RandomFrom(const AValues: array of Double): Double;

/// Return a random element of an array of numbers.
function RandomFrom(const AValues: array of Extended): Extended;

/// Return a random element of an array of numbers.
function RandomFrom(const AValues: array of Integer): Integer;

/// Return a random element of an array of numbers.
function RandomFrom(const AValues: array of Int64): Int64;

/// Return the Floating Point Unit rounding mode.
function GetRoundMode(): TFPURoundingMode;

/// Set the Floating Point Unit rounding mode. SetRoundMode sets the floating point unit rounding mode. It also returns the previous rounding mode.
function SetRoundMode(const RoundMode: TFPURoundingMode): TFPURoundingMode;

/// Return the Floating Point Unit precision mode.
function GetPrecisionMode(): TFPUPrecisionMode;

/// Set the Floating Point Unit precision mode.
function SetPrecisionMode(const Precision: TFPUPrecisionMode): TFPUPrecisionMode;

/// Get the Floating Point Unit exception mask.
function GetExceptionMask(): TFPUExceptionMask;

/// Set the Floating Point Unit exception mask.
function SetExceptionMask(const Mask: TFPUExceptionMask): TFPUExceptionMask;

/// Clear Floating Point Unit exceptions.
procedure ClearExceptions(RaisePending: Boolean = true; ExceptionFlags: TArithmeticExceptions = DefaultExceptionFlags);

/// Clear Floating Point Unit exceptions.
procedure ClearExceptions(RaisePending: Boolean; ExceptionFlags: TArithmeticExceptions);

/// Return sum of values. Sum returns the sum of the values in the data array.
function sum(const data : PSingle;Const N : longint): float;

/// Return sum of values. Sum returns the sum of the values in the data array.
function sum(const data : PDouble;Const N : longint): float;

/// Return sum of values. Sum returns the sum of the values in the data array.
function sum(const data : PExtended;Const N : longint): float;

/// Return mean and standard deviation of array.
procedure meanandstddev();

/// Return 4 first moments of distribution.
procedure momentskewkurtosis( const data: pSingle; Const N: integer; out m1: float; out m2: float; out m3: float; out m4: float; out skew: float; out kurtosis: float );

/// Return 4 first moments of distribution.
procedure momentskewkurtosis( const data: pdouble; Const N: integer; out m1: float; out m2: float; out m3: float; out m4: float; out skew: float; out kurtosis: float );

/// Return total variance of values. TotalVariance returns the total variance of the values in the data array. It returns zero if there is only one value.
function totalvariance(const data : PExtended;Const N : Integer): float;

/// Return 4 first moments of distribution.
procedure momentskewkurtosis( const data: pExtended; Const N: Integer; out m1: float; out m2: float; out m3: float; out m4: float; out skew: float; out kurtosis: float );

/// Return smallest value in array. Minvalue returns the smallest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MinValue(const Data: array of Integer): Integer;

/// Return smallest value in array. Minvalue returns the smallest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MinValue(const Data: PInteger; Const N : Integer): Integer;

/// Return largest value in array. Maxvalue returns the largest value in the data array with integer or float values. The return value has the same type as the elements of the array.
function MaxValue(const Data: array of Integer): Integer;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue(const A, B : Integer): TValueRelationship;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue(const A, B: Int64): TValueRelationship;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue(const A, B: QWord): TValueRelationship;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue(const A, B: Single; delta: Single = 0.0): TValueRelationship;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue(const A, B: Double; delta: Double = 0.0): TValueRelationship;

/// Compare 2 values. CompareValue compares 2 integer or floating point values A and B and returns one of the following values:
function CompareValue(const A, B: Extended; delta: Extended = 0.0): TValueRelationship;
