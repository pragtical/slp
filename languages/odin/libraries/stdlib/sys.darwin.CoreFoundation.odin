import "core:sys/darwin/CoreFoundation"

// Use `import "core:sys/darwin/CoreFoundation"` for core foundation support. The module provides `AllocatorAllocateCallBack`, `AllocatorCopyDescriptionCallBack`, `AllocatorDeallocateCallBack` and `AllocatorPreferredSizeCallBack`.
package darwin_CoreFoundation
  // Callback invoked by `CoreFoundation` for allocator allocate. Keep the context pointer valid until the callback is unregistered.
  AllocatorAllocateCallBack :: proc( allocSize: Index, hint: OptionFlags, info: rawptr ) -> rawptr
  // Callback invoked by `CoreFoundation` for allocator copy description. Keep the context pointer valid until the callback is unregistered.
  AllocatorCopyDescriptionCallBack :: proc( info: rawptr ) -> StringRef
  // Callback invoked by `CoreFoundation` for allocator deallocate. Keep the context pointer valid until the callback is unregistered.
  AllocatorDeallocateCallBack :: proc( ptr: rawptr, info: rawptr )
  // Callback invoked by `CoreFoundation` for allocator preferred size. Keep the context pointer valid until the callback is unregistered.
  AllocatorPreferredSizeCallBack :: proc( size: Index, hint: OptionFlags, info: rawptr ) -> Index
  // Callback invoked by `CoreFoundation` for allocator reallocate. Keep the context pointer valid until the callback is unregistered.
  AllocatorReallocateCallBack :: proc( ptr: rawptr, newsize: Index, hint: OptionFlags, info: rawptr ) -> rawptr
  // Callback invoked by `CoreFoundation` for allocator release. Keep the context pointer valid until the callback is unregistered.
  AllocatorReleaseCallBack :: proc( info: rawptr )
  // Callback invoked by `CoreFoundation` for allocator retain. Keep the context pointer valid until the callback is unregistered.
  AllocatorRetainCallBack :: proc( info: rawptr ) -> rawptr
  // Callback invoked by `CoreFoundation` for array. Keep the context pointer valid until the callback is unregistered.
  ArrayApplierFunction :: proc( value: rawptr, _context: rawptr )
  // Callback invoked by `CoreFoundation` for array copy description. Keep the context pointer valid until the callback is unregistered.
  ArrayCopyDescriptionCallBack :: proc( value: rawptr ) -> StringRef
  // Callback invoked by `CoreFoundation` for array equal. Keep the context pointer valid until the callback is unregistered.
  ArrayEqualCallBack :: proc( value1: rawptr, value2: rawptr ) -> Boolean
  // Callback invoked by `CoreFoundation` for array release. Keep the context pointer valid until the callback is unregistered.
  ArrayReleaseCallBack :: proc( allocator: AllocatorRef, value: rawptr )
  // Callback invoked by `CoreFoundation` for array retain. Keep the context pointer valid until the callback is unregistered.
  ArrayRetainCallBack :: proc( allocator: AllocatorRef, value: rawptr ) -> rawptr
  // Callback invoked by `CoreFoundation` for bag. Keep the context pointer valid until the callback is unregistered.
  BagApplierFunction :: proc( value: rawptr, _context: rawptr )
  // Callback invoked by `CoreFoundation` for bag copy description. Keep the context pointer valid until the callback is unregistered.
  BagCopyDescriptionCallBack :: proc( value: rawptr ) -> StringRef
  // Callback invoked by `CoreFoundation` for bag equal. Keep the context pointer valid until the callback is unregistered.
  BagEqualCallBack :: proc( value1: rawptr, value2: rawptr ) -> Boolean
  // Callback invoked by `CoreFoundation` for bag hash. Keep the context pointer valid until the callback is unregistered.
  BagHashCallBack :: proc( value: rawptr ) -> HashCode
  // Callback invoked by `CoreFoundation` for bag release. Keep the context pointer valid until the callback is unregistered.
  BagReleaseCallBack :: proc( allocator: AllocatorRef, value: rawptr )
  // Callback invoked by `CoreFoundation` for bag retain. Keep the context pointer valid until the callback is unregistered.
  BagRetainCallBack :: proc( allocator: AllocatorRef, value: rawptr ) -> rawptr
  // Callback invoked by `CoreFoundation` for binary heap. Keep the context pointer valid until the callback is unregistered.
  BinaryHeapApplierFunction :: proc( val: rawptr, _context: rawptr )
  // Comparator function for `sys.darwin.CoreFoundation`. Usage: `darwin_CoreFoundation.ComparatorFunction(val2, _context)`.
  ComparatorFunction :: proc( val1: rawptr, val2: rawptr, _context: rawptr ) -> ComparisonResult
  // Callback invoked by `CoreFoundation` for dictionary. Keep the context pointer valid until the callback is unregistered.
  DictionaryApplierFunction :: proc( key: rawptr, value: rawptr, _context: rawptr )
  // Callback invoked by `CoreFoundation` for dictionary copy description. Keep the context pointer valid until the callback is unregistered.
  DictionaryCopyDescriptionCallBack :: proc( value: rawptr ) -> StringRef
  // Callback invoked by `CoreFoundation` for dictionary equal. Keep the context pointer valid until the callback is unregistered.
  DictionaryEqualCallBack :: proc( value1: rawptr, value2: rawptr ) -> Boolean
  // Callback invoked by `CoreFoundation` for dictionary hash. Keep the context pointer valid until the callback is unregistered.
  DictionaryHashCallBack :: proc( value: rawptr ) -> HashCode
  // Callback invoked by `CoreFoundation` for dictionary release. Keep the context pointer valid until the callback is unregistered.
  DictionaryReleaseCallBack :: proc( allocator: AllocatorRef, value: rawptr )
  // Callback invoked by `CoreFoundation` for dictionary retain. Keep the context pointer valid until the callback is unregistered.
  DictionaryRetainCallBack :: proc( allocator: AllocatorRef, value: rawptr ) -> rawptr
  // Callback invoked by `CoreFoundation` for file descriptor. Keep the context pointer valid until the callback is unregistered.
  FileDescriptorCallBack :: proc( f: FileDescriptorRef, callBackTypes: OptionFlags, info: rawptr )
  // Callback invoked by `CoreFoundation` for mach port. Keep the context pointer valid until the callback is unregistered.
  MachPortCallBack :: proc( port: MachPortRef, msg: rawptr, size: Index, info: rawptr )
  // Callback invoked by `CoreFoundation` for mach port invalidation. Keep the context pointer valid until the callback is unregistered.
  MachPortInvalidationCallBack :: proc( port: MachPortRef, info: rawptr )
  // Callback invoked by `CoreFoundation` for message port. Keep the context pointer valid until the callback is unregistered.
  MessagePortCallBack :: proc( local: MessagePortRef, msgid: SInt32, data: DataRef, info: rawptr ) -> DataRef
  // Callback invoked by `CoreFoundation` for message port invalidation. Keep the context pointer valid until the callback is unregistered.
  MessagePortInvalidationCallBack :: proc( ms: MessagePortRef, info: rawptr )
  // Callback invoked by `CoreFoundation` for notification. Keep the context pointer valid until the callback is unregistered.
  NotificationCallback :: proc( center: NotificationCenterRef, observer: rawptr, name: NotificationName, object: rawptr, userInfo: DictionaryRef )
  // Plug in dynamic register function for `sys.darwin.CoreFoundation`. Import `core:sys/darwin/CoreFoundation` to use this operation.
  PlugInDynamicRegisterFunction :: proc( plugIn: PlugInRef )
  // Plug in factory function for `sys.darwin.CoreFoundation`. Usage: `darwin_CoreFoundation.PlugInFactoryFunction(typeUUID)`.
  PlugInFactoryFunction :: proc( allocator: AllocatorRef, typeUUID: UUIDRef ) -> rawptr
  // Plug in instance deallocate instance data function for `sys.darwin.CoreFoundation`. Import `core:sys/darwin/CoreFoundation` to use this operation.
  PlugInInstanceDeallocateInstanceDataFunction :: proc( instanceData: rawptr )
  // Plug in instance get interface function for `sys.darwin.CoreFoundation`. Usage: `darwin_CoreFoundation.PlugInInstanceGetInterfaceFunction(interfaceName, ftbl)`.
  PlugInInstanceGetInterfaceFunction :: proc( instance: PlugInInstanceRef, interfaceName: StringRef, ftbl: ^rawptr ) -> Boolean
  // Plug in unload function for `sys.darwin.CoreFoundation`. Import `core:sys/darwin/CoreFoundation` to use this operation.
  PlugInUnloadFunction :: proc( plugIn: PlugInRef )
  // Callback invoked by `CoreFoundation` for read stream client. Keep the context pointer valid until the callback is unregistered.
  ReadStreamClientCallBack :: proc( stream: ReadStreamRef, type: StreamEventType, clientCallBackInfo: rawptr )
  // Callback invoked by `CoreFoundation` for run loop observer. Keep the context pointer valid until the callback is unregistered.
  RunLoopObserverCallBack :: proc( observer: RunLoopObserverRef, activity: RunLoopActivity, info: rawptr )
  // Callback invoked by `CoreFoundation` for run loop timer. Keep the context pointer valid until the callback is unregistered.
  RunLoopTimerCallBack :: proc( timer: RunLoopTimerRef, info: rawptr )
  // Callback invoked by `CoreFoundation` for set. Keep the context pointer valid until the callback is unregistered.
  SetApplierFunction :: proc( value: rawptr, _context: rawptr )
  // Callback invoked by `CoreFoundation` for set copy description. Keep the context pointer valid until the callback is unregistered.
  SetCopyDescriptionCallBack :: proc( value: rawptr ) -> StringRef
  // Callback invoked by `CoreFoundation` for set equal. Keep the context pointer valid until the callback is unregistered.
  SetEqualCallBack :: proc( value1: rawptr, value2: rawptr ) -> Boolean
  // Callback invoked by `CoreFoundation` for set hash. Keep the context pointer valid until the callback is unregistered.
  SetHashCallBack :: proc( value: rawptr ) -> HashCode
  // Callback invoked by `CoreFoundation` for set release. Keep the context pointer valid until the callback is unregistered.
  SetReleaseCallBack :: proc( allocator: AllocatorRef, value: rawptr )
  // Callback invoked by `CoreFoundation` for set retain. Keep the context pointer valid until the callback is unregistered.
  SetRetainCallBack :: proc( allocator: AllocatorRef, value: rawptr ) -> rawptr
  // Callback invoked by `CoreFoundation` for socket. Keep the context pointer valid until the callback is unregistered.
  SocketCallBack :: proc( s: SocketRef, type: SocketCallBackType, address: DataRef, data: rawptr, info: rawptr )
  // String copy to odin string for `sys.darwin.CoreFoundation`. Usage: `darwin_CoreFoundation.StringCopyToOdinString(allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/CoreFoundation/CoreFoundation.odin#L49)
  StringCopyToOdinString :: proc( theString: StringRef, allocator := context.allocator ) -> (str: string, ok: bool)
  // Callback invoked by `CoreFoundation` for tree. Keep the context pointer valid until the callback is unregistered.
  TreeApplierFunction :: proc( value: rawptr, _context: rawptr )
  // Callback invoked by `CoreFoundation` for tree copy description. Keep the context pointer valid until the callback is unregistered.
  TreeCopyDescriptionCallBack :: proc( info: rawptr ) -> StringRef
  // Callback invoked by `CoreFoundation` for tree release. Keep the context pointer valid until the callback is unregistered.
  TreeReleaseCallBack :: proc( info: rawptr )
  // Callback invoked by `CoreFoundation` for tree retain. Keep the context pointer valid until the callback is unregistered.
  TreeRetainCallBack :: proc( info: rawptr ) -> rawptr
  // Callback invoked by `CoreFoundation` for user notification. Keep the context pointer valid until the callback is unregistered.
  UserNotificationCallBack :: proc( userNotification: UserNotificationRef, responseFlags: OptionFlags )
  // Callback invoked by `CoreFoundation` for write stream client. Keep the context pointer valid until the callback is unregistered.
  WriteStreamClientCallBack :: proc( stream: WriteStreamRef, type: StreamEventType, clientCallBackInfo: rawptr )
  // Dispatch function t for `sys.darwin.CoreFoundation`. Import `core:sys/darwin/CoreFoundation` to use this operation.
  dispatch_function_t :: proc( _0: rawptr )
  // OS function t for `sys.darwin.CoreFoundation`. Import `core:sys/darwin/CoreFoundation` to use this operation.
  os_function_t :: proc( _0: rawptr )
  // OS workgroup working arena destructor t for `sys.darwin.CoreFoundation`. Import `core:sys/darwin/CoreFoundation` to use this operation.
  os_workgroup_working_arena_destructor_t :: proc( _0: rawptr )
