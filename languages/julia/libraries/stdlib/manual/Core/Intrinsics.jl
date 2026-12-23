using Core.Intrinsics

"""
Obtain a pointer to a global variable in a C-exported shared library, specified exactly as in ccall. Returns a Ptr{Type}, defaulting to Ptr{Cvoid} if no Type argument is supplied. The values can be read or written by unsafe_load or unsafe_store!, respectively.
"""
cglobal((symbol, library) [, type=Cvoid])::Any

"""
Call the LLVM code provided in the first argument. There are several ways to specify this first argument:
"""
llvmcall(fun_ir::String, returntype, Tuple{argtype1, ...}, argvalue1, ...)::Any

"""
Call the LLVM code provided in the first argument. There are several ways to specify this first argument:
"""
llvmcall((mod_ir::String, entry_fn::String), returntype, Tuple{argtype1, ...}, argvalue1, ...)::Any

"""
Call the LLVM code provided in the first argument. There are several ways to specify this first argument:
"""
llvmcall((mod_bc::Vector{UInt8}, entry_fn::String), returntype, Tuple{argtype1, ...}, argvalue1, ...)::Any
