"""
Construct a GenericMemoryRef from a memory object and an offset index (1-based) which can also be negative. This always returns an inbounds object, and will throw an error if that is not possible (because the index would result in a shift out-of-bounds of the underlying memory).
"""
memoryref(::GenericMemory, index::Integer)::Any

"""
Construct a GenericMemoryRef from a memory object and an offset index (1-based) which can also be negative. This always returns an inbounds object, and will throw an error if that is not possible (because the index would result in a shift out-of-bounds of the underlying memory).
"""
memoryref(::GenericMemoryRef, index::Integer)::Any

"""
Determine whether x is of the given type. Can also be used as an infix operator, e.g. x isa type.
"""
isa(x, type)::Bool

"""
Throw a TypeError unless x isa type. The syntax x::type calls this function.
"""
typeassert(x, type)::Any

"""
Get the concrete type of x.
"""
typeof(x)::Any

"""
Construct a tuple of the given objects.
"""
tuple(xs...)::Any

"""
Extract a field from a composite value by name or position.
"""
getfield(value, name::Symbol, [order::Symbol], [boundscheck::Bool=true])::Any

"""
Extract a field from a composite value by name or position.
"""
getfield(value, i::Int, [order::Symbol], [boundscheck::Bool=true])::Any

"""
Assign x to a named field in value of composite type. The value must be mutable and x must be a subtype of fieldtype(typeof(value), name). Additionally, an ordering can be specified for this operation. If the field was declared @atomic, this specification is mandatory. Otherwise, if not declared as @atomic, it must be :not_atomic if specified. See also setproperty!.
"""
setfield!(value, name::Symbol, x, [order::Symbol])::Any

"""
Assign x to a named field in value of composite type. The value must be mutable and x must be a subtype of fieldtype(typeof(value), name). Additionally, an ordering can be specified for this operation. If the field was declared @atomic, this specification is mandatory. Otherwise, if not declared as @atomic, it must be :not_atomic if specified. See also setproperty!.
"""
setfield!(value, i::Int, x, [order::Symbol])::Any

"""
Atomically perform the operations to get and set a field after applying the function op.
"""
modifyfield!(value, name::Symbol, op, x, [order::Symbol])::Pair

"""
Atomically perform the operations to get and set a field after applying the function op.
"""
modifyfield!(value, i::Int, op, x, [order::Symbol])::Pair

"""
Atomically perform the operations to get and conditionally set a field to a given value.
"""
replacefield!(value, name::Symbol, expected, desired, [success_order::Symbol, [fail_order::Symbol=success_order])::(; old, success::Bool)

"""
Atomically perform the operations to get and conditionally set a field to a given value.
"""
replacefield!(value, i::Int, expected, desired, [success_order::Symbol, [fail_order::Symbol=success_order])::(; old, success::Bool)

"""
Atomically perform the operations to simultaneously get and set a field:
"""
swapfield!(value, name::Symbol, x, [order::Symbol])::Any

"""
Atomically perform the operations to simultaneously get and set a field:
"""
swapfield!(value, i::Int, x, [order::Symbol])::Any

"""
Atomically perform the operations to set a field to a given value, only if it was previously not set.
"""
setfieldonce!(value, name::Union{Int,Symbol}, desired, [success_order::Symbol, [fail_order::Symbol=success_order])::success::Bool

"""
Tests whether a global variable or object field is defined. The arguments can be a module and a symbol or a composite object and field name (as a symbol) or index. Optionally, an ordering can be defined for the operation. If the field was declared @atomic, the specification is strongly recommended to be compatible with the stores to that location. Otherwise, if not declared as @atomic, this parameter must be :not_atomic if specified.
"""
isdefined(m::Module, s::Symbol, [order::Symbol])::Any

"""
Tests whether a global variable or object field is defined. The arguments can be a module and a symbol or a composite object and field name (as a symbol) or index. Optionally, an ordering can be defined for the operation. If the field was declared @atomic, the specification is strongly recommended to be compatible with the stores to that location. Otherwise, if not declared as @atomic, this parameter must be :not_atomic if specified.
"""
isdefined(object, s::Symbol, [order::Symbol])::Any

"""
Tests whether a global variable or object field is defined. The arguments can be a module and a symbol or a composite object and field name (as a symbol) or index. Optionally, an ordering can be defined for the operation. If the field was declared @atomic, the specification is strongly recommended to be compatible with the stores to that location. Otherwise, if not declared as @atomic, this parameter must be :not_atomic if specified.
"""
isdefined(object, index::Int, [order::Symbol])::Any

"""
Tests whether a global variable s is defined in module m (in the current world age). A variable is considered defined if and only if a value may be read from this global variable and an access will not throw. This includes both constants and global variables that have a value set.
"""
isdefinedglobal(m::Module, s::Symbol, [allow_import::Bool=true, [order::Symbol=:unordered]])::Any

"""
w = WeakRef(x) constructs a weak reference to the Julia value x: although w contains a reference to x, it does not prevent x from being garbage collected. w.value is either x (if x has not been garbage-collected yet) or nothing (if x has been garbage-collected).
"""
WeakRef(x)::Any

"""
Determine the declared type of a field (specified by name or index) in a composite DataType T.
"""
fieldtype(T, name::Symbol | index::Int)::Any

"""
Get the number of fields in the given object.
"""
nfields(x)::Int

"""
A type representing compound expressions in parsed julia code (ASTs). Each expression consists of a head Symbol identifying which kind of expression it is (e.g. a call, for loop, conditional statement, etc.), and subexpressions (e.g. the arguments of a call). The subexpressions are stored in a Vector{Any} field called args.
"""
Expr(head::Symbol, args...)::Any

"""
Create a Symbol by concatenating the string representations of the arguments together.
"""
Symbol(x...)::Symbol

"""
Determine whether the given generic function has a method applicable to the given arguments.
"""
applicable(f, args...)::Bool

"""
Invoke a method for the given generic function f matching the specified types argtypes on the specified arguments args and passing the keyword arguments kwargs. 
"""
invoke(f, argtypes::Type, args...; kwargs...)::Any

"""
Invoke a method for the given generic function f matching the specified types argtypes on the specified arguments args and passing the keyword arguments kwargs. 
"""
invoke(f, argtypes::Method, args...; kwargs...)::Any

"""
Invoke a method for the given generic function f matching the specified types argtypes on the specified arguments args and passing the keyword arguments kwargs. 
"""
invoke(f, argtypes::CodeInstance, args...; kwargs...)::Any

"""
Evaluate an expression in the given module and return the result.
"""
eval(m::Module, expr)::Any

"""
Throw an object as an exception.
"""
throw(e)::Any

"""
The arguments passed to a function are invalid. msg is a descriptive error message.
"""
ArgumentError(msg)::Any

"""
The asserted condition did not evaluate to true. Optional argument msg is a descriptive error string.
"""
AssertionError([msg])::Any

"""
An indexing operation into an array, a, tried to access an out-of-bounds element at index i.
"""
BoundsError([a],[i])::Any

"""
Integer division was attempted with a denominator value of 0.
"""
DivideError()::Any

"""
The argument val to a function or constructor is outside the valid domain.
"""
DomainError(val)::Any

"""
The argument val to a function or constructor is outside the valid domain.
"""
DomainError(val, msg)::Any

"""
Generic error type. The error message, in the .msg field, may provide more specific details.
"""
ErrorException(msg)::Any

"""
An operation tried to access invalid field on an object of type.
"""
FieldError(type::DataType, field::Symbol)::Any

"""
Cannot exactly convert val to type T in a method of function name.
"""
InexactError(name::Symbol, T, val)::Any

"""
The process was stopped by a terminal interrupt (CTRL+C).
"""
InterruptException()::Any

"""
An error occurred while includeing, requireing, or using a file. The error specifics should be available in the .error field.
"""
LoadError(file::AbstractString, line::Int, error)::Any

"""
A method with the required type signature does not exist in the given generic function. Alternatively, there is no unique most-specific method.
"""
MethodError(f, args)::Any

"""
An operation allocated too much memory for either the system or the garbage collector to handle properly.
"""
OutOfMemoryError()::Any

"""
An operation tried to write to memory that is read-only.
"""
ReadOnlyMemoryError()::Any

"""
The result of an expression is too large for the specified type and will cause a wraparound.
"""
OverflowError(msg)::Any

"""
The function call grew beyond the size of the call stack. This usually happens when a call recurses infinitely.
"""
StackOverflowError()::Any

"""
A type assertion failure, or calling an intrinsic function with an incorrect argument type.
"""
TypeError(func::Symbol, context::AbstractString, expected::Type, got)::Any

"""
The required keyword argument var was not assigned in a function call.
"""
UndefKeywordError(var::Symbol)::Any

"""
The item or field is not defined for the given object.
"""
UndefRefError()::Any

"""
A symbol in the current scope is not defined.
"""
UndefVarError(var::Symbol, [scope])::Any

"""
An error occurred when running a module's __init__ function. The actual error thrown is available in the .error field.
"""
InitError(mod::Symbol, error)::Any

"""
Retrieve the value of the binding name from the module module. Optionally, an atomic ordering can be defined for the operation, otherwise it defaults to monotonic.
"""
getglobal(module::Module, name::Symbol, [order::Symbol=:monotonic])::Any

"""
Set or change the value of the binding name in the module module to x. No type conversion is performed, so if a type has already been declared for the binding, x must be of appropriate type or an error is thrown.
"""
setglobal!(module::Module, name::Symbol, x, [order::Symbol=:monotonic])::Any

"""
Atomically perform the operations to get and set a global after applying the function op.
"""
modifyglobal!(module::Module, name::Symbol, op, x, [order::Symbol=:monotonic])::Pair

"""
Atomically perform the operations to simultaneously get and set a global.
"""
swapglobal!(module::Module, name::Symbol, x, [order::Symbol=:monotonic])::Any

"""
Atomically perform the operations to set a global to a given value, only if it was previously not set.
"""
setglobalonce!(module::Module, name::Symbol, value, [success_order::Symbol, [fail_order::Symbol=success_order])::success::Bool

"""
Atomically perform the operations to get and conditionally set a global to a given value.
"""
replaceglobal!(module::Module, name::Symbol, expected, desired, [success_order::Symbol, [fail_order::Symbol=success_order])::(; old, success::Bool)

"""
Create or replace the constant name in module with the new value x. When replacing, x does not need to have the same type as the original constant.
"""
declare_const(module::Module, name::Symbol, [x])::Any

"""
Construct a Pair object with type Pair{typeof(x), typeof(y)}. The elements are stored in the fields first and second. They can also be accessed via iteration (but a Pair is treated as a single "scalar" for broadcasting operations).
"""
Pair(x, y)::Any

"""
Create a Float32 from x. If x is not exactly representable then mode determines how x is rounded.
"""
Float32(x [, mode::RoundingMode])::Any

"""
Create a Float64 from x. If x is not exactly representable then mode determines how x is rounded.
"""
Float64(x [, mode::RoundingMode])::Any

"""
Create a Task (i.e. coroutine) to execute the given function func (which must be callable with no arguments). The task exits when this function returns. The task will run in the "world age" from the parent at construction when scheduled.
"""
Task(func[, reserved_stack::Int])::Any

"""
An error thrown when a detectable violation of concurrent semantics has occurred.
"""
ConcurrencyViolationError(msg)::Any

"""
Char is a 32-bit AbstractChar type that is the default representation of characters in Julia. Char is the type used for character literals like 'x' and it is also the element type of String.
"""
Char(c::Union{Number,AbstractChar})::Any

"""
Create a new String from an existing AbstractString.
"""
String(s::AbstractString)::Any
