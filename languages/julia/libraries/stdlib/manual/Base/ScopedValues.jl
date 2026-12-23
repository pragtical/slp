using Base.ScopedValues

"""
Create a container that propagates values across dynamic scopes. Use with to create and enter a new dynamic scope.
"""
ScopedValue(x)::Any

"""
Execute f in a new dynamic scope with var set to val. val will be converted to type T.
"""
with(f, (var::ScopedValue{T} => val)...)::Any

"""
If the scoped value isn't set and doesn't have a default value, return nothing. Otherwise returns Some{T} with the current value.
"""
get(val::ScopedValue{T})::Union{Nothing, Some{T}}

"""
If the scoped value isn't set and doesn't have a default value, return nothing. Otherwise returns Some{T} with the current value.
"""
get(val::LazyScopedValue{T})::Union{Nothing, Some{T}}
