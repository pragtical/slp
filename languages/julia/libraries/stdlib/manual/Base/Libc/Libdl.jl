using Base.Libc.Libdl

"""
Load a shared library, returning an opaque handle.
"""
dlopen(libfile::AbstractString [, flags::Integer]; throw_error:Bool = true)::Any

"""
Similar to dlopen, except returns C_NULL instead of raising errors. This method is now deprecated in favor of dlopen(libfile::AbstractString [, flags::Integer]; throw_error=false).
"""
dlopen_e(libfile::AbstractString [, flags::Integer])::Any

"""
Look up a symbol from a shared library handle, return callable function pointer on success.
"""
dlsym(handle, sym; throw_error::Bool = true)::Any

"""
Look up a symbol from a shared library handle, silently return C_NULL on lookup failure. This method is now deprecated in favor of dlsym(handle, sym; throw_error=false).
"""
dlsym_e(handle, sym)::Any

"""
For the very common pattern usage pattern of
"""
dlclose(::Nothing)::Any

"""
Return the paths of dynamic libraries currently loaded in a Vector{String}.
"""
dllist()::Any

"""
Get the full path of the library libname.
"""
dlpath(libname::Union{AbstractString, Symbol})::Any

"""
Searches for the first library in names in the paths in the locations list, DL_LOAD_PATH, or system library paths (in that order) which can successfully be dlopen'd. On success, the return value will be one of the names (potentially prefixed by one of the paths in locations). This string can be assigned to a global const and used as the library name in future ccall's. On failure, it returns the empty string.
"""
find_library(names [, locations])::Any

"""
Represents a lazily-loaded shared library that delays loading itself and its dependencies until first use in a ccall(), @ccall, dlopen(), dlsym(), dlpath(), or cglobal(). This is a thread-safe mechanism for on-demand library initialization.
"""
LazyLibrary(name; flags = <default dlopen flags>, dependencies = LazyLibrary[], on_load_callback = nothing)::Any

"""
Helper type for lazily constructed library paths for use with LazyLibrary. Path pieces are stored unevaluated and joined with joinpath() when the library is first accessed. Arguments must be able to have string() called on them.
"""
LazyLibraryPath(path_pieces...)::Any

"""
Helper type for lazily constructed library paths within the Julia distribution. Constructs paths relative to Julia's private shared library directory.
"""
BundledLazyLibraryPath(subpath)::Any

"""
Dynamically add a dependency that must be loaded before library. Only needed when dependencies cannot be determined at construction time.
"""
add_dependency!(library::LazyLibrary, dependency::LazyLibrary)::Any
