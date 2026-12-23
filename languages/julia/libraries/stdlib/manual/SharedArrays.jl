using SharedArrays

"""
Return the actual Array object backing S.
"""
sdata(S::SharedArray)::Any

"""
Return the current worker's index in the list of workers mapping the SharedArray (i.e. in the same list returned by procs(S)), or 0 if the SharedArray is not mapped locally.
"""
indexpids(S::SharedArray)::Any

"""
Return a range describing the "default" indices to be handled by the current process. This range should be interpreted in the sense of linear indexing, i.e., as a sub-range of 1:length(S). In multi-process contexts, returns an empty range in the parent process (or any process for which indexpids returns 0).
"""
localindices(S::SharedArray)::Any
