import "core:sys/darwin/Foundation"

// Use `import "core:sys/darwin/Foundation"` for foundation support. The module provides `Array_object`, `Array_objectAs`, `Block_createGlobal` and `Block_createGlobalWithParam`.
package darwin_Foundation
  // Returns `(^Object)(self->objectAtIndex(index))`.
  Array_object :: proc(self: ^Array, index: UInteger) -> ^Object
  // Returns `(T)(self->objectAtIndex(index))`.
  Array_objectAs :: proc(self: ^Array, index: UInteger, $T: typeid) -> T where intrinsics.type_is_pointer(T), intrinsics.type_is_subtype_of(T, ^Object)
  // Returns `Block_createInternal(true, user_data, user_proc, allocator)`.
  Block_createGlobal :: proc(user_data: rawptr, user_proc: proc "c" (user_data: rawptr), allocator := context.allocator) -> (^Block, runtime.Allocator_Error)
  // Returns `Block_createInternalWithParam(true, user_data, user_proc, allocator)`.
  Block_createGlobalWithParam :: proc(user_data: rawptr, user_proc: proc "c" (user_data: rawptr, t: $T), allocator := context.allocator) -> (^Block, runtime.Allocator_Error)
  // Block create local for `sys.darwin.Foundation`. Usage: `darwin_Foundation.Block_createLocal(user_data, user_proc)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/Foundation/Foundation_extras_block.odin#L19)
  Block_createLocal :: proc(user_data: rawptr, user_proc: proc "c" (user_data: rawptr)) -> ^Block
  // Block create local with param for `sys.darwin.Foundation`. Usage: `darwin_Foundation.Block_createLocalWithParam(user_data, user_proc, t)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/Foundation/Foundation_extras_block.odin#L28)
  Block_createLocalWithParam :: proc(user_data: rawptr, user_proc: proc "c" (user_data: rawptr, t: $T)) -> ^Block
  // Block invoke for `sys.darwin.Foundation`. Delegates to `intrinsics.objc_send(^Object, self, "invoke:", ..args)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/Foundation/Foundation_extras_block.odin#L33)
  Block_invoke :: proc(self: ^Block, args: ..any) -> ^Object

  // Iterates the remaining objects of an enumerator: `for str in enumerator->iterator(^NS.String) {}` Keep the enumerator in a variable: the expression after `in` is evaluated on every iteration, so `array->objectEnumerator()->iterator(...)` would start a new enumerator each time and never end.
  Enumerator_iterator :: proc(self: ^Enumerator, $T: typeid) -> (obj: T, ok: bool) where intrinsics.type_is_pointer(T), intrinsics.type_is_subtype_of(T, ^Object)

  // CFString is 'toll-free bridged' with its Cocoa Foundation counterpart, NSString.
  MakeConstantString :: proc(#const c: cstring) -> ^String
  // Maximum x for `sys.darwin.Foundation`. Usage: `darwin_Foundation.MaxX(r)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/Foundation/Foundation_extras.odin#L33)
  MaxX :: proc(r: Rect) -> Float
  // Maximum y for `sys.darwin.Foundation`. Usage: `darwin_Foundation.MaxY(r)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/Foundation/Foundation_extras.odin#L34)
  MaxY :: proc(r: Rect) -> Float
  // Mid x for `sys.darwin.Foundation`. Usage: `darwin_Foundation.MidX(r)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/Foundation/Foundation_extras.odin#L31)
  MidX :: proc(r: Rect) -> Float
  // Mid y for `sys.darwin.Foundation`. Usage: `darwin_Foundation.MidY(r)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/Foundation/Foundation_extras.odin#L32)
  MidY :: proc(r: Rect) -> Float
  // Minimum x for `sys.darwin.Foundation`. Usage: `darwin_Foundation.MinX(r)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/Foundation/Foundation_extras.odin#L29)
  MinX :: proc(r: Rect) -> Float
  // Minimum y for `sys.darwin.Foundation`. Usage: `darwin_Foundation.MinY(r)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/Foundation/Foundation_extras.odin#L30)
  MinY :: proc(r: Rect) -> Float
  // Returns `a == b`.
  Range_Equal :: proc(a, b: Range) -> BOOL
  // Returns `loc >= self.location && loc - self.location < self.length`.
  Range_LocationInRange :: proc(self: Range, loc: UInteger) -> BOOL
  // Range make for `sys.darwin.Foundation`. Usage: `darwin_Foundation.Range_Make(loc, len)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/Foundation/Foundation_extras.odin#L87)
  Range_Make :: proc(loc, len: UInteger) -> Range
  // Returns `self.location + self.length`.
  Range_Max :: proc(self: Range) -> UInteger

  // The returned string refers to `str` directly, which must outlive it.
  String_initWithOdinString :: proc(self: ^String, str: string) -> ^String

  // The returned string refers to the internal storage of `self`, see `UTF8String`.
  String_odinString :: proc(self: ^String) -> string
  // Uncaught exception handler for `sys.darwin.Foundation`. Import `core:sys/darwin/Foundation` to use this operation.
  UncaughtExceptionHandler :: proc( exception: ^Exception )
  // Returns `msgSend(^T, T, "alloc")`.
  alloc :: proc($T: typeid) -> ^T where intrinsics.type_is_subtype_of(T, Object)
  // Array iter for `sys.darwin.Foundation`. Usage: `darwin_Foundation.array_iter(array)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/Foundation/Foundation.odin#L60)
  array_iter :: proc( $T: typeid, array: ^Array ) -> Array_Iterator(T)
  // Array next for `sys.darwin.Foundation`. Updates `it.index`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/Foundation/Foundation.odin#L68)
  array_next :: proc( it: ^Array_Iterator($T) ) -> (val: ^T, idx: int, cond: bool)
  // Returns `(T)(obj)`.
  bridgingCast :: proc($T: typeid, obj: ^Object) -> T where intrinsics.type_is_pointer(T), intrinsics.type_is_subtype_of(T, ^Object)
  // Returns `msgSend(rawptr, obj, "methodSignatureForSelector:", selector)`.
  methodSignatureForSelector :: proc(obj: ^Object, selector: SEL) -> rawptr

  // Reports whether `obj` can handle a message for `selector`, either directly or through message forwarding.
  msgSendSafeCheck :: proc(obj: ^Object, selector: SEL) -> BOOL
  // Returns `msgSend(^T, alloc(T), "init")`.
  new :: proc($T: typeid) -> ^T where intrinsics.type_is_subtype_of(T, Object)
  // Returns `msgSend(BOOL, obj, "respondsToSelector:", selector)`.
  respondsToSelector :: proc(obj: ^Object, selector: SEL) -> BOOL

  // Creates an autorelease pool which is drained at the end of the enclosing scope.
  scoped_autoreleasepool :: proc() -> ^AutoreleasePool
  // Convert the input to odin string. The allocator determines the lifetime of the returned storage.
  to_odin_string :: proc( ns_str: ^String, allocator := context.allocator ) -> string
  // Xpc connection handler t for `sys.darwin.Foundation`. Import `core:sys/darwin/Foundation` to use this operation.
  xpc_connection_handler_t :: proc( connection: xpc_connection_t )
  // Xpc finalizer t for `sys.darwin.Foundation`. Import `core:sys/darwin/Foundation` to use this operation.
  xpc_finalizer_t :: proc( value: rawptr )
