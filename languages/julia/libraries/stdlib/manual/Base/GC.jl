using Base.GC

"""
Perform garbage collection. The argument full determines the kind of collection: a full collection (default) traverses all live objects (i.e. full mark) and should reclaim memory from all unreachable objects. An incremental collection only reclaims memory from young objects which are not reachable.
"""
gc([full=true])::Any

"""
Control whether garbage collection is enabled using a boolean argument (true for enabled, false for disabled). Return previous GC state.
"""
enable(on::Bool)::Any

"""
Inserts a point in the program where garbage collection may run.
"""
safepoint()::Any

"""
When turned on, print statistics about each GC to stderr.
"""
enable_logging(on::Bool)::Any

"""
Return whether GC logging has been enabled via GC.enable_logging.
"""
logging_enabled()::Any
