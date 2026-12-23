using DelimitedFiles

"""
Read a matrix from the source where each line (separated by eol) gives one row, with elements separated by the given delimiter. The source can be a text file, stream or byte array. Memory mapped files can be used by passing the byte array representation of the mapped segment as source.
"""
readdlm(source, delim::AbstractChar, T::Type, eol::AbstractChar; header=false, skipstart=0, skipblanks=true, use_mmap, quotes=true, dims, comments=false, comment_char='#')::Any

"""
If all data is numeric, the result will be a numeric array. If some elements cannot be parsed as numbers, a heterogeneous array of numbers and strings is returned.
"""
readdlm(source, delim::AbstractChar, eol::AbstractChar; options...)::Any

"""
The end of line delimiter is taken as \n.
"""
readdlm(source, delim::AbstractChar, T::Type; options...)::Any

"""
The end of line delimiter is taken as \n. If all data is numeric, the result will be a numeric array. If some elements cannot be parsed as numbers, a heterogeneous array of numbers and strings is returned.
"""
readdlm(source, delim::AbstractChar; options...)::Any

"""
The columns are assumed to be separated by one or more whitespaces. The end of line delimiter is taken as \n.
"""
readdlm(source, T::Type; options...)::Any

"""
The columns are assumed to be separated by one or more whitespaces. The end of line delimiter is taken as \n. If all data is numeric, the result will be a numeric array. If some elements cannot be parsed as numbers, a heterogeneous array of numbers and strings is returned.
"""
readdlm(source; options...)::Any

"""
Write A (a vector, matrix, or an iterable collection of iterable rows) as text to f (either a filename string or an IO stream) using the given delimiter delim (which defaults to tab, but can be any printable Julia object, typically a Char or AbstractString).
"""
writedlm(f, A, delim='\t'; opts)::Any
