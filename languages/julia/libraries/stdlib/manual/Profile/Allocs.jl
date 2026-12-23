using Profile.Allocs

"""
Clear all previously profiled allocation information from memory.
"""
clear()::Any

"""
Prints profiling results to io (by default, stdout). If you do not supply a data vector, the internal buffer of accumulated backtraces will be used.
"""
print([io::IO = stdout,] [data::AllocResults = fetch()]; kwargs...)::Any

"""
Retrieve the recorded allocations, and decode them into Julia objects which can be analyzed.
"""
fetch()::Any

"""
Begin recording allocations with the given sample rate A sample rate of 1.0 will record everything; 0.0 will record nothing.
"""
start(sample_rate::Real)::Any

"""
Stop recording allocations.
"""
stop()::Any
