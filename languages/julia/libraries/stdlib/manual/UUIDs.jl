using UUIDs

"""
Generates a version 1 (time-based) universally unique identifier (UUID), as specified by RFC 4122. Note that the Node ID is randomly generated (does not identify the host) according to section 4.5 of the RFC.
"""
uuid1([rng::AbstractRNG])::UUID

"""
Generates a version 4 (random or pseudo-random) universally unique identifier (UUID), as specified by RFC 4122.
"""
uuid4([rng::AbstractRNG])::UUID

"""
Generates a version 5 (namespace and domain-based) universally unique identifier (UUID), as specified by RFC 4122.
"""
uuid5(ns::UUID, name::String)::UUID

"""
Inspects the given UUID and returns its version (see RFC 4122).
"""
uuid_version(u::UUID)::Int
