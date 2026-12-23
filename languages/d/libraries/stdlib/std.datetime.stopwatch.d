import std.datetime.stopwatch;

/// Benchmarks code for speed assessment and comparison.
Duration[fun.length] benchmark(fun...)(uint n);
