import "core:sys/darwin/CoreText"

// Use `import "core:sys/darwin/CoreText"` for core text support. The module provides `FontCollectionSortDescriptorsCallback`, `RunDelegateDeallocateCallback`, `RunDelegateGetAscentCallback` and `RunDelegateGetDescentCallback`.
package darwin_CoreText
  // Callback invoked by `CoreText` for font collection sort descriptors. Keep the context pointer valid until the callback is unregistered.
  FontCollectionSortDescriptorsCallback :: proc( first: FontDescriptorRef, second: FontDescriptorRef, refCon: rawptr ) -> CF.ComparisonResult
  // Callback invoked by `CoreText` for run delegate deallocate. Keep the context pointer valid until the callback is unregistered.
  RunDelegateDeallocateCallback :: proc( refCon: rawptr )
  // Callback invoked by `CoreText` for run delegate get ascent. Keep the context pointer valid until the callback is unregistered.
  RunDelegateGetAscentCallback :: proc( refCon: rawptr ) -> CG.Float
  // Callback invoked by `CoreText` for run delegate get descent. Keep the context pointer valid until the callback is unregistered.
  RunDelegateGetDescentCallback :: proc( refCon: rawptr ) -> CG.Float
  // Callback invoked by `CoreText` for run delegate get width. Keep the context pointer valid until the callback is unregistered.
  RunDelegateGetWidthCallback :: proc( refCon: rawptr ) -> CG.Float
