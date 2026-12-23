using Base.Docs

"""
Return true if sym in mod has a docstring and false otherwise.
"""
hasdoc(mod::Module, sym::Symbol)::Bool

"""
Return a sorted vector of undocumented symbols in module (that is, lacking docstrings). private=false (the default) returns only identifiers declared with public and/or export, whereas private=true returns all symbols in the module (excluding compiler-generated hidden symbols starting with #).
"""
undocumented_names(mod::Module; private=false)::Any

"""
Search available docstrings for entries containing pattern.
"""
apropos([io::IO=stdout], pattern::Union{AbstractString,Regex})::Any
