import std.range.interfaces;

/// These interfaces are intended to provide virtual function-based wrappers around input ranges with element type E.
interface InputRange(E);

/// Interface for a forward range of type `E`.
interface ForwardRange(E);

/// Interface for a bidirectional range of type `E`.
interface BidirectionalRange(E);

/// Interface for a finite random access range of type `E`.
interface RandomAccessFinite(E);

/// Interface for an infinite random access range of type `E`.
interface RandomAccessInfinite(E);

/// Adds assignable elements to InputRange.
interface InputAssignable(E);

/// Adds assignable elements to ForwardRange.
interface ForwardAssignable(E);

/// Adds assignable elements to BidirectionalRange.
interface BidirectionalAssignable(E);

/// Adds assignable elements to RandomAccessFinite.
interface RandomFiniteAssignable(E);

/// Interface for an output range of type `E`. Usage is similar to the `InputRange` interface and descendants.
interface OutputRange(E);

/// Implements the `OutputRange` interface for all types E and wraps the `put` method for each type `E` in a virtual function.
class OutputRangeObject(R, E...);
