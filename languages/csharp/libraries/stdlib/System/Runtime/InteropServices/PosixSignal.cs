using System.Runtime.InteropServices;

/// <summary>Specifies a POSIX signal number.</summary>
public enum PosixSignal {

  /// <summary>Read `PosixSignal.SIGKILL` as a `PosixSignal` value.</summary>
  SIGKILL,

  /// <summary>Stop typed at terminal</summary>
  SIGTSTP,

  /// <summary>Terminal output for background process</summary>
  SIGTTOU,

  /// <summary>Terminal input for background process</summary>
  SIGTTIN,

  /// <summary>Window resized</summary>
  SIGWINCH,

  /// <summary>Continue if stopped</summary>
  SIGCONT,

  /// <summary>Child stopped</summary>
  SIGCHLD,

  /// <summary>Termination</summary>
  SIGTERM,

  /// <summary>Quit</summary>
  SIGQUIT,

  /// <summary>Interrupt</summary>
  SIGINT,

  /// <summary>Hangup</summary>
  SIGHUP,
}
