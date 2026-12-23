using Test

"""
Create a TestLogger which captures logged messages in its logs::Vector{LogRecord} field.
"""
TestLogger(; min_level=Info, catch_exceptions=false)::Any

"""
Record a result to a testset. This function is called by the @testset infrastructure each time a contained @test macro completes, and is given the test result (which could be an Error). This will also be called with an Error if an exception is thrown inside the test block but outside of a @test context.
"""
record(ts::AbstractTestSet, res::Result)::Any

"""
Do any final processing necessary for the given testset. This is called by the @testset infrastructure after a test block executes.
"""
finish(ts::AbstractTestSet)::Any

"""
Retrieve the active test set from the task's local storage. If no test set is active, use the fallback default test set.
"""
get_testset()::Any

"""
Return the number of active test sets, not including the default test set
"""
get_testset_depth()::Any

"""
Return a formatted string for printing the duration the testset ran for.
"""
format_duration(::AbstractTestSet)::Any

"""
Print the results of an AbstractTestSet as a formatted table.
"""
print_test_results([io::IO], ts::AbstractTestSet, depth_pad=0)::Any

"""
Return a vector of (Method,Method) pairs of ambiguous methods defined in the specified modules. Use recursive=true to test in all submodules.
"""
detect_ambiguities(mod1, mod2...; recursive=false, ambiguous_bottom=false, allowed_undefineds=nothing)::Any

"""
Return a vector of Methods which may have unbound type parameters. Use recursive=true to test in all submodules.
"""
detect_unbound_args(mod1, mod2...; recursive=false, allowed_undefineds=nothing)::Any
