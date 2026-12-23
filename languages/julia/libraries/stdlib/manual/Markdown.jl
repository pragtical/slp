using Markdown

"""
Parse the content of stream as Julia-flavored Markdown text and return the corresponding MD object.
"""
parse(stream::IO)::MD

"""
Output the contents of the Markdown object md in HTML format, either writing to an (optional) io stream or returning a string.
"""
html([io::IO], md)::Any

"""
Output the contents of the Markdown object md in LaTeX format, either writing to an (optional) io stream or returning a string.
"""
latex([io::IO], md)::Any
