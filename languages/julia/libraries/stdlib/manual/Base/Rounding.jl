using Base.Rounding

"""
Get the current floating point rounding mode for type T, controlling the rounding of basic arithmetic functions (+, -, *, / and sqrt) and type conversion.
"""
rounding(T)::Any

"""
Set the rounding mode of floating point type T, controlling the rounding of basic arithmetic functions (+, -, *, / and sqrt) and type conversion. Other numerical functions may give incorrect or invalid values when using rounding modes other than the default RoundNearest.
"""
setrounding(T, mode)::Any

"""
Change the rounding mode of floating point type T for the duration of f. It is logically equivalent to:
"""
setrounding(f::Function, T, mode)::Any

"""
Return false if operations on subnormal floating-point values ("denormals") obey rules for IEEE arithmetic, and true if they might be converted to zeros.
"""
get_zero_subnormals()::Bool

"""
If yes is false, subsequent floating-point operations follow rules for IEEE arithmetic on subnormal values ("denormals"). Otherwise, floating-point operations are permitted (but not required) to convert subnormal inputs or outputs to zero. Returns true unless yes==true but the hardware does not support zeroing of subnormal numbers.
"""
set_zero_subnormals(yes::Bool)::Bool
