using Base.Order

"""
Test whether a is less than b according to the ordering o.
"""
lt(o::Ordering, a, b)::Bool

"""
Construct an Ordering object from the same arguments used by sort!. Elements are first transformed by the function by (which may be identity) and are then compared according to either the function lt or an existing ordering order. lt should be isless or a function that obeys the same rules as the lt parameter of sort!. Finally, the resulting order is reversed if rev=true.
"""
ord(lt, by, rev::Union{Bool, Nothing}, order::Ordering=Forward)::Any

"""
A wrapper which reverses an ordering.
"""
ReverseOrdering(fwd::Ordering=Forward)::Any

"""
Ordering which applies order to elements after they have been transformed by the function by.
"""
By(by, order::Ordering=Forward)::Any

"""
Ordering that calls lt(a, b) to compare elements. lt must obey the same rules as the lt parameter of sort!.
"""
Lt(lt)::Any

"""
Ordering on the indices of data where i is less than j if data[i] is less than data[j] according to order. In the case that data[i] and data[j] are equal, i and j are compared by numeric value.
"""
Perm(order::Ordering, data::AbstractVector)::Any
