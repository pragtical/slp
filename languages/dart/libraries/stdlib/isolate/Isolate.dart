import 'dart:isolate';

/// An isolated Dart execution context.
///
/// All Dart code runs in an isolate, and code can access classes and values only from the same isolate. Different isolates can communicate by sending values through ports (see ReceivePort, SendPort).
class Isolate {

  /// Creates a new Isolate object with a restricted set of capabilities.
  ///
  /// The port should be a control port for an isolate, as taken from another `Isolate` object.
  Isolate(SendPort controlPort, { Capability? pauseCapability, Capability? terminateCapability, });

  /// Requests that uncaught errors of the isolate are sent back to `port`.
  ///
  /// The errors are sent back as two-element lists. The first element is a `String` representation of the error, usually created by calling `toString` on the error. The second element is a `String` representation of an accompanying stack trace, or `null` if no stack trace was provided. To convert this back to a StackTrace object, use StackTrace.fromString.
  void addErrorListener(SendPort port);

  /// Requests an exit message on `responsePort` when the isolate terminates.
  ///
  /// The isolate will send `response` as a message on `responsePort` as the last thing before it terminates. It will run no further code after the message has been sent.
  void addOnExitListener(SendPort responsePort, { Object? response, });

  /// Argument to `ping` and `kill`: Ask for action before the next event.
  static const int beforeNextEvent;

  /// Control port used to send control messages to the isolate.
  ///
  /// The control port identifies the isolate.
  SendPort controlPort;

  /// An Isolate object representing the current isolate.
  ///
  /// The current isolate for code using current is the isolate running the code.
  Isolate current;

  /// The name of the Isolate displayed for debug purposes.
  ///
  /// This can be set using the `debugName` parameter in spawn and spawnUri.
  String? debugName;

  /// Returns a broadcast stream of uncaught errors from the isolate.
  ///
  /// Each error is provided as an error event on the stream.
  Stream errors;

  /// Terminates the current isolate synchronously.
  ///
  /// This operation is potentially dangerous and should be used judiciously. The isolate stops operating immediately. It throws if the optional `message` does not adhere to the limitations on what can be sent from one isolate to another (see SendPort.send for more details). It also throws if a `finalMessagePort` is associated with an isolate spawned outside of current isolate group, spawned via spawnUri. Please refer to isolate group for more details about isolate groups.
  static Never exit([ SendPort? finalMessagePort, Object? message ]);

  /// Argument to `ping` and `kill`: Ask for immediate action.
  static const int immediate;

  /// Requests the isolate to shut down.
  ///
  /// The isolate is requested to terminate itself. The `priority` argument specifies when this must happen.
  void kill({ int priority = beforeNextEvent, });

  /// The location of the package configuration file of the current isolate.
  ///
  /// If the isolate was spawned without specifying its package configuration file then the returned value is `null`.
  Future<Uri?> packageConfig;

  /// The location of the package configuration file of the current isolate.
  ///
  /// If the isolate was spawned without specifying its package configuration file then the returned value is `null`.
  Uri? packageConfigSync;

  /// Requests the isolate to pause.
  ///
  /// When the isolate receives the pause command, it stops processing events from the event loop queue. It may still add new events to the queue in response to, e.g., timers or receive-port messages. When the isolate is resumed, it starts handling the already enqueued events.
  Capability pause([ Capability? resumeCapability ]);

  /// Capability granting the ability to pause the isolate.
  ///
  /// This capability is required by pause. If the capability is `null`, or if it is not the correct pause capability of the isolate identified by controlPort, then calls to pause will have no effect.
  Capability? pauseCapability;

  /// Requests that the isolate send `response` on the `responsePort`.
  ///
  /// The `response` object must follow the same restrictions as enforced by SendPort.send when sending to an isolate from another isolate group; only simple values that can be sent to all isolates, like `null`, booleans, numbers or strings, are allowed.
  void ping(SendPort responsePort, { Object? response, int priority = immediate, });

  /// Stops listening for uncaught errors from the isolate.
  ///
  /// Requests for the isolate to not send uncaught errors on `port`. If the isolate isn't expecting to send uncaught errors on `port`, because the port hasn't been added using addErrorListener, or because it has already been removed, the request is ignored.
  void removeErrorListener(SendPort port);

  /// Stops listening for exit messages from the isolate.
  ///
  /// Requests for the isolate to not send exit messages on `responsePort`. If the isolate isn't expecting to send exit messages on `responsePort`, because the port hasn't been added using addOnExitListener, or because it has already been removed, the request is ignored.
  void removeOnExitListener(SendPort responsePort);

  /// Resolves a `package:` URI to its actual location.
  ///
  /// Returns the actual location of the file or directory specified by the `packageUri` `package:` URI.
  static Future<Uri?> resolvePackageUri(Uri packageUri);

  /// Resolves a `package:` URI to its actual location.
  ///
  /// Returns the actual location of the file or directory specified by the `packageUri` `package:` URI.
  static Uri? resolvePackageUriSync(Uri packageUri);

  /// Resumes a paused isolate.
  ///
  /// Sends a message to an isolate requesting that it ends a pause that was previously requested.
  void resume(Capability resumeCapability);

  /// Runs `computation` in a new isolate and returns the result.
  ///
  /// If `computation` is asynchronous (returns a `Future<R>`) then that future is awaited in the new isolate, completing the entire asynchronous computation, before returning the result.
  ///
  /// Available since Dart 2.19.
  static Future<R> run<R>(FutureOr<R> computation(), { String? debugName, });

  /// Sets whether uncaught errors will terminate the isolate.
  ///
  /// If errors are fatal, any uncaught error will terminate the isolate event loop and shut down the isolate.
  void setErrorsFatal(bool errorsAreFatal);

  /// Spawns an isolate that shares the same code as the current isolate.
  ///
  /// The argument `entryPoint` specifies the initial function to call in the spawned isolate. The entry-point function is invoked in the new isolate with `message` as the only argument.
  static Future<Isolate> spawn<T>(void entryPoint( T message ), T message, { bool paused = false, bool errorsAreFatal = true, SendPort? onExit, SendPort? onError, String? debugName, });

  /// Spawns an isolate running the script file specified by `uri`.
  ///
  /// Creates and spawns a new isolate that runs the Dart program which has the `uri` file as the entry point that provides the `main` method. The new isolate belongs to a new isolate group, different from the isolate group of the spawning isolate.
  static Future<Isolate> spawnUri(Uri uri, List<String> args, dynamic message, { bool paused = false, SendPort? onExit, SendPort? onError, bool errorsAreFatal = true, bool? checked, Map<String, String>? environment, @Deprecated('The packages&#47; dir is not supported in Dart 2') Uri? packageRoot, Uri? packageConfig, bool automaticPackageResolution = false, String? debugName, });

  /// Capability granting the ability to terminate the isolate.
  ///
  /// This capability is required by kill and setErrorsFatal. If the capability is `null`, or if it is not the correct termination capability of the isolate identified by controlPort, then calls to those methods will have no effect.
  Capability? terminateCapability;

}
