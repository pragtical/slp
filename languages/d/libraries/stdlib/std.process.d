import std.process;

/// Waits for the process associated with `pid` to terminate, and returns its exit status.
int wait(Pid pid);

/// A non-blocking version of `wait`.
auto tryWait(Pid pid);

/// Attempts to terminate the process associated with `pid`.
void kill(Pid pid);

/// Attempts to terminate the process associated with `pid`.
void kill(Pid pid, int codeOrSignal);
/// Open a pair of streams connected by a pipe. Close the write end to let readers observe end of input. `pipe(pidPipe) == 0`.
Pipe pipe();
/// Open a pair of streams connected by a pipe. Close the write end to let readers observe end of input. `pipe(pidPipe) == 0`.
Pipe pipe();

/// Escapes an argv-style argument array to be used with `spawnShell`, `pipeShell` or `executeShell`. --- string url = "http://dlang.org/"; executeShell(escapeShellCommand("wget", url, "-O", "dlang-index.html")); ---
string escapeShellCommand(scope const(char[])[] args...);
/// Quote one command-line argument using Windows argument splitting rules, preserving embedded quotes and backslashes.
string escapeWindowsArgument(scope const(char)[] arg);

/// Escapes a filename to be used for shell redirection with `spawnShell`, `pipeShell` or `executeShell`.
string escapeShellFileName(scope const(char)[] fileName);

/// Start a child process and return its PID. Use `wait` to obtain the exit status. Supply a list for a program with arguments.
Pid spawnProcess(scope const(char[])[] args, File stdin = std.stdio.stdin, File stdout = std.stdio.stdout, File stderr = std.stdio.stderr, const string[string] env = null, Config config = Config.none, scope const char[] workDir = null);

/// Start a child process and return its PID. Use `wait` to obtain the exit status. Supply a list for a program with arguments.
Pid spawnProcess(scope const(char[])[] args, const string[string] env, Config config = Config.none, scope const(char)[] workDir = null);

/// Start a child process and return its PID. Use `wait` to obtain the exit status. Supply a list for a program with arguments.
Pid spawnProcess(scope const(char)[] program, File stdin = std.stdio.stdin, File stdout = std.stdio.stdout, File stderr = std.stdio.stderr, const string[string] env = null, Config config = Config.none, scope const(char)[] workDir = null);

/// Start a child process and return its PID. Use `wait` to obtain the exit status. Supply a list for a program with arguments.
Pid spawnProcess(scope const(char)[] program, const string[string] env, Config config = Config.none, scope const(char)[] workDir = null);

/// Start a shell command asynchronously and return its PID. Pass only trusted shell text. Use `wait` to collect the result.
Pid spawnShell(scope const(char)[] command, File stdin = std.stdio.stdin, File stdout = std.stdio.stdout, File stderr = std.stdio.stderr, scope const string[string] env = null, Config config = Config.none, scope const(char)[] workDir = null, scope string shellPath = nativeShell);

/// Start a shell command asynchronously and return its PID. Pass only trusted shell text. Use `wait` to collect the result.
Pid spawnShell(scope const(char)[] command, scope const string[string] env, Config config = Config.none, scope const(char)[] workDir = null, scope string shellPath = nativeShell);

/// Run a program with redirected streams. Read the requested output pipes before waiting for the child to finish.
ProcessPipes pipeProcess(scope const(char[])[] args, Redirect redirect = Redirect.all, const string[string] env = null, Config config = Config.none, scope const(char)[] workDir = null);

/// Run a program with redirected streams. Read the requested output pipes before waiting for the child to finish.
ProcessPipes pipeProcess(scope const(char)[] program, Redirect redirect = Redirect.all, const string[string] env = null, Config config = Config.none, scope const(char)[] workDir = null);

/// Start a trusted shell command with redirected streams. Use the result's PID and streams to communicate with the child.
ProcessPipes pipeShell(scope const(char)[] command, Redirect redirect = Redirect.all, const string[string] env = null, Config config = Config.none, scope const(char)[] workDir = null, string shellPath = nativeShell);

/// Run a program synchronously. Inspect the returned `status` and captured `output`. Pass an argument list to keep arguments separate.
auto execute(scope const(char[])[] args, const string[string] env = null, Config config = Config.none, size_t maxOutput = size_t.max, scope const(char)[] workDir = null);

/// Run a program synchronously. Inspect the returned `status` and captured `output`. Pass an argument list to keep arguments separate.
auto execute(scope const(char)[] program, const string[string] env = null, Config config = Config.none, size_t maxOutput = size_t.max, scope const(char)[] workDir = null);

/// Run trusted shell text and collect the exit status and output. Use `execute` for a program with a separate argument list.
auto executeShell(scope const(char)[] command, const string[string] env = null, Config config = Config.none, size_t maxOutput = size_t.max, scope const(char)[] workDir = null, string shellPath = nativeShell);
