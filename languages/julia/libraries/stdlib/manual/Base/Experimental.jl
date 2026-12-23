using Base.Experimental

"""
Register a "hinting" function handler(io, exception) that can suggest potential ways for users to circumvent errors. handler should examine exception to see whether the conditions appropriate for a hint are met, and if so generate output to io. Packages should call register_error_hint from within their __init__ function.
"""
register_error_hint(handler, exceptiontype)::Any

"""
Invoke all handlers from Experimental.register_error_hint for the particular exception type typeof(ex) and all of its supertypes. args must contain any other arguments expected by the handler for that type.
"""
show_error_hints(io, ex, args...)::Any

"""
Enable or disable the collection of per-task metrics. A Task created when Base.Experimental.task_metrics(true) is in effect will have Base.Experimental.task_running_time_ns and Base.Experimental.task_wall_time_ns timing information available.
"""
task_metrics(::Bool)::Any

"""
Return the total nanoseconds that the task t has spent running. This metric is only updated when t yields or completes unless t is the current task, in which it will be updated continuously. See also Base.Experimental.task_wall_time_ns.
"""
task_running_time_ns(t::Task)::Union{UInt64, Nothing}

"""
Return the total nanoseconds that the task t was runnable. This is the time since the task first entered the run queue until the time at which it completed, or until the current time if the task has not yet completed. See also Base.Experimental.task_running_time_ns.
"""
task_wall_time_ns(t::Task)::Union{UInt64, Nothing}
