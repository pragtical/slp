import 'dart:io';

/// On Posix systems, ProcessSignal is used to send a specific signal to a child process, see `Process.kill`.
///
/// Some ProcessSignals can also be watched, as a way to intercept the default signal handler and implement another. See ProcessSignal.watch for more information.
class ProcessSignal {

  /// The POSIX-standardized name of the signal e.g. ProcessSignal.name will be "SIGHUP" for ProcessSignal.sighup.
  String name;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigabrt;` on `ProcessSignal`.
  static const ProcessSignal sigabrt;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigalrm;` on `ProcessSignal`.
  static const ProcessSignal sigalrm;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigbus;` on `ProcessSignal`.
  static const ProcessSignal sigbus;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigchld;` on `ProcessSignal`.
  static const ProcessSignal sigchld;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigcont;` on `ProcessSignal`.
  static const ProcessSignal sigcont;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigfpe;` on `ProcessSignal`.
  static const ProcessSignal sigfpe;

  /// Declared by `dart:io`. Use `static const ProcessSignal sighup;` on `ProcessSignal`.
  static const ProcessSignal sighup;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigill;` on `ProcessSignal`.
  static const ProcessSignal sigill;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigint;` on `ProcessSignal`.
  static const ProcessSignal sigint;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigkill;` on `ProcessSignal`.
  static const ProcessSignal sigkill;

  /// The numeric constant for the signal e.g. ProcessSignal.signalNumber will be 1 for ProcessSignal.sighup on most platforms.
  int signalNumber;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigpipe;` on `ProcessSignal`.
  static const ProcessSignal sigpipe;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigpoll;` on `ProcessSignal`.
  static const ProcessSignal sigpoll;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigprof;` on `ProcessSignal`.
  static const ProcessSignal sigprof;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigquit;` on `ProcessSignal`.
  static const ProcessSignal sigquit;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigsegv;` on `ProcessSignal`.
  static const ProcessSignal sigsegv;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigstop;` on `ProcessSignal`.
  static const ProcessSignal sigstop;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigsys;` on `ProcessSignal`.
  static const ProcessSignal sigsys;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigterm;` on `ProcessSignal`.
  static const ProcessSignal sigterm;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigtrap;` on `ProcessSignal`.
  static const ProcessSignal sigtrap;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigtstp;` on `ProcessSignal`.
  static const ProcessSignal sigtstp;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigttin;` on `ProcessSignal`.
  static const ProcessSignal sigttin;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigttou;` on `ProcessSignal`.
  static const ProcessSignal sigttou;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigurg;` on `ProcessSignal`.
  static const ProcessSignal sigurg;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigusr1;` on `ProcessSignal`.
  static const ProcessSignal sigusr1;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigusr2;` on `ProcessSignal`.
  static const ProcessSignal sigusr2;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigvtalrm;` on `ProcessSignal`.
  static const ProcessSignal sigvtalrm;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigwinch;` on `ProcessSignal`.
  static const ProcessSignal sigwinch;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigxcpu;` on `ProcessSignal`.
  static const ProcessSignal sigxcpu;

  /// Declared by `dart:io`. Use `static const ProcessSignal sigxfsz;` on `ProcessSignal`.
  static const ProcessSignal sigxfsz;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Watch for process signals.
  ///
  /// The following ProcessSignals can be listened to:
  Stream<ProcessSignal> watch();

}
