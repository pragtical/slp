using Base.MPFR

"""
Create an arbitrary precision floating point number from x, with precision precision. The rounding argument specifies the direction in which the result should be rounded if the conversion cannot be done exactly. If not provided, these are set by the current global values.
"""
BigFloat(x::Union{Real, AbstractString} [, rounding::RoundingMode=rounding(BigFloat)]; [precision::Integer=precision(BigFloat)])::Any

"""
Change the T arithmetic precision (in the given base) for the duration of f. It is logically equivalent to:
"""
setprecision(f::Function, [T=BigFloat,] precision::Integer; base=2)::Any
