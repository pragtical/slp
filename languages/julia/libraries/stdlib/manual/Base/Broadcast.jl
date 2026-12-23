using Base.Broadcast

"""
Broadcast the function f over the arrays, tuples, collections, Refs and/or scalars As.
"""
broadcast(f, As...)::Any

"""
Like broadcast, but store the result of broadcast(f, As...) in the dest array. Note that dest is only used to store the result, and does not supply arguments to f unless it is also listed in the As, as in broadcast!(f, A, A, B) to perform A[:] = broadcast(f, A, B).
"""
broadcast!(f, dest, As...)::Any

"""
Return either x or an object like x such that it supports axes, indexing, and its type supports ndims.
"""
broadcastable(x)::Any

"""
Determine the result axes for broadcasting across all values in As.
"""
combine_axes(As...)::Tuple

"""
Decides which BroadcastStyle to use for any number of value arguments. Uses BroadcastStyle to get the style for each argument, and uses result_style to combine styles.
"""
combine_styles(cs...)::BroadcastStyle

"""
Takes one or two BroadcastStyles and combines them using BroadcastStyle to determine a common BroadcastStyle.
"""
result_style(s1::BroadcastStyle[, s2::BroadcastStyle])::BroadcastStyle
