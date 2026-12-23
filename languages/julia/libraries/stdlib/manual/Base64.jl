using Base64

"""
Return a new write-only I/O stream, which converts any bytes written to it into base64-encoded ASCII bytes written to ostream. Calling close on the Base64EncodePipe stream is necessary to complete the encoding (but does not close ostream).
"""
Base64EncodePipe(ostream)::Any

"""
Given a write-like function writefunc, which takes an I/O stream as its first argument, base64encode(writefunc, args...) calls writefunc to write args... to a base64-encoded string, and returns the string. base64encode(args...) is equivalent to base64encode(write, args...): it converts its arguments into bytes using the standard write functions and returns the base64-encoded string.
"""
base64encode(writefunc, args...; context=nothing)::Any

"""
Given a write-like function writefunc, which takes an I/O stream as its first argument, base64encode(writefunc, args...) calls writefunc to write args... to a base64-encoded string, and returns the string. base64encode(args...) is equivalent to base64encode(write, args...): it converts its arguments into bytes using the standard write functions and returns the base64-encoded string.
"""
base64encode(args...; context=nothing)::Any

"""
Return a new read-only I/O stream, which decodes base64-encoded data read from istream.
"""
Base64DecodePipe(istream)::Any

"""
Decode the base64-encoded string and returns a Vector{UInt8} of the decoded bytes.
"""
base64decode(string)::Any

"""
Return an AbstractString containing the representation of x in the requested mime type. This is similar to repr(mime, x) except that binary data is base64-encoded as an ASCII string.
"""
stringmime(mime, x; context=nothing)::Any
