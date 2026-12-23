import 'dart:io';

/// The means to execute a program.
///
/// Use the static start and run methods to start a new process. The run method executes the process non-interactively to completion. In contrast, the start method allows your code to interact with the running process.
class Process {

  /// A `Future` which completes with the exit code of the process when the process completes.
  ///
  /// The exit code is not available for processes running with ProcessStartMode.detached or ProcessStartMode.detachedWithStdio and the getter will throw StateError if it is used.
  Future<int> exitCode;

  /// Kills the process.
  ///
  /// Where possible, sends the `signal` to the process. This includes Linux and OS X. The default signal is ProcessSignal.sigterm which will normally terminate the process.
  bool kill([ ProcessSignal signal = ProcessSignal.sigterm ]);

  /// Kills the process with id `pid`.
  ///
  /// Where possible, sends the `signal` to the process with id `pid`. This includes Linux and OS X. The default signal is ProcessSignal.sigterm which will normally terminate the process.
  static bool killPid(int pid, [ ProcessSignal signal = ProcessSignal.sigterm ]);

  /// The process id of the process.
  int pid;

  /// Starts a process and runs it non-interactively to completion. The process run is `executable` with the specified `arguments`.
  ///
  /// Using an absolute path for `executable` is recommended since resolving the `executable` path is platform-specific. On Fuchsia and Windows, both any `PATH` set in the `environment` map parameter and the path set in `workingDirectory` parameter are ignored for the purposes of resolving the `executable` path. On Mac, a relative `executable` path containing a `/` (e.g. `./tool` or `bin/tool`) is resolved against `workingDirectory`, while an `executable` which is just a file name (e.g. `tool`) is looked up using the `PATH` of the parent process.
  static Future<ProcessResult> run(String executable, List<String> arguments, { String? workingDirectory, Map<String, String>? environment, bool includeParentEnvironment = true, bool runInShell = false, Encoding? stdoutEncoding = systemEncoding, Encoding? stderrEncoding = systemEncoding, });

  /// Starts a process and runs it to completion. This is a synchronous call and will block until the child process terminates.
  ///
  /// The arguments are the same as for Process.run.
  static ProcessResult runSync(String executable, List<String> arguments, { String? workingDirectory, Map<String, String>? environment, bool includeParentEnvironment = true, bool runInShell = false, Encoding? stdoutEncoding = systemEncoding, Encoding? stderrEncoding = systemEncoding, });

  /// Starts a process running the `executable` with the specified `arguments`.
  ///
  /// Returns a `Future<Process>` that completes with a Process instance when the process has been successfully started. That Process object can be used to interact with the process. If the process cannot be started the returned Future completes with an exception.
  static Future<Process> start(String executable, List<String> arguments, { String? workingDirectory, Map<String, String>? environment, bool includeParentEnvironment = true, bool runInShell = false, ProcessStartMode mode = ProcessStartMode.normal, });

  /// The standard error stream of the process as a `Stream`.
  ///
  /// NOTE: `stdin`, `stdout`, and `stderr` are implemented using pipes between the parent process and the spawned subprocess. These pipes have limited capacity. If the subprocess writes to stderr or stdout in excess of that limit without the output being read, the subprocess blocks waiting for the pipe buffer to accept more data. For example:
  Stream<List<int>> stderr;

  /// The standard input stream of the process as an IOSink.
  IOSink stdin;

  /// The standard output stream of the process as a `Stream`.
  ///
  /// NOTE: `stdin`, `stdout`, and `stderr` are implemented using pipes between the parent process and the spawned subprocess. These pipes have limited capacity. If the subprocess writes to stderr or stdout in excess of that limit without the output being read, the subprocess blocks waiting for the pipe buffer to accept more data. For example:
  Stream<List<int>> stdout;

}
