using TOML

"""
Parse the string or stream x, and return the resulting table (dictionary). Throw a ParserError upon failure.
"""
parse(x::Union{AbstractString, IO})::Any

"""
Parse the string or stream x, and return the resulting table (dictionary). Throw a ParserError upon failure.
"""
parse(p::Parser, x::Union{AbstractString, IO})::Any

"""
Parse file f and return the resulting table (dictionary). Throw a ParserError upon failure.
"""
parsefile(f::AbstractString)::Any

"""
Parse file f and return the resulting table (dictionary). Throw a ParserError upon failure.
"""
parsefile(p::Parser, f::AbstractString)::Any

"""
Parse the string or stream x, and return the resulting table (dictionary). Return a ParserError upon failure.
"""
tryparse(x::Union{AbstractString, IO})::Any

"""
Parse the string or stream x, and return the resulting table (dictionary). Return a ParserError upon failure.
"""
tryparse(p::Parser, x::Union{AbstractString, IO})::Any

"""
Parse file f and return the resulting table (dictionary). Return a ParserError upon failure.
"""
tryparsefile(f::AbstractString)::Any

"""
Parse file f and return the resulting table (dictionary). Return a ParserError upon failure.
"""
tryparsefile(p::Parser, f::AbstractString)::Any

"""
Write data as TOML syntax to the stream io. If the keyword argument sorted is set to true, sort tables according to the function given by the keyword argument by. If the keyword argument inline_tables is given, it should be a set of tables that should be printed "inline".
"""
print([to_toml::Function], io::IO [=stdout], data::AbstractDict; sorted=false, by=identity, inline_tables::IdSet{<:AbstractDict})::Any

"""
Constructor for a TOML Parser. Note that in most cases one does not need to explicitly create a Parser but instead one directly uses TOML.parsefile or TOML.parse. Using an explicit parser will however reuse some internal data structures which can be beneficial for performance if a larger number of small files are parsed.
"""
Parser()::Any
