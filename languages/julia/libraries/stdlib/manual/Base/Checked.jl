using Base.Checked

"""
Calculates abs(x), checking for overflow errors where applicable. For example, standard two's complement signed integers (e.g. Int) cannot represent abs(typemin(Int)), thus leading to an overflow.
"""
checked_abs(x)::Any

"""
Calculates -x, checking for overflow errors where applicable. For example, standard two's complement signed integers (e.g. Int) cannot represent -typemin(Int), thus leading to an overflow.
"""
checked_neg(x)::Any

"""
Calculates x+y, checking for overflow errors where applicable.
"""
checked_add(x, y)::Any

"""
Calculates x-y, checking for overflow errors where applicable.
"""
checked_sub(x, y)::Any

"""
Calculates x*y, checking for overflow errors where applicable.
"""
checked_mul(x, y)::Any

"""
Calculates div(x,y), checking for overflow errors where applicable.
"""
checked_div(x, y)::Any

"""
Calculates x%y, checking for overflow errors where applicable.
"""
checked_rem(x, y)::Any

"""
Calculates fld(x,y), checking for overflow errors where applicable.
"""
checked_fld(x, y)::Any

"""
Calculates mod(x,y), checking for overflow errors where applicable.
"""
checked_mod(x, y)::Any

"""
Calculates cld(x,y), checking for overflow errors where applicable.
"""
checked_cld(x, y)::Any

"""
Calculates ^(x,y), checking for overflow errors where applicable.
"""
checked_pow(x, y)::Any

"""
Calculates r = x+y, with the flag f indicating whether overflow has occurred.
"""
add_with_overflow(x, y)::(r, f)

"""
Calculates r = x-y, with the flag f indicating whether overflow has occurred.
"""
sub_with_overflow(x, y)::(r, f)

"""
Calculates r = x*y, with the flag f indicating whether overflow has occurred.
"""
mul_with_overflow(x, y)::(r, f)
