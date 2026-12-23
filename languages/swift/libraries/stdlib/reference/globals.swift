/// Returns the lesser of two comparable values.
func min(_ x: T, _ y: T) -> T

/// Returns the least argument passed.
func min(_ x: T, _ y: T, _ z: T, _ rest: T...) -> T

/// Returns the greater of two comparable values.
func max(_ x: T, _ y: T) -> T

/// Returns the greatest argument passed.
func max(_ x: T, _ y: T, _ z: T, _ rest: T...) -> T

/// Performs a traditional C-style assert with an optional message.
func assert(_ condition: @autoclosure () -> Bool, _ message: @autoclosure () -> String = String(), file: StaticString = #file, line: UInt = #line) -> Void

/// Call `assert` for a value of type `Bool, _ message: @autoclosure () -> StaticString = StaticString(), file: StaticString = #file, line: UInt = #line) -> Void`.
func assert(_ condition: @autoclosure () -> Bool, _ message: @autoclosure () -> StaticString = StaticString(), file: StaticString = #file, line: UInt = #line) -> Void

/// Checks a necessary condition for making forward progress.
func precondition(_ condition: @autoclosure () -> Bool, _ message: @autoclosure () -> String = String(), file: StaticString = #file, line: UInt = #line) -> Void

/// Call `precondition` for a value of type `Bool, _ message: @autoclosure () -> StaticString = StaticString(), file: StaticString = #file, line: UInt = #line) -> Void`.
func precondition(_ condition: @autoclosure () -> Bool, _ message: @autoclosure () -> StaticString = StaticString(), file: StaticString = #file, line: UInt = #line) -> Void

/// Indicates that an internal consistency check failed.
func assertionFailure(_ message: @autoclosure () -> String = String(), file: StaticString = #file, line: UInt = #line) -> Void

/// Call `assertionFailure` for a value of type `StaticString = StaticString(), file: StaticString = #file, line: UInt = #line) -> Void`.
func assertionFailure(_ message: @autoclosure () -> StaticString = StaticString(), file: StaticString = #file, line: UInt = #line) -> Void

/// Indicates that a precondition was violated.
func preconditionFailure(_ message: @autoclosure () -> String = String(), file: StaticString = #file, line: UInt = #line) -> Never

/// Call `preconditionFailure` for a value of type `StaticString = StaticString(), file: StaticString = #file, line: UInt = #line) -> Never`.
func preconditionFailure(_ message: @autoclosure () -> StaticString = StaticString(), file: StaticString = #file, line: UInt = #line) -> Never

/// Unconditionally prints a given message and stops execution.
func fatalError(_ message: @autoclosure () -> String = String(), file: StaticString = #file, line: UInt = #line) -> Never

/// Call `fatalError` for a value of type `StaticString = StaticString(), file: StaticString = #file, line: UInt = #line) -> Never`.
func fatalError(_ message: @autoclosure () -> StaticString = StaticString(), file: StaticString = #file, line: UInt = #line) -> Never

/// Call `swift_unboxFromSwiftValueWithType` for a value of type `Bool`.
func swift_unboxFromSwiftValueWithType(_ source: inout AnyObject, _ result: UnsafeMutablePointer<T>) -> Bool

/// Returns the bits of the given instance, interpreted as having the specified type.
func unsafeBitCast(_ x: T, to type: U.Type) -> U

/// Returns the given instance cast unconditionally to the specified type.
func unsafeDowncast(_ x: AnyObject, to type: T.Type) -> T

/// Returns the dynamic type of a value.
func type(of value: borrowing T) -> Metatype

/// Allows a nonescaping closure to temporarily be used as if it were allowed to escape.
func withoutActuallyEscaping(_ closure: ClosureType, do body: (_ escapingClosure: ClosureType) throws(Failure) -> ResultType) -> ResultType

/// Calls a closure with a `@callable(once)` copy of a `@once` function. You can use this function to call an API that takes a `@callable(once)` closure and always calls it in practice, or to allow an `@escaping @once` function to be stored temporarily before it is called.
func withoutActuallyDeiniting(_ closure: consuming ClosureType, do body: (_ deinitableClosure: consuming ClosureType) throws(Failure) -> ResultType) -> ResultType

/// Dumps the given object's contents using its mirror to the specified output stream.
func dump(_ value: T, to target: inout TargetStream, name: String? = nil, indent: Int = 0, maxDepth: Int = .max, maxItems: Int = .max) -> T

/// Dumps the given object's contents using its mirror to standard output.
func dump(_ value: T, name: String? = nil, indent: Int = 0, maxDepth: Int = .max, maxItems: Int = .max) -> T

/// Call `swift_isClassType` for a value of type `Bool`.
func swift_isClassType(metadata: UnsafeRawPointer) -> Bool

/// Call `swift_dynamicCast` for a value of type `Bool`.
func swift_dynamicCast(_ dest: UnsafeMutableRawPointer?, /* points to a concrete type */ _ src: UnsafeMutableRawPointer, /* points to an existential or class */ _ srcMetadata: UnsafeRawPointer, _ dstMetadata: UnsafeRawPointer, _ flags: UInt) -> Bool

/// Answer whether a cast of src to dstMetadata would succeed, as for swift_dynamicCast, but without producing a result: src is only read, and is left as it was whatever the answer.
func swift_dynamicCastTest(_ src: UnsafeRawPointer, /* points to an existential or class */ _ srcMetadata: UnsafeRawPointer, _ dstMetadata: UnsafeRawPointer, _ flags: UInt) -> Bool

/// Call `swift_dynamicCastClass` for a value of type `UnsafeRawPointer?`.
func swift_dynamicCastClass(object: UnsafeRawPointer, targetMetadata: UnsafeRawPointer) -> UnsafeRawPointer?

/// Call `swift_dynamicCastClassUnconditional` for a value of type `UnsafeRawPointer`.
func swift_dynamicCastClassUnconditional(object: UnsafeMutableRawPointer, targetMetadata: UnsafeRawPointer, file: UnsafePointer<CChar>, line: CUnsignedInt, column: CUnsignedInt) -> UnsafeRawPointer

/// Call `print`.
func print(_ string: StaticString, terminator: StaticString = "\n") -> Void

/// Call `print`.
func print(_ string: String, terminator: StaticString = "\n") -> Void

/// Call `print`.
func print(_ object: some CustomStringConvertible, terminator: StaticString = "\n") -> Void

/// Call `print`.
func print(_ integer: some BinaryInteger, terminator: StaticString = "\n") -> Void

/// Call `print`.
func print(_ boolean: Bool, terminator: StaticString = "\n") -> Void

/// Call `swift_coroFrameAlloc` for a value of type `UnsafeMutableRawPointer?`.
func swift_coroFrameAlloc(_ size: Int, _ type: UInt64) -> UnsafeMutableRawPointer?

/// Call `swift_coroFrameAllocTyped` for a value of type `UnsafeMutableRawPointer?`.
func swift_coroFrameAllocTyped(_ size: Int, _ type: UInt64) -> UnsafeMutableRawPointer?

/// Call `swift_coroFrameDeallocTyped`.
func swift_coroFrameDeallocTyped(_ ptr: UnsafeMutableRawPointer, _ type: UInt64) -> Void

/// Call `swift_slowAlloc` for a value of type `UnsafeMutableRawPointer?`.
func swift_slowAlloc(_ size: Int, _ alignMask: Int) -> UnsafeMutableRawPointer?

/// Call `swift_slowDealloc`.
func swift_slowDealloc(_ ptr: UnsafeMutableRawPointer, _ size: Int, _ alignMask: Int) -> Void

/// Call `swift_allocRawTyped` for a value of type `UnsafeMutableRawPointer?`.
func swift_allocRawTyped(_ size: Int, _ alignMask: Int, _ typeId: UInt64) -> UnsafeMutableRawPointer?

/// Call `swift_deallocRawTyped`.
func swift_deallocRawTyped(_ ptr: UnsafeMutableRawPointer, _ size: Int, _ alignMask: Int, _ typeId: UInt64) -> Void

/// Call `swift_allocObject` for a value of type `Builtin.RawPointer`.
func swift_allocObject(metadata: Builtin.RawPointer, requiredSize: Int, requiredAlignmentMask: Int) -> Builtin.RawPointer

/// Call `swift_allocObjectTyped` for a value of type `Builtin.RawPointer`.
func swift_allocObjectTyped(metadata: Builtin.RawPointer, requiredSize: Int, requiredAlignmentMask: Int, typeId: UInt64) -> Builtin.RawPointer

/// Call `swift_deallocUninitializedObject`.
func swift_deallocUninitializedObject(object: Builtin.RawPointer, allocatedSize: Int, allocatedAlignMask: Int) -> Void

/// Call `swift_deallocUninitializedObjectTyped`.
func swift_deallocUninitializedObjectTyped(object: Builtin.RawPointer, allocatedSize: Int, allocatedAlignMask: Int, typeId: UInt64) -> Void

/// Call `swift_deallocObject`.
func swift_deallocObject(object: Builtin.RawPointer, allocatedSize: Int, allocatedAlignMask: Int) -> Void

/// Call `swift_deallocObjectTyped`.
func swift_deallocObjectTyped(object: Builtin.RawPointer, allocatedSize: Int, allocatedAlignMask: Int, typeId: UInt64) -> Void

/// Call `swift_deallocClassInstance`.
func swift_deallocClassInstance(object: Builtin.RawPointer, allocatedSize: Int, allocatedAlignMask: Int) -> Void

/// Call `swift_deallocClassInstanceTyped`.
func swift_deallocClassInstanceTyped(object: Builtin.RawPointer, allocatedSize: Int, allocatedAlignMask: Int, typeId: UInt64) -> Void

/// Call `swift_deallocPartialClassInstance`.
func swift_deallocPartialClassInstance(object: Builtin.RawPointer, metadata: Builtin.RawPointer, allocatedSize: Int, allocatedAlignMask: Int) -> Void

/// Call `swift_deallocPartialClassInstanceTyped`.
func swift_deallocPartialClassInstanceTyped(object: Builtin.RawPointer, metadata: Builtin.RawPointer, allocatedSize: Int, allocatedAlignMask: Int, typeId: UInt64) -> Void

/// Call `swift_initStaticObject` for a value of type `Builtin.RawPointer`.
func swift_initStaticObject(metadata: Builtin.RawPointer, object: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_initStackObject` for a value of type `Builtin.RawPointer`.
func swift_initStackObject(metadata: Builtin.RawPointer, object: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_allocEmptyBox` for a value of type `Builtin.RawPointer`.
func swift_allocEmptyBox() -> Builtin.RawPointer

/// Call `swift_allocBox` for a value of type `(Builtin.RawPointer, Builtin.RawPointer)`.
func swift_allocBox(_ metadata: Builtin.RawPointer) -> (Builtin.RawPointer, Builtin.RawPointer)

/// Call `swift_allocBoxTyped` for a value of type `(Builtin.RawPointer, Builtin.RawPointer)`.
func swift_allocBoxTyped(_ metadata: Builtin.RawPointer, _ typeId: UInt64) -> (Builtin.RawPointer, Builtin.RawPointer)

/// Call `swift_deallocBox`.
func swift_deallocBox(_ pointer: UnsafeMutableRawPointer) -> Void

/// Extracts the type metadata out of a heap object.
func swift_getObjectType(_ pointer: UnsafeMutableRawPointer) -> UnsafeRawPointer

/// Determines whether two witness tables are the same.
func swift_compareWitnessTables(_ lhs: UnsafeRawPointer, _ rhs: UnsafeRawPointer) -> Bool

/// Allocate a heap box for an `any Error` existential.
func swift_allocError(_ metadata: Builtin.RawPointer, _ errorConformance: Builtin.RawPointer, _ initialValue: Builtin.RawPointer, _ isTake: Bool) -> (Builtin.RawPointer, Builtin.RawPointer)

/// Deallocate an error box whose value has already been destroyed (error-path cleanup).
func swift_deallocError(_ box: Builtin.RawPointer, _ metadata: Builtin.RawPointer) -> Void

/// Extract the value address, type metadata, and error conformance from an error box. Writes a (OpaqueValue*, TypeMetadata*, WitnessTable*) triple to `out`.
func swift_getErrorValue(_ box: Builtin.RawPointer, _ scratch: Builtin.RawPointer, _ out: Builtin.RawPointer) -> Void

/// Error-specific retain (same as swift_retain; no ObjC bridging in embedded).
func swift_errorRetain(_ object: Builtin.RawPointer) -> Builtin.RawPointer

/// Error-specific release (same as swift_release; no ObjC bridging in embedded).
func swift_errorRelease(_ object: Builtin.RawPointer) -> Void

/// Call `swifft_makeBoxUnique` for a value of type `(Builtin.RawPointer, Builtin.RawPointer)`.
func swifft_makeBoxUnique(buffer: Builtin.RawPointer, metadata: Builtin.RawPointer, alignMask: Int) -> (Builtin.RawPointer, Builtin.RawPointer)

/// Call `swift_makeBoxUniqueTyped` for a value of type `(Builtin.RawPointer, Builtin.RawPointer)`.
func swift_makeBoxUniqueTyped(buffer: Builtin.RawPointer, metadata: Builtin.RawPointer, alignMask: Int, typeId: UInt64) -> (Builtin.RawPointer, Builtin.RawPointer)

/// Call `swift_setDeallocating`.
func swift_setDeallocating(object: Builtin.RawPointer) -> Void

/// Call `swift_isEscapingClosureAtFileLocation` for a value of type `Bool`.
func swift_isEscapingClosureAtFileLocation(object: Builtin.RawPointer, filename: UnsafePointer<CChar>, filenameLength: Int32, line: Int32, column: Int32, verificationType: CUnsignedInt) -> Bool

/// Call `swift_isUniquelyReferenced_native` for a value of type `Bool`.
func swift_isUniquelyReferenced_native(object: Builtin.RawPointer) -> Bool

/// Call `swift_isUniquelyReferenced_nonNull_native` for a value of type `Bool`.
func swift_isUniquelyReferenced_nonNull_native(object: Builtin.RawPointer) -> Bool

/// Call `swift_retain` for a value of type `Builtin.RawPointer`.
func swift_retain(object: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_retain_n` for a value of type `Builtin.RawPointer`.
func swift_retain_n(object: Builtin.RawPointer, n: UInt32) -> Builtin.RawPointer

/// Call `swift_bridgeObjectRetain` for a value of type `Builtin.RawPointer`.
func swift_bridgeObjectRetain(object: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_bridgeObjectRetain_n` for a value of type `Builtin.RawPointer`.
func swift_bridgeObjectRetain_n(object: Builtin.RawPointer, n: UInt32) -> Builtin.RawPointer

/// Call `swift_release`.
func swift_release(object: Builtin.RawPointer) -> Void

/// Call `swift_release_n`.
func swift_release_n(object: Builtin.RawPointer, n: UInt32) -> Void

/// Call `swift_nonatomic_retain` for a value of type `Builtin.RawPointer`.
func swift_nonatomic_retain(object: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_nonatomic_retain_n` for a value of type `Builtin.RawPointer`.
func swift_nonatomic_retain_n(object: Builtin.RawPointer, n: UInt32) -> Builtin.RawPointer

/// Call `swift_nonatomic_release`.
func swift_nonatomic_release(object: Builtin.RawPointer) -> Void

/// Call `swift_nonatomic_release_n`.
func swift_nonatomic_release_n(object: Builtin.RawPointer, n: UInt32) -> Void

/// Call `swift_releaseBox`.
func swift_releaseBox(_ box: UnsafeMutableRawPointer) -> Void

/// Call `swift_releaseBoxTyped`.
func swift_releaseBoxTyped(_ box: UnsafeMutableRawPointer, _ typeId: UInt64) -> Void

/// Call `swift_bridgeObjectRelease`.
func swift_bridgeObjectRelease(object: Builtin.RawPointer) -> Void

/// Call `swift_bridgeObjectRelease_n`.
func swift_bridgeObjectRelease_n(object: Builtin.RawPointer, n: UInt32) -> Void

/// Call `swift_retainCount` for a value of type `Int`.
func swift_retainCount(object: Builtin.RawPointer) -> Int

/// Call `swift_weakInit` for a value of type `Builtin.RawPointer`.
func swift_weakInit(ref: Builtin.RawPointer, value: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_weakAssign` for a value of type `Builtin.RawPointer`.
func swift_weakAssign(ref: Builtin.RawPointer, value: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_weakLoadStrong` for a value of type `Builtin.RawPointer`.
func swift_weakLoadStrong(ref: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_weakTakeStrong` for a value of type `Builtin.RawPointer`.
func swift_weakTakeStrong(ref: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_weakDestroy`.
func swift_weakDestroy(ref: Builtin.RawPointer) -> Void

/// Call `swift_weakCopyInit` for a value of type `Builtin.RawPointer`.
func swift_weakCopyInit(dest: Builtin.RawPointer, src: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_weakTakeInit` for a value of type `Builtin.RawPointer`.
func swift_weakTakeInit(dest: Builtin.RawPointer, src: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_weakCopyAssign` for a value of type `Builtin.RawPointer`.
func swift_weakCopyAssign(dest: Builtin.RawPointer, src: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_weakTakeAssign` for a value of type `Builtin.RawPointer`.
func swift_weakTakeAssign(dest: Builtin.RawPointer, src: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_unownedRetain` for a value of type `Builtin.RawPointer`.
func swift_unownedRetain(object: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_unownedRelease`.
func swift_unownedRelease(object: Builtin.RawPointer) -> Void

/// Call `swift_unownedRetainStrong` for a value of type `Builtin.RawPointer`.
func swift_unownedRetainStrong(object: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_unownedRetainStrongAndRelease`.
func swift_unownedRetainStrongAndRelease(object: Builtin.RawPointer) -> Void

/// Call `swift_unownedCheck`.
func swift_unownedCheck(object: Builtin.RawPointer) -> Void

/// Call `swift_nonatomic_unownedRetain` for a value of type `Builtin.RawPointer`.
func swift_nonatomic_unownedRetain(object: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_nonatomic_unownedRelease`.
func swift_nonatomic_unownedRelease(object: Builtin.RawPointer) -> Void

/// Call `swift_nonatomic_unownedRetainStrong` for a value of type `Builtin.RawPointer`.
func swift_nonatomic_unownedRetainStrong(object: Builtin.RawPointer) -> Builtin.RawPointer

/// Call `swift_nonatomic_unownedRetainStrongAndRelease`.
func swift_nonatomic_unownedRetainStrongAndRelease(object: Builtin.RawPointer) -> Void

/// Call `swift_once`.
func swift_once(predicate: UnsafeMutablePointer<Int>, fn: (@convention(c) (UnsafeMutableRawPointer)->()), context: UnsafeMutableRawPointer) -> Void

/// Call `swift_deletedMethodError` for a value of type `Never`.
func swift_deletedMethodError() -> Never

/// Call `swift_willThrow`.
func swift_willThrow() -> Void

/// Call `swift_stdlib_random`.
func swift_stdlib_random(_ buf: UnsafeMutableRawPointer, _ nbytes: Int) -> Void

/// Call `swift_clearSensitive`.
func swift_clearSensitive(buf: UnsafeMutableRawPointer, nbytes: Int) -> Void

/// Call `swift_getPlatformLayerVersion`.
func swift_getPlatformLayerVersion(_ major: UnsafeMutablePointer<Int>, _ minor: UnsafeMutablePointer<Int>) -> Void

/// Returns the bits of the given instance, interpreted as having the specified type.
func bitCast(_ original: T, to type: U.Type) -> U

/// Returns a string read from standard input through the end of the current line or until EOF is reached.
func readLine(strippingNewline: Bool = true) -> String?

/// Returns the absolute value of the given number.
func abs(_ x: T) -> T

/// Returns the given integer as the equivalent value in a different integer type.
func numericCast(_ x: T) -> U

/// Extends the lifetime of the given instance.
func extendLifetime(_ x: borrowing T) -> Void

/// Evaluates a closure while ensuring that the given instance is not destroyed before the closure returns.
func withExtendedLifetime(_ x: borrowing T, _ body: () throws(E) -> Result) -> Result

/// Evaluates a closure while ensuring that the given instance is not destroyed before the closure returns.
func withExtendedLifetime(_ x: borrowing T, _ body: (borrowing T) throws(E) -> Result) -> Result

/// Calls the given closure with a mutable pointer to the given argument.
func withUnsafeMutablePointer(to value: inout T, _ body: (UnsafeMutablePointer<T>) throws(E) -> Result) -> Result

/// Invokes the given closure with a pointer to the given argument.
func withUnsafePointer(to value: borrowing T, _ body: (UnsafePointer<T>) throws(E) -> Result) -> Result

/// Invokes the given closure with a pointer to the given argument.
func withUnsafePointer(to value: inout T, _ body: (UnsafePointer<T>) throws(E) -> Result) -> Result

/// Returns a Boolean value indicating whether the given object is known to have a single strong reference.
func isKnownUniquelyReferenced(_ object: inout T) -> Bool

/// Call `isKnownUniquelyReferenced` for a value of type `Bool`.
func isKnownUniquelyReferenced(_ object: inout Builtin.NativeObject) -> Bool

/// Returns a Boolean value indicating whether the given object is known to have a single strong reference.
func isKnownUniquelyReferenced(_ object: inout T?) -> Bool

/// Exchanges the values of the two arguments.
func swap(_ a: inout T, _ b: inout T) -> Void

/// Replaces the value of a mutable value with the supplied new value, returning the original.
func exchange(_ item: inout T, with newValue: consuming T) -> T

/// Writes the textual representations of the given items into the standard output.
func print(_ items: Any..., separator: String = " ", terminator: String = "\n") -> Void

/// Writes the textual representations of the given items most suitable for debugging into the standard output.
func debugPrint(_ items: Any..., separator: String = " ", terminator: String = "\n") -> Void

/// Writes the textual representations of the given items into the given output stream.
func print(_ items: Any..., separator: String = " ", terminator: String = "\n", to output: inout Target) -> Void

/// Writes the textual representations of the given items most suitable for debugging into the given output stream.
func debugPrint(_ items: Any..., separator: String = " ", terminator: String = "\n", to output: inout Target) -> Void

/// Creates a collection containing the specified number of the given element.
func repeatElement(_ element: T, count n: Int) -> Repeated<T>

/// True if any lane of mask is true.
func any(_ mask: SIMDMask<Storage>) -> Bool

/// True if every lane of mask is true.
func all(_ mask: SIMDMask<Storage>) -> Bool

/// The lanewise minimum of two vectors.
func pointwiseMin(_ a: T, _ b: T) -> T

/// The lanewise maximum of two vectors.
func pointwiseMax(_ a: T, _ b: T) -> T

/// Call `print`.
func print(_ message: ConstantVPrintFMessage) -> Void

/// Returns a sequence from a starting value to, but not including, an end value, stepping by the specified amount.
func stride(from start: T, to end: T, by stride: T.Stride) -> StrideTo<T>

/// Returns a sequence from a starting value toward, and possibly including, an end value, stepping by the specified amount.
func stride(from start: T, through end: T, by stride: T.Stride) -> StrideThrough<T>

/// Provides scoped access to a raw buffer pointer with the specified byte count and alignment.
func withUnsafeTemporaryAllocation(byteCount: Int, alignment: Int, _ body: (UnsafeMutableRawBufferPointer) throws(E) -> R) -> R

/// Provides scoped access to an output span of the specified type and capacity.
func withTemporaryAllocation(of type: T.Type, capacity: Int, _ body: (inout OutputSpan<T>) throws(E) -> R) -> R

/// Provides scoped access to an output raw span with the specified byte count and alignment.
func withTemporaryAllocation(byteCount: Int, alignment: Int, _ body: (inout OutputRawSpan) throws(E) -> R) -> R

/// Provides scoped access to a buffer pointer to memory of the specified type and with the specified capacity.
func withUnsafeTemporaryAllocation(of type: T.Type, capacity: Int, _ body: (UnsafeMutableBufferPointer<T>) throws(E) -> R) -> R

/// Returns a sequence formed from `first` and repeated lazy applications of `next`.
func sequence(first: T, next: @escaping (T) -> T?) -> UnfoldFirstSequence<T>

/// Returns a sequence formed from repeated lazy applications of `next` to a mutable `state`.
func sequence(state: State, next: @escaping (inout State) -> T?) -> UnfoldSequence<T, State>

/// Translates the given input from one Unicode encoding to another by calling the given closure.
func transcode(_ input: Input, from inputEncoding: InputEncoding.Type, to outputEncoding: OutputEncoding.Type, stoppingOnError stopOnError: Bool, into processCodeUnit: (OutputEncoding.CodeUnit) -> Void) -> Bool

/// Call `transcode` for a value of type `Void, stopOnError: Bool) -> Bool`.
func transcode(_ inputEncoding: InputEncoding.Type, _ outputEncoding: OutputEncoding.Type, _ input: Input, _ output: (OutputEncoding.CodeUnit) -> Void, stopOnError: Bool) -> Bool

/// Invokes the given closure with a C `va_list` argument derived from the given array of arguments.
func withVaList(_ args: [CVarArg], _ body: (CVaListPointer) -> R) -> R

/// Returns a `CVaListPointer` that is backed by autoreleased storage, built from the given array of arguments.
func getVaList(_ args: [CVarArg]) -> CVaListPointer

/// Creates a sequence of pairs built out of two underlying sequences.
func zip(_ sequence1: Sequence1, _ sequence2: Sequence2) -> Zip2Sequence<Sequence1, Sequence2>
