using Base.GMP

"""
Create an arbitrary precision integer. x may be an Int (or anything that can be converted to an Int). The usual mathematical operators are defined for this type, and results are promoted to a BigInt.
"""
BigInt(x)::Any
