using Statistics

"""
Compute the sample standard deviation of collection itr.
"""
std(itr; corrected::Bool=true, mean=nothing[, dims])::Any

"""
Compute the sample standard deviation of collection itr, with known mean(s) mean.
"""
stdm(itr, mean; corrected::Bool=true[, dims])::Any

"""
Compute the sample variance of collection itr.
"""
var(itr; corrected::Bool=true, mean=nothing[, dims])::Any

"""
Compute the sample variance of collection itr, with known mean(s) mean.
"""
varm(itr, mean; dims, corrected::Bool=true)::Any

"""
Return the number one.
"""
cor(x::AbstractVector)::Any

"""
Compute the variance of the vector x. If corrected is true (the default) then the sum is scaled with n-1, whereas the sum is scaled with n if corrected is false where n = length(x).
"""
cov(x::AbstractVector; corrected::Bool=true)::Any

"""
Compute the mean of v over the singleton dimensions of r, and write results to r. Note that the target must not alias with the source.
"""
mean!(r, v)::Any

"""
Compute the mean of all elements in a collection.
"""
mean(itr)::Any

"""
Like median, but may overwrite the input vector.
"""
median!(v)::Any

"""
Compute the median of all elements in a collection. For an even number of elements no exact median element exists, so the result is equivalent to calculating mean of two median elements.
"""
median(itr)::Any

"""
Compute the middle of a scalar value, which is equivalent to x itself, but of the type of middle(x, x) for consistency.
"""
middle(x)::Any

"""
Compute the quantile(s) of a vector v at a specified probability or vector or tuple of probabilities p on the interval [0,1]. If p is a vector, an optional output array q may also be specified. (If not provided, a new output array is created.) The keyword argument sorted indicates whether v can be assumed to be sorted; if false (the default), then the elements of v will be partially sorted in-place.
"""
quantile!([q::AbstractArray, ] v::AbstractVector, p; sorted=false, alpha::Real=1.0, beta::Real=alpha)::Any

"""
Compute the quantile(s) of a collection itr at a specified probability or vector or tuple of probabilities p on the interval [0,1]. The keyword argument sorted indicates whether itr can be assumed to be sorted.
"""
quantile(itr, p; sorted=false, alpha::Real=1.0, beta::Real=alpha)::Any
