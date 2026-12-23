import "core:sys/darwin/CoreGraphics"

// Use `import "core:sys/darwin/CoreGraphics"` for core graphics support. The module provides `BitmapContextReleaseDataCallback`, `DataConsumerPutBytesCallback`, `DataConsumerReleaseInfoCallback` and `DataProviderGetBytesAtPositionCallback`.
package darwin_CoreGraphics
  // Callback invoked by `CoreGraphics` for bitmap context release data. Keep the context pointer valid until the callback is unregistered.
  BitmapContextReleaseDataCallback :: proc( releaseInfo: rawptr, data: rawptr )
  // Callback invoked by `CoreGraphics` for data consumer put bytes. Keep the context pointer valid until the callback is unregistered.
  DataConsumerPutBytesCallback :: proc( info: rawptr, buffer: rawptr, count: cffi.size_t ) -> cffi.size_t
  // Callback invoked by `CoreGraphics` for data consumer release info. Keep the context pointer valid until the callback is unregistered.
  DataConsumerReleaseInfoCallback :: proc( info: rawptr )
  // Callback invoked by `CoreGraphics` for data provider get bytes at position. Keep the context pointer valid until the callback is unregistered.
  DataProviderGetBytesAtPositionCallback :: proc( info: rawptr, buffer: rawptr, pos: posix.off_t, cnt: cffi.size_t ) -> cffi.size_t
  // Callback invoked by `CoreGraphics` for data provider get bytes. Keep the context pointer valid until the callback is unregistered.
  DataProviderGetBytesCallback :: proc( info: rawptr, buffer: rawptr, count: cffi.size_t ) -> cffi.size_t
  // Callback invoked by `CoreGraphics` for data provider release data. Keep the context pointer valid until the callback is unregistered.
  DataProviderReleaseDataCallback :: proc( info: rawptr, data: rawptr, size: cffi.size_t )
  // Callback invoked by `CoreGraphics` for data provider release info. Keep the context pointer valid until the callback is unregistered.
  DataProviderReleaseInfoCallback :: proc( info: rawptr )
  // Callback invoked by `CoreGraphics` for data provider rewind. Keep the context pointer valid until the callback is unregistered.
  DataProviderRewindCallback :: proc( info: rawptr )
  // Callback invoked by `CoreGraphics` for data provider skip forward. Keep the context pointer valid until the callback is unregistered.
  DataProviderSkipForwardCallback :: proc( info: rawptr, count: posix.off_t ) -> posix.off_t
  // Callback invoked by `CoreGraphics` for error. Keep the context pointer valid until the callback is unregistered.
  ErrorCallback :: proc()
  // Callback invoked by `CoreGraphics` for function evaluate. Keep the context pointer valid until the callback is unregistered.
  FunctionEvaluateCallback :: proc( info: rawptr, _in: ^Float, out: ^Float )
  // Callback invoked by `CoreGraphics` for function release info. Keep the context pointer valid until the callback is unregistered.
  FunctionReleaseInfoCallback :: proc( info: rawptr )
  // Callback invoked by `CoreGraphics` for PDF dictionary. Keep the context pointer valid until the callback is unregistered.
  PDFDictionaryApplierFunction :: proc( key: cstring, value: PDFObjectRef, info: rawptr )
  // Callback invoked by `CoreGraphics` for PDF operator. Keep the context pointer valid until the callback is unregistered.
  PDFOperatorCallback :: proc( scanner: PDFScannerRef, info: rawptr )
  // Callback invoked by `CoreGraphics` for path. Keep the context pointer valid until the callback is unregistered.
  PathApplierFunction :: proc( info: rawptr, element: ^PathElement )
  // Callback invoked by `CoreGraphics` for pattern draw pattern. Keep the context pointer valid until the callback is unregistered.
  PatternDrawPatternCallback :: proc( info: rawptr, _context: ContextRef )
  // Callback invoked by `CoreGraphics` for pattern release info. Keep the context pointer valid until the callback is unregistered.
  PatternReleaseInfoCallback :: proc( info: rawptr )
