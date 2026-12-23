using Mmap

"""
Create an IO-like object for creating zeroed-out mmapped-memory that is not tied to a file for use in mmap. Used by SharedArray for creating shared memory arrays.
"""
Anonymous(name::AbstractString="", readonly::Bool=false, create::Bool=true)::Any

"""
Create an Array whose values are linked to a file, using memory-mapping. This provides a convenient way of working with data too large to fit in the computer's memory.
"""
mmap(io::Union{IOStream,AbstractString,Mmap.AnonymousMmap}[, type::Type{Array{T,N}}, dims, offset]; grow::Bool=true, shared::Bool=true)::Any

"""
Create an Array whose values are linked to a file, using memory-mapping. This provides a convenient way of working with data too large to fit in the computer's memory.
"""
mmap(type::Type{Array{T,N}}, dims)::Any

"""
Forces synchronization between the in-memory version of a memory-mapped Array or BitArray and the on-disk version.
"""
sync!(array)::Any
