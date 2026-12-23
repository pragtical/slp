/// Interact with developer tools such as the debugger and inspector.
///
/// This is a specialized library intended for interacting with the Dart runtime programmatically for debugging and inspection. Sample uses include advanced debugging, and creating developer tools.
library developer;

import 'dart:developer';

/// A service protocol extension handler. Registered with registerExtension.
///
/// Must complete to a ServiceExtensionResponse. `method` is the method name of the service protocol request, and `parameters` is a map holding the parameters to the service protocol request.
typedef ServiceExtensionHandler = Future<ServiceExtensionResponse> Function(String method, Map<String, String> parameters);

/// Declared by `dart:developer`. Use `typedef TimelineAsyncFunction = Future Function();`.
typedef TimelineAsyncFunction = Future Function();

/// A typedef for the function argument to Timeline.timeSync.
typedef TimelineSyncFunction = T Function();

/// Records the data associated with an HTTP request for profiling purposes.
///
/// This function should never be called directly. Instead, use package:http_profile.
void addHttpClientProfilingData(Map<String, dynamic> requestProfile);

/// If `when` is true, stop the program as if a breakpoint were hit at the following statement.
///
/// Returns the value of `when`. Some debuggers may display `message`.
bool debugger({ bool when = true, String? message, });

/// Whether the "Extension" stream currently has at least one listener.
///
/// A client of the VM service can register as a listener on the extension stream using `listenStream` method. The extension stream has a listener while at least one such client has registered as a listener, and has not yet disconnected again.
bool extensionStreamHasListener;

/// Returns the current UserTag for the isolate.
UserTag getCurrentTag();

/// Returns the data added through addHttpClientProfilingData.
///
/// This function is only meant for use by networking profilers and the format of the returned data may change over time.
List<Map<String, dynamic>> getHttpClientProfilingData();

/// Send a reference to `object` to any attached debuggers.
///
/// Debuggers may open an inspector on the object. Returns the argument.
Object? inspect(Object? object);

/// Emit a log event, which can can viewed using the DevTools Logging view.
///
/// This function was designed to map closely to the logging information collected by `package:logging`.
void log(String message, { DateTime? time, int? sequenceNumber, int level = 0, String name = '', Zone? zone, Object? error, StackTrace? stackTrace, });

/// Post an event of `eventKind` with payload of `eventData` to the "Extension" event stream.
///
/// If extensionStreamHasListener is false, this method is a no-op. Override `stream` to set the destination stream that the event should be posted to. The `stream` may not start with an underscore or be a core VM Service stream.
void postEvent(String eventKind, Map eventData, { @Since.new('3.0 ') String stream = 'Extension', });

/// Current reachability barrier state.
///
/// A reachability barrier state that provides a way to synchronize on reachability. At value 'x', any object that became unreachable during 'value' < 'x' has been collected and any associated finalizers have been scheduled for execution, i.e. the non-execution of a finalizer reliably indicates the object is still reachable in the previous barrier state.
int reachabilityBarrier;

/// Register a ServiceExtensionHandler that will be invoked in this isolate for `method`. NOTE: Service protocol extensions must be registered in each isolate.
///
/// NOTE: `method` must begin with 'ext.' and you should use the following structure to avoid conflicts with other packages: 'ext.package.command'. That is, immediately following the 'ext.' prefix, should be the registering package name followed by another period ('.') and then the command name. For example: 'ext.dart.io.getOpenFiles'.
void registerExtension(String method, ServiceExtensionHandler handler);
