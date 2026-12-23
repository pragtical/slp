using Base.Multimedia

"""
Display x using the topmost applicable display in the display stack, typically using the richest supported multimedia output for x, with plain-text stdout output as a fallback. The display(d, x) variant attempts to display x on the given display d only, throwing a MethodError if d cannot display objects of this type.
"""
display(x)::Any

"""
Display x using the topmost applicable display in the display stack, typically using the richest supported multimedia output for x, with plain-text stdout output as a fallback. The display(d, x) variant attempts to display x on the given display d only, throwing a MethodError if d cannot display objects of this type.
"""
display(d::AbstractDisplay, x)::Any

"""
Display x using the topmost applicable display in the display stack, typically using the richest supported multimedia output for x, with plain-text stdout output as a fallback. The display(d, x) variant attempts to display x on the given display d only, throwing a MethodError if d cannot display objects of this type.
"""
display(mime, x)::Any

"""
Display x using the topmost applicable display in the display stack, typically using the richest supported multimedia output for x, with plain-text stdout output as a fallback. The display(d, x) variant attempts to display x on the given display d only, throwing a MethodError if d cannot display objects of this type.
"""
display(d::AbstractDisplay, mime, x)::Any

"""
By default, the redisplay functions simply call display. However, some display backends may override redisplay to modify an existing display of x (if any). Using redisplay is also a hint to the backend that x may be redisplayed several times, and the backend may choose to defer the display until (for example) the next interactive prompt.
"""
redisplay(x)::Any

"""
By default, the redisplay functions simply call display. However, some display backends may override redisplay to modify an existing display of x (if any). Using redisplay is also a hint to the backend that x may be redisplayed several times, and the backend may choose to defer the display until (for example) the next interactive prompt.
"""
redisplay(d::AbstractDisplay, x)::Any

"""
By default, the redisplay functions simply call display. However, some display backends may override redisplay to modify an existing display of x (if any). Using redisplay is also a hint to the backend that x may be redisplayed several times, and the backend may choose to defer the display until (for example) the next interactive prompt.
"""
redisplay(mime, x)::Any

"""
By default, the redisplay functions simply call display. However, some display backends may override redisplay to modify an existing display of x (if any). Using redisplay is also a hint to the backend that x may be redisplayed several times, and the backend may choose to defer the display until (for example) the next interactive prompt.
"""
redisplay(d::AbstractDisplay, mime, x)::Any

"""
Return a boolean value indicating whether the given mime type (string) is displayable by any of the displays in the current display stack, or specifically by the display d in the second variant.
"""
displayable(mime)::Bool

"""
Return a boolean value indicating whether the given mime type (string) is displayable by any of the displays in the current display stack, or specifically by the display d in the second variant.
"""
displayable(d::AbstractDisplay, mime)::Bool

"""
Return a boolean value indicating whether or not the object x can be written as the given mime type.
"""
showable(mime, x)::Any

"""
Pushes a new display d on top of the global display-backend stack. Calling display(x) or display(mime, x) will display x on the topmost compatible backend in the stack (i.e., the topmost backend that does not throw a MethodError).
"""
pushdisplay(d::AbstractDisplay)::Any

"""
Pop the topmost backend off of the display-backend stack, or the topmost copy of d in the second variant.
"""
popdisplay()::Any

"""
Pop the topmost backend off of the display-backend stack, or the topmost copy of d in the second variant.
"""
popdisplay(d::AbstractDisplay)::Any

"""
Return a TextDisplay <: AbstractDisplay, which displays any object as the text/plain MIME type (by default), writing the text representation to the given I/O stream. (This is how objects are printed in the Julia REPL.)
"""
TextDisplay(io::IO)::Any

"""
Determine whether a MIME type is text data. MIME types are assumed to be binary data except for a set of types known to be text data (possibly Unicode).
"""
istextmime(m::MIME)::Any
