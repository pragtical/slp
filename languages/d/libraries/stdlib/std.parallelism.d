import std.parallelism;
/// Compute a constant on first demand and reuse the initialized value thereafter.
T __lazilyInitializedConstant(T, alias outOfBandValue, alias initializer)();

/// `Task` represents the fundamental unit of work.
struct Task(alias fun, Args...);

/// Creates a `Task` on the GC heap that calls an alias. This may be executed via `Task.executeInNewThread` or by submitting to a `TaskPool, std,parallelism`. A globally accessible instance of `TaskPool` is provided by `taskPool, std,parallelism`.
auto task(alias fun, Args...)(Args args);

/// Creates a `Task` on the GC heap that calls a function pointer, delegate, or class/struct with overloaded opCall.
auto task(F, Args...)(F delegateOrFp, Args args);

/// These functions allow the creation of `Task` objects on the stack rather than the GC heap. The lifetime of a `Task` created by `scopedTask` cannot exceed the lifetime of the scope it was created in.
auto scopedTask(alias fun, Args...)(Args args);

/// These functions allow the creation of `Task` objects on the stack rather than the GC heap. The lifetime of a `Task` created by `scopedTask` cannot exceed the lifetime of the scope it was created in.
auto scopedTask(F, Args...)(scope F delegateOrFp, Args args);
/// Query the operating system for the number of available logical processors.
uint totalCPUsImpl();
/// Iterate over system error entries and pass each entry to the supplied delegate.
void foreachErr();
/// Handle an allocation request of size zero before entering the general allocator path.
int doSizeZeroCase(R, Delegate)(ref ParallelForeach!R p, Delegate dg);
