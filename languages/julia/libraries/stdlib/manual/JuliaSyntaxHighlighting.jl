using JuliaSyntaxHighlighting

"""
Apply syntax highlighting to content using JuliaSyntax.
"""
highlight(content::Union{AbstractString, IO}, ast::JuliaSyntax.GreenNode = <parsed content>; syntax_errors::Bool = false)::AnnotatedString{String}

"""
Modify content by applying syntax highlighting using JuliaSyntax.
"""
highlight!(content::Union{AnnotatedString, SubString{AnnotatedString}}, ast::JuliaSyntax.GreenNode = <parsed content>; syntax_errors::Bool = false)::content
