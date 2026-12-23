using StyledStrings

"""
Create a new face by the name name. So long as no face already exists by this name, default is added to both FACES.default and (a copy of) to FACES.current, with the current value returned.
"""
addface!(name::Symbol => default::Face)::Any

"""
Execute f with FACES.current temporarily modified by zero or more :name => val arguments kv, or kvpair_itr which produces kv-form values.
"""
withfaces(f, kv::Pair...)::Any

"""
Execute f with FACES.current temporarily modified by zero or more :name => val arguments kv, or kvpair_itr which produces kv-form values.
"""
withfaces(f, kvpair_itr)::Any
