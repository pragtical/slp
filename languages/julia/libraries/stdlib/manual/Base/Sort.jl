using Base.Sort

"""
Like sortperm, but accepts a preallocated index vector or array ix with the same axes as A. ix is initialized to contain the values LinearIndices(A).
"""
sortperm!(ix, A; alg::Base.Sort.Algorithm=Base.Sort.DEFAULT_UNSTABLE, lt=isless, by=identity, rev::Bool=false, order::Base.Order.Ordering=Base.Order.Forward, [dims::Integer])::Any

"""
Return the range of indices in v where values are equivalent to x, or an empty range located at the insertion point if v does not contain values equivalent to x. The vector v must be sorted according to the order defined by the keywords. Refer to sort! for the meaning of the keywords and the definition of equivalence. Note that the by function is applied to the searched value x as well as the values in v.
"""
searchsorted(v, x; by=identity, lt=isless, rev=false)::Any

"""
Return the index of the first value in v that is not ordered before x. If all values in v are ordered before x, return lastindex(v) + 1.
"""
searchsortedfirst(v, x; by=identity, lt=isless, rev=false)::Any

"""
Return the index of the last value in v that is not ordered after x. If all values in v are ordered after x, return firstindex(v) - 1.
"""
searchsortedlast(v, x; by=identity, lt=isless, rev=false)::Any

"""
Determine whether a vector v contains any value equivalent to x. The vector v must be sorted according to the order defined by the keywords. Refer to sort! for the meaning of the keywords and the definition of equivalence. Note that the by function is applied to the searched value x as well as the values in v.
"""
insorted(x, v; by=identity, lt=isless, rev=false)::Bool

"""
Mutate the vector v so that the value at index k (or range of adjacent values if k is a range) occurs at the position where it would appear if the array were fully sorted. If k is a single index, that value is returned; if k is a range, an array of values at those indices is returned. Note that partialsort! may not fully sort the input array.
"""
partialsort!(v, k; by=identity, lt=isless, rev=false, order::Base.Order.Ordering=Base.Order.Forward)::Any

"""
Variant of partialsort! that copies v before partially sorting it, thereby returning the same thing as partialsort! but leaving v unmodified.
"""
partialsort(v, k, by=identity, lt=isless, rev=false, order::Base.Order.Ordering=Base.Order.Forward)::Any

"""
Return a partial permutation I of the vector v, so that v[I] returns values of a fully sorted version of v at index k. If k is a range, a vector of indices is returned; if k is an integer, a single index is returned. The order is specified using the same keywords as sort!. The permutation is stable: the indices of equal elements will appear in ascending order.
"""
partialsortperm(v, k; by=identity, lt=isless, rev=false)::Any

"""
Like partialsortperm, but accepts a preallocated index vector ix the same size as v, which is used to store (a permutation of) the indices of v.
"""
partialsortperm!(ix, v, k; by=identity, lt=isless, rev=false)::Any
