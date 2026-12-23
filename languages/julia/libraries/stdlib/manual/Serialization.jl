using Serialization

"""
Write an arbitrary value to a stream in an opaque format, such that it can be read back by deserialize. The read-back value will be as identical as possible to the original, but note that Ptr values are serialized as all-zero bit patterns (NULL).
"""
serialize(stream::IO, value)::Any

"""
Read a value written by serialize. deserialize assumes the binary data read from stream is correct and has been serialized by a compatible implementation of serialize. deserialize is designed for simplicity and performance, and so does not validate the data read. Malformed data can result in process termination. The caller must ensure the integrity and correctness of data read from stream.
"""
deserialize(stream)::Any

"""
Write an identifying header to the specified serializer. The header consists of 8 bytes as follows:
"""
writeheader(s::AbstractSerializer)::Any
