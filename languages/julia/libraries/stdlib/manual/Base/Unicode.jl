using Base.Unicode

"""
Return s with all characters converted to uppercase.
"""
uppercase(s::AbstractString)::Any

"""
Return s with all characters converted to lowercase.
"""
lowercase(s::AbstractString)::Any

"""
Capitalize the first character of each word in s; if strict is true, every other character is converted to lowercase, otherwise they are left unchanged. By default, all non-letters beginning a new grapheme are considered as word separators; a predicate can be passed as the wordsep keyword to determine which characters should be considered as word separators. See also uppercasefirst to capitalize only the first character in s.
"""
titlecase(s::AbstractString; [wordsep::Function], strict::Bool=true)::String

"""
Return s with the first character converted to uppercase (technically "title case" for Unicode). See also titlecase to capitalize the first character of every word in s.
"""
uppercasefirst(s::AbstractString)::String

"""
Return s with the first character converted to lowercase.
"""
lowercasefirst(s::AbstractString)::Any

"""
Give the number of columns needed to print a string.
"""
textwidth(s::AbstractString)::Any

"""
Tests whether a character is a control character. Control characters are the non-printing characters of the Latin-1 subset of Unicode.
"""
iscntrl(c::AbstractChar)::Bool

"""
Tests whether a character is an ASCII decimal digit (0-9).
"""
isdigit(c::AbstractChar)::Bool

"""
Test whether a character is a letter. A character is classified as a letter if it belongs to the Unicode general category Letter, i.e. a character whose category code begins with 'L'.
"""
isletter(c::AbstractChar)::Bool

"""
Tests whether a character is a lowercase letter (according to the Unicode standard's Lowercase derived property).
"""
islowercase(c::AbstractChar)::Bool

"""
Tests whether a character is numeric. A character is classified as numeric if it belongs to the Unicode general category Number, i.e. a character whose category code begins with 'N'.
"""
isnumeric(c::AbstractChar)::Bool

"""
Tests whether a character is printable, including spaces, but not a control character.
"""
isprint(c::AbstractChar)::Bool

"""
Tests whether a character belongs to the Unicode general category Punctuation, i.e. a character whose category code begins with 'P'.
"""
ispunct(c::AbstractChar)::Bool

"""
Tests whether a character is any whitespace character. Includes ASCII characters '\t', '\n', '\v', '\f', '\r', and ' ', Latin-1 character U+0085, and characters in Unicode category Zs.
"""
isspace(c::AbstractChar)::Bool

"""
Tests whether a character is an uppercase letter (according to the Unicode standard's Uppercase derived property).
"""
isuppercase(c::AbstractChar)::Bool

"""
Test whether a character is a valid hexadecimal digit. Note that this does not include x (as in the standard 0x prefix).
"""
isxdigit(c::AbstractChar)::Bool
