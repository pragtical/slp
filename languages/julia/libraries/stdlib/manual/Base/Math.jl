using Base.Math

"""
Compute the remainder of x after integer division by 2π, with the quotient rounded according to the rounding mode r. In other words, the quantity
"""
rem2pi(x, r::RoundingMode)::Any

"""
Modulus after division by 2π, returning in the range $[0,2π)$.
"""
mod2pi(x)::Any

"""
Simultaneously compute the sine and cosine of x, where x is in radians, returning a tuple (sine, cosine).
"""
sincos(x::T)::Tuple{float(T),float(T)}

"""
Compute sine of x, where x is in degrees. If x is a matrix, x needs to be a square matrix.
"""
sind(x::T)::float(T)

"""
Compute cosine of x, where x is in degrees. If x is a matrix, x needs to be a square matrix.
"""
cosd(x::T)::float(T)

"""
Compute tangent of x, where x is in degrees. If x is a matrix, x needs to be a square matrix.
"""
tand(x::T)::float(T)

"""
Simultaneously compute the sine and cosine of x, where x is in degrees, returning a tuple (sine, cosine).
"""
sincosd(x::T)::Tuple{float(T),float(T)}

"""
Compute $\sin(\pi x)$ more accurately than sin(pi*x), especially for large x.
"""
sinpi(x::T)::float(T)

"""
Compute $\cos(\pi x)$ more accurately than cos(pi*x), especially for large x.
"""
cospi(x::T)::float(T)

"""
Compute $\tan(\pi x)$ more accurately than tan(pi*x), especially for large x.
"""
tanpi(x::T)::float(T)

"""
Simultaneously compute sinpi(x) and cospi(x) (the sine and cosine of π*x, where x is in radians), returning a tuple (sine, cosine).
"""
sincospi(x::T)::Tuple{float(T),float(T)}

"""
Compute the inverse sine of x, where the output is in degrees. If x is a matrix, x needs to be a square matrix.
"""
asind(x)::Any

"""
Compute the inverse cosine of x, where the output is in degrees. If x is a matrix, x needs to be a square matrix.
"""
acosd(x)::Any

"""
Compute the inverse tangent of y or y/x, respectively, where the output is in degrees.
"""
atand(y::T)::float(T)

"""
Compute the inverse tangent of y or y/x, respectively, where the output is in degrees.
"""
atand(y::T, x::S)::promote_type(T,S)

"""
Compute the inverse tangent of y or y/x, respectively, where the output is in degrees.
"""
atand(y::AbstractMatrix{T})::AbstractMatrix{Complex{float(T)}}

"""
Compute the secant of x, where x is in radians.
"""
sec(x::T)::float(T)

"""
Compute the cosecant of x, where x is in radians.
"""
csc(x::T)::float(T)

"""
Compute the cotangent of x, where x is in radians.
"""
cot(x::T)::float(T)

"""
Compute the secant of x, where x is in degrees.
"""
secd(x::T)::float(T)

"""
Compute the cosecant of x, where x is in degrees.
"""
cscd(x::T)::float(T)

"""
Compute the cotangent of x, where x is in degrees.
"""
cotd(x::T)::float(T)

"""
Compute the inverse secant of x, where the output is in radians.
"""
asec(x::T)::float(T)

"""
Compute the inverse cosecant of x, where the output is in radians.
"""
acsc(x::T)::float(T)

"""
Compute the inverse cotangent of x, where the output is in radians.
"""
acot(x::T)::float(T)

"""
Compute the inverse secant of x, where the output is in degrees. If x is a matrix, x needs to be a square matrix.
"""
asecd(x)::Any

"""
Compute the inverse cosecant of x, where the output is in degrees. If x is a matrix, x needs to be a square matrix.
"""
acscd(x)::Any

"""
Compute the inverse cotangent of x, where the output is in degrees. If x is a matrix, x needs to be a square matrix.
"""
acotd(x)::Any

"""
Compute the hyperbolic secant of x.
"""
sech(x::T)::float(T)

"""
Compute the hyperbolic cosecant of x.
"""
csch(x::T)::float(T)

"""
Compute the hyperbolic cotangent of x.
"""
coth(x::T)::float(T)

"""
Compute the inverse hyperbolic secant of x.
"""
asech(x::T)::float(T)

"""
Compute the inverse hyperbolic cosecant of x.
"""
acsch(x::T)::float(T)

"""
Compute the inverse hyperbolic cotangent of x.
"""
acoth(x::T)::float(T)

"""
Compute normalized sinc function $\operatorname{sinc}(x) = \sin(\pi x) / (\pi x)$ if $x \neq 0$, and $1$ if $x = 0$.
"""
sinc(x::T)::float(T)

"""
Compute $\cos(\pi x) / x - \sin(\pi x) / (\pi x^2)$ if $x \neq 0$, and $0$ if $x = 0$. This is the derivative of sinc(x).
"""
cosc(x::T)::float(T)

"""
Convert x from degrees to radians.
"""
deg2rad(x)::Any

"""
Convert x from radians to degrees.
"""
rad2deg(x)::Any

"""
Compute the hypotenuse $\sqrt{|x|^2+|y|^2}$ avoiding overflow and underflow.
"""
hypot(x, y)::Any

"""
Return (x,exp) such that x has a magnitude in the interval $[1/2, 1)$ or 0, and val is equal to $x \times 2^{exp}$.
"""
frexp(val)::Any

"""
Compute $x \times 2^n$.
"""
ldexp(x, n)::Any

"""
Return a tuple (fpart, ipart) of the fractional and integral parts of a number. Both parts have the same sign as the argument.
"""
modf(x)::Any

"""
Return the cube root of x, i.e. $x^{1/3}$. Negative values are accepted (returning the negative real root when $x < 0$).
"""
cbrt(x::Real)::Any

"""
Return the fourth root of x by applying sqrt twice successively.
"""
fourthroot(x)::Any

"""
Evaluate the polynomial $\sum_k x^{k-1} p[k]$ for the coefficients p[1], p[2], ...; that is, the coefficients are given in ascending order by power of x. Loops are unrolled at compile time if the number of coefficients is statically known, i.e. when p is a Tuple. This function generates efficient code using Horner's method if x is real, or using a Goertzel-like [DK62] algorithm if x is complex.
"""
evalpoly(x, p)::Any

"""
Extract the significand (a.k.a. mantissa) of a floating-point number. If x is a non-zero finite number, then the result will be a number of the same type and sign as x, and whose absolute value is on the interval $[1,2)$. Otherwise x is returned.
"""
significand(x)::Any

"""
Return the largest integer y such that 2^y ≤ abs(x). For a normalized floating-point number x, this corresponds to the exponent of x.
"""
exponent(x::Real)::Int

"""
Computes the real-valued cube root of a real-valued matrix A. If T = cbrt(A), then we have T*T*T ≈ A, see example given below.
"""
cbrt(A::AbstractMatrix{<:Real})::Any

"""
Compute the matrix sine and cosine of a square matrix A.
"""
sincos(A::AbstractMatrix)::Any

"""
Compute the matrix secant of a square matrix A.
"""
sec(A::AbstractMatrix)::Any

"""
Compute the matrix cosecant of a square matrix A.
"""
csc(A::AbstractMatrix)::Any

"""
Compute the matrix cotangent of a square matrix A.
"""
cot(A::AbstractMatrix)::Any

"""
Compute the matrix hyperbolic secant of square matrix A.
"""
sech(A::AbstractMatrix)::Any

"""
Compute the matrix hyperbolic cosecant of square matrix A.
"""
csch(A::AbstractMatrix)::Any

"""
Compute the matrix hyperbolic cotangent of square matrix A.
"""
coth(A::AbstractMatrix)::Any

"""
Compute the inverse matrix secant of A.
"""
asec(A::AbstractMatrix)::Any

"""
Compute the inverse matrix cosecant of A.
"""
acsc(A::AbstractMatrix)::Any

"""
Compute the inverse matrix cotangent of A.
"""
acot(A::AbstractMatrix)::Any

"""
Compute the inverse matrix hyperbolic secant of A.
"""
asech(A::AbstractMatrix)::Any

"""
Compute the inverse matrix hyperbolic cosecant of A.
"""
acsch(A::AbstractMatrix)::Any

"""
Compute the inverse matrix hyperbolic cotangent of A.
"""
acoth(A::AbstractMatrix)::Any
