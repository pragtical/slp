using InteractiveUtils

"""
Return a markdown table giving information about public global variables in a module, optionally restricted to those matching pattern.
"""
varinfo(m::Module=Main, pattern::Regex=r""; all=false, imported=false, recursive=false, sortby::Symbol=:name, minsize::Int=0)::Any

"""
Print information about the version of Julia in use. The output is controlled with boolean keyword arguments:
"""
versioninfo(io::IO=stdout; verbose::Bool=false)::Any

"""
Return an array of methods with an argument of type typ.
"""
methodswith(typ[, module or function]; supertypes::Bool=false)::Any

"""
Return a list of immediate subtypes of DataType T. Note that all currently loaded subtypes are included, including those not visible in the current module.
"""
subtypes(T::DataType)::Any

"""
Return a tuple (T, ..., Any) of T and all its supertypes, as determined by successive calls to the supertype function, listed in order of <: and terminated by Any.
"""
supertypes(T::Type)::Any

"""
Edit a file or directory optionally providing a line number to edit the file at. Return to the julia prompt when you quit the editor. The editor can be changed by setting JULIA_EDITOR, VISUAL or EDITOR as an environment variable.
"""
edit(path::AbstractString, line::Integer=0, column::Integer=0)::Any

"""
Edit the definition of a function, optionally specifying a tuple of types to indicate which method to edit. For modules, open the main source file. The module needs to be loaded with using or import first.
"""
edit(function, [types])::Any

"""
Edit the definition of a function, optionally specifying a tuple of types to indicate which method to edit. For modules, open the main source file. The module needs to be loaded with using or import first.
"""
edit(module)::Any

"""
Define a new editor matching pattern that can be used to open a file (possibly at a given line number) using fn.
"""
define_editor(fn, pattern; wait=false)::Any

"""
Show a file using the default pager, optionally providing a starting line number. Returns to the julia prompt when you quit the pager.
"""
less(file::AbstractString, [line::Integer])::Any

"""
Show the definition of a function using the default pager, optionally specifying a tuple of types to indicate which method to see.
"""
less(function, [types])::Any

"""
Prints lowered and type-inferred ASTs for the methods matching the given generic function and type signature to io which defaults to stdout. The ASTs are annotated in such a way as to cause non-concrete types which may be problematic for performance to be emphasized (if color is available, displayed in red). This serves as a warning of potential type instability.
"""
code_warntype([io::IO], f, types; debuginfo=:default)::Any

"""
Prints the LLVM bitcodes generated for running the method matching the given generic function and type signature to io.
"""
code_llvm([io=stdout,], f, types; raw=false, dump_module=false, optimize=true, debuginfo=:default)::Any

"""
Prints the native assembly instructions generated for running the method matching the given generic function and type signature to io.
"""
code_native([io=stdout,], f, types; syntax=:intel, debuginfo=:default, binary=false, dump_module=true, raw=false)::Any

"""
Send a printed form of x to the operating system clipboard ("copy").
"""
clipboard(x)::Any
