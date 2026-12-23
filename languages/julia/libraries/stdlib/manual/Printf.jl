using Printf

"""
Create a C printf-compatible format object that can be used for formatting values.
"""
Format(format_str)::Any

"""
Apply a printf format object f to provided args and return the formatted string (1st method), or print directly to an io object (2nd method). See @printf for more details on C printf support.
"""
format(f::Printf.Format, args...)::Any

"""
Apply a printf format object f to provided args and return the formatted string (1st method), or print directly to an io object (2nd method). See @printf for more details on C printf support.
"""
format(io::IO, f::Printf.Format, args...)::Any
