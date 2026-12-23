"""
Apply a function to corresponding elements of the input collections.
"""
map(f, collections...)::collection

"""
Keep the elements for which the predicate returns true.
"""
filter(f, collection)::collection

"""
Add one or more items to the collection **in place**.
"""
push!(collection, items...)::collection

"""
Remove and return the final element of a vector.
"""
pop!(collection)::Any

"""
Add the elements of another collection to the end of the destination.
"""
append!(collection, collections...)::collection

"""
Materialize the values of an iterator in an array.
"""
collect(iter)::Array

"""
Create an array filled with zeros.
"""
zeros(T, dims...)::Array

"""
Create an array filled with ones.
"""
ones(T, dims...)::Array

"""
Return the dimensions of an array, or the length of a particular dimension.
"""
size(A, dim)::Int

"""
Get an iterator of valid indices for the array.
"""
eachindex(A...)::iterator

"""
Pair successive values with a counter starting at one.
"""
enumerate(iter)::iterator

"""
Join elements into text using a delimiter.
"""
join(io, iterator, delim, last)::Nothing

"""
Split a string at occurrences of the delimiter.
"""
split(str::AbstractString, dlm)::Vector

"""
Convert text to uppercase.
"""
uppercase(s::AbstractString)::String

"""
Convert text to lowercase.
"""
lowercase(s::AbstractString)::String

"""
Parse a string as a value of the specified type.
"""
parse(T, str)::T

"""
Open a stream. The `do` block form closes the stream after the callback.
"""
open(filename::AbstractString, mode::AbstractString)::IOStream

"""
Write the values followed by a newline.
"""
println(xs...)::Nothing

"""
Write values without a trailing newline.
"""
print(xs...)::Nothing

"""
Count the elements of a collection.
"""
length(collection)::Integer

"""
Return the dimensions of an array, or the length of a particular dimension.
"""
size(array)::Tuple

"""
Construct a range from endpoints, step or length.
"""
range(start, stop)::AbstractRange

"""
Materialize the values of an iterator in an array.
"""
collect(iter)::Array

"""
Apply a function to corresponding elements of the input collections.
"""
map(f, collections...)::Array

"""
Add one or more items to the collection **in place**.
"""
push!(collection, items...)::collection
