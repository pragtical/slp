using ArgTools

"""
The arg_read function accepts an argument arg that can be any of these:
"""
arg_read(f::Function, arg::ArgRead)::f(arg_io)

"""
The arg_write function accepts an argument arg that can be any of these:
"""
arg_write(f::Function, arg::ArgWrite)::arg

"""
The arg_write function accepts an argument arg that can be any of these:
"""
arg_write(f::Function, arg::Nothing)::tempname()

"""
The arg_isdir function takes arg which must be the path to an existing directory (an error is raised otherwise) and passes that path to f finally returning the result of f(arg). This is definitely the least useful tool offered by ArgTools and mostly exists for symmetry with arg_mkdir and to give consistent error messages.
"""
arg_isdir(f::Function, arg::AbstractString)::f(arg)

"""
The arg_mkdir function takes arg which must either be one of:
"""
arg_mkdir(f::Function, arg::AbstractString)::arg

"""
The arg_mkdir function takes arg which must either be one of:
"""
arg_mkdir(f::Function, arg::Nothing)::mktempdir()

"""
The arg_readers function takes a path to be read and a single-argument do block, which is invoked once for each test reader type that arg_read can handle. If the optional type argument is given then the do block is only invoked for readers that produce arguments of that type.
"""
arg_readers(arg :: AbstractString, [ type = ArgRead ])::Any

"""
The arg_writers function takes a do block, which is invoked once for each test writer type that arg_write can handle with a temporary (non-existent) path and arg which can be converted into various writable argument types which write to path. If the optional type argument is given then the do block is only invoked for writers that produce arguments of that type.
"""
arg_writers([ type = ArgWrite ])::Any
