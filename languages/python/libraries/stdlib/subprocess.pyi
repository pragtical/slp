"""
Subprocesses with accessible I/O streams
"""

class CompletedProcess:
  """
  A process that has finished running.
  """

  args: Any
  """
  The arguments used to launch the process. This may be a list or a string.
  """

  returncode: int
  """
  Exit status of the child process. Typically, an exit status of 0 indicates that it ran successfully.
  """

  stdout: _T
  """
  Captured stdout from the child process. A bytes sequence, or a string if
  """

  stderr: _T
  """
  Captured stderr from the child process. A bytes sequence, or a string if
  """

  def check_returncode(self) -> None:
    """
    Raise CalledProcessError if the exit code is non-zero.
    """
    ...

def run(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: Literal[True] | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, capture_output: bool=False, check: bool=False, encoding: str | None=None, errors: str | None=None, input: str | None=None, text: Literal[True], timeout: float | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> CompletedProcess[str]:
  """
  Run command with arguments and return a CompletedProcess instance.
  """
  ...

def run(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, capture_output: bool=False, check: bool=False, encoding: str, errors: str | None=None, input: str | None=None, text: bool | None=None, timeout: float | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> CompletedProcess[str]:
  """
  Run command with arguments and return a CompletedProcess instance.
  """
  ...

def run(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, capture_output: bool=False, check: bool=False, encoding: str | None=None, errors: str, input: str | None=None, text: bool | None=None, timeout: float | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> CompletedProcess[str]:
  """
  Run command with arguments and return a CompletedProcess instance.
  """
  ...

def run(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, *, universal_newlines: Literal[True], startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), capture_output: bool=False, check: bool=False, encoding: str | None=None, errors: str | None=None, input: str | None=None, text: Literal[True] | None=None, timeout: float | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> CompletedProcess[str]:
  """
  Run command with arguments and return a CompletedProcess instance.
  """
  ...

def run(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: Literal[False] | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, capture_output: bool=False, check: bool=False, encoding: None=None, errors: None=None, input: ReadableBuffer | None=None, text: Literal[False] | None=None, timeout: float | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> CompletedProcess[bytes]:
  """
  Run command with arguments and return a CompletedProcess instance.
  """
  ...

def run(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, capture_output: bool=False, check: bool=False, encoding: str | None=None, errors: str | None=None, input: _InputString | None=None, text: bool | None=None, timeout: float | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> CompletedProcess[Any]:
  """
  Run command with arguments and return a CompletedProcess instance.
  """
  ...

def run(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: Literal[True] | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, capture_output: bool=False, check: bool=False, encoding: str | None=None, errors: str | None=None, input: str | None=None, text: Literal[True], timeout: float | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> CompletedProcess[str]:
  """
  Run command with arguments and return a CompletedProcess instance.
  """
  ...

def run(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, capture_output: bool=False, check: bool=False, encoding: str, errors: str | None=None, input: str | None=None, text: bool | None=None, timeout: float | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> CompletedProcess[str]:
  """
  Run command with arguments and return a CompletedProcess instance.
  """
  ...

def run(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, capture_output: bool=False, check: bool=False, encoding: str | None=None, errors: str, input: str | None=None, text: bool | None=None, timeout: float | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> CompletedProcess[str]:
  """
  Run command with arguments and return a CompletedProcess instance.
  """
  ...

def run(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, *, universal_newlines: Literal[True], startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), capture_output: bool=False, check: bool=False, encoding: str | None=None, errors: str | None=None, input: str | None=None, text: Literal[True] | None=None, timeout: float | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> CompletedProcess[str]:
  """
  Run command with arguments and return a CompletedProcess instance.
  """
  ...

def run(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: Literal[False] | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, capture_output: bool=False, check: bool=False, encoding: None=None, errors: None=None, input: ReadableBuffer | None=None, text: Literal[False] | None=None, timeout: float | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> CompletedProcess[bytes]:
  """
  Run command with arguments and return a CompletedProcess instance.
  """
  ...

def run(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, capture_output: bool=False, check: bool=False, encoding: str | None=None, errors: str | None=None, input: _InputString | None=None, text: bool | None=None, timeout: float | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> CompletedProcess[Any]:
  """
  Run command with arguments and return a CompletedProcess instance.
  """
  ...

def call(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, encoding: str | None=None, timeout: float | None=None, text: bool | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> int:
  """
  Run command with arguments. Wait for command to complete or for timeout seconds, then return the returncode attribute.
  """
  ...

def call(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, encoding: str | None=None, timeout: float | None=None, text: bool | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> int:
  """
  Run command with arguments. Wait for command to complete or for timeout seconds, then return the returncode attribute.
  """
  ...

def check_call(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), timeout: float | None=None, *, encoding: str | None=None, text: bool | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> int:
  """
  Run command with arguments. Wait for command to complete. If the exit code was zero then return, otherwise raise CalledProcessError. The CalledProcessError object will have the return code in the returncode attribute.
  """
  ...

def check_call(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stdout: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), timeout: float | None=None, *, encoding: str | None=None, text: bool | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> int:
  """
  Run command with arguments. Wait for command to complete. If the exit code was zero then return, otherwise raise CalledProcessError. The CalledProcessError object will have the return code in the returncode attribute.
  """
  ...

def check_output(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: Literal[True] | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, timeout: float | None=None, input: _InputString | None=None, encoding: str | None=None, errors: str | None=None, text: Literal[True], user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> str:
  """
  Run command with arguments and return its output.
  """
  ...

def check_output(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, timeout: float | None=None, input: _InputString | None=None, encoding: str, errors: str | None=None, text: bool | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> str:
  """
  Run command with arguments and return its output.
  """
  ...

def check_output(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, timeout: float | None=None, input: _InputString | None=None, encoding: str | None=None, errors: str, text: bool | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> str:
  """
  Run command with arguments and return its output.
  """
  ...

def check_output(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, *, universal_newlines: Literal[True], startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), timeout: float | None=None, input: _InputString | None=None, encoding: str | None=None, errors: str | None=None, text: Literal[True] | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> str:
  """
  Run command with arguments and return its output.
  """
  ...

def check_output(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: Literal[False] | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, timeout: float | None=None, input: _InputString | None=None, encoding: None=None, errors: None=None, text: Literal[False] | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> bytes:
  """
  Run command with arguments and return its output.
  """
  ...

def check_output(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, timeout: float | None=None, input: _InputString | None=None, encoding: str | None=None, errors: str | None=None, text: bool | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1, process_group: int | None=None) -> Any:
  """
  Run command with arguments and return its output.
  """
  ...

def check_output(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: Literal[True] | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, timeout: float | None=None, input: _InputString | None=None, encoding: str | None=None, errors: str | None=None, text: Literal[True], user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> str:
  """
  Run command with arguments and return its output.
  """
  ...

def check_output(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, timeout: float | None=None, input: _InputString | None=None, encoding: str, errors: str | None=None, text: bool | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> str:
  """
  Run command with arguments and return its output.
  """
  ...

def check_output(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, timeout: float | None=None, input: _InputString | None=None, encoding: str | None=None, errors: str, text: bool | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> str:
  """
  Run command with arguments and return its output.
  """
  ...

def check_output(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, *, universal_newlines: Literal[True], startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), timeout: float | None=None, input: _InputString | None=None, encoding: str | None=None, errors: str | None=None, text: Literal[True] | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> str:
  """
  Run command with arguments and return its output.
  """
  ...

def check_output(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: Literal[False] | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, timeout: float | None=None, input: _InputString | None=None, encoding: None=None, errors: None=None, text: Literal[False] | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> bytes:
  """
  Run command with arguments and return its output.
  """
  ...

def check_output(args: _CMD, bufsize: int=-1, executable: StrOrBytesPath | None=None, stdin: _FILE=None, stderr: _FILE=None, preexec_fn: Callable[[], object] | None=None, close_fds: bool=True, shell: bool=False, cwd: StrOrBytesPath | None=None, env: _ENV | None=None, universal_newlines: bool | None=None, startupinfo: Any=None, creationflags: int=0, restore_signals: bool=True, start_new_session: bool=False, pass_fds: Collection[int]=(), *, timeout: float | None=None, input: _InputString | None=None, encoding: str | None=None, errors: str | None=None, text: bool | None=None, user: str | int | None=None, group: str | int | None=None, extra_groups: Iterable[str | int] | None=None, umask: int=-1, pipesize: int=-1) -> Any:
  """
  Run command with arguments and return its output.
  """
  ...

PIPE: int
"""
Special value that can be used as the *stdin*, *stdout* or *stderr* argument to `Popen` and indicates that a pipe to the standard stream should be opened.  Most useful with `Popen.communicate`.
"""

STDOUT: int
"""
Special value that can be used as the *stderr* argument to `Popen` and indicates that standard error should go into the same handle as standard output.
"""

DEVNULL: int
"""
Special value that can be used as the *stdin*, *stdout* or *stderr* argument to `Popen` and indicates that the special file `os.devnull` will be used.
"""

class SubprocessError(Exception):
  """
  Common base class for all non-exit exceptions.
  """

class TimeoutExpired(SubprocessError):
  """
  This exception is raised when the timeout expires while waiting for a child process.
  """

  cmd: Any
  """
  Command that was used to spawn the child process.
  """

  timeout: float
  """
  Timeout in seconds.
  """

  output: Any
  """
  Output of the child process if it was captured by `run` or
  """

  stdout: bytes | None
  """
  Alias for output, for symmetry with `stderr`.
  """

  stderr: bytes | None
  """
  Stderr output of the child process if it was captured by `run`. Otherwise, `None`.  This is always `bytes` when stderr output was captured regardless of the `text=True` setting.  It may remain `None` instead of `b''` when no stderr output was observed.
  """

class CalledProcessError(SubprocessError):
  """
  Raised when run() is called with check=True and the process returns a non-zero exit status.
  """

  returncode: int
  """
  Exit status of the child process, an integer.  If the process exited due to a signal, this will be the negative signal number.
  """

  cmd: Any
  """
  Command that was used to spawn the child process.
  """

  output: Any
  """
  Output of the child process if it was captured by `run` or
  """

  stdout: Any
  """
  Alias for output, for symmetry with `stderr`.
  """

  stderr: Any
  """
  Stderr output of the child process if it was captured by `run`. Otherwise, `None`.
  """

class Popen:
  """
  Execute a child program in a new process.
  """

  args: _CMD
  """
  The *args* argument as it was passed to `Popen` -- a sequence of program arguments or else a single string.
  """

  stdin: IO[Any] | None
  """
  If the *stdin* argument was `PIPE`, this attribute is a writeable stream object as returned by `open`. If the *encoding* or *errors* arguments were specified or the *text* or *universal_newlines* argument was `True`, the stream is a text stream, otherwise it is a byte stream. If the *stdin* argument was not `PIPE`, this attribute is `None`.
  """

  stdout: IO[Any] | None
  """
  If the *stdout* argument was `PIPE`, this attribute is a readable stream object as returned by `open`. Reading from the stream provides output from the child process. If the *encoding* or *errors* arguments were specified or the *text* or *universal_newlines* argument was `True`, the stream is a text stream, otherwise it is a byte stream. If the *stdout* argument was not `PIPE`, this attribute is `None`.
  """

  stderr: IO[Any] | None
  """
  If the *stderr* argument was `PIPE`, this attribute is a readable stream object as returned by `open`. Reading from the stream provides error output from the child process. If the *encoding* or *errors* arguments were specified or the *text* or *universal_newlines* argument was `True`, the stream is a text stream, otherwise it is a byte stream. If the *stderr* argument was not `PIPE`, this attribute is `None`.
  """

  pid: int
  """
  The process ID of the child process.
  """

  returncode: int | MaybeNone
  """
  The child return code. Initially `None`, `returncode` is set by a call to the `poll`, `wait`, or `communicate` methods if they detect that the process has terminated.
  """

  universal_newlines: bool
  """
  Read `value.universal_newlines` on a `Popen` instance. The annotated type is `bool`.
  """

  def poll(self) -> int | None:
    """
    Check if child process has terminated. Set and return returncode attribute.
    """
    ...

  def wait(self, timeout: float | None=None) -> int:
    """
    Wait for child process to terminate; returns self.returncode.
    """
    ...

  def communicate(self, input: AnyStr | None=None, timeout: float | None=None) -> tuple[AnyStr, AnyStr]:
    """
    Interact with process: Send data to stdin and close it. Read data from stdout and stderr, until end-of-file is reached. Wait for process to terminate.
    """
    ...

  def send_signal(self, sig: int) -> None:
    """
    Send a signal to the process.
    """
    ...

  def terminate(self) -> None:
    """
    Terminate the process with SIGTERM
    """
    ...

  def kill(self) -> None:
    """
    Kill the process with SIGKILL
    """
    ...

def getstatusoutput(cmd: _CMD, *, encoding: str | None=None, errors: str | None=None) -> tuple[int, str]:
  """
  Return (exitcode, output) of executing cmd in a shell.
  """
  ...

def getoutput(cmd: _CMD, *, encoding: str | None=None, errors: str | None=None) -> str:
  """
  Return output (stdout or stderr) of executing cmd in a shell.
  """
  ...

def getstatusoutput(cmd: _CMD) -> tuple[int, str]:
  """
  Return (exitcode, output) of executing cmd in a shell.
  """
  ...

def getoutput(cmd: _CMD) -> str:
  """
  Return output (stdout or stderr) of executing cmd in a shell.
  """
  ...

def list2cmdline(seq: Iterable[StrOrBytesPath]) -> str:
  """
  Translate a sequence of arguments into a command line string, using the same rules as the MS C runtime:
  """
  ...

class STARTUPINFO:
  """
  Partial support of the Windows STARTUPINFO _ structure is used for `Popen` creation.  The following attributes can be set by passing them as keyword-only arguments.
  """

  dwFlags: int
  """
  Read `value.dwFlags` on a `STARTUPINFO` instance. The annotated type is `int`.
  """

  hStdInput: Any | None
  """
  If `dwFlags` specifies `STARTF_USESTDHANDLES`, this attribute is the standard input handle for the process. If
  """

  hStdOutput: Any | None
  """
  If `dwFlags` specifies `STARTF_USESTDHANDLES`, this attribute is the standard output handle for the process. Otherwise, this attribute is ignored and the default for standard output is the console window's buffer.
  """

  hStdError: Any | None
  """
  If `dwFlags` specifies `STARTF_USESTDHANDLES`, this attribute is the standard error handle for the process. Otherwise, this attribute is ignored and the default for standard error is the console window's buffer.
  """

  wShowWindow: int
  """
  If dwFlags` specifies `STARTF_USESHOWWINDOW`, this attribute can be any of the values that can be specified in the `nCmdShow` parameter for the `ShowWindow__ function, except for `SW_SHOWDEFAULT`. Otherwise, this attribute is ignored.
  """

  lpAttributeList: Mapping[str, Any]
  """
  A dictionary of additional attributes for process creation as given in STARTUPINFOEX`, see `UpdateProcThreadAttribute _.
  """

  def copy(self) -> STARTUPINFO:
    """
    Copy using `STARTUPINFO`. The result is returned as `STARTUPINFO`.
    """
    ...

ABOVE_NORMAL_PRIORITY_CLASS: Any
"""
Declared as `ABOVE_NORMAL_PRIORITY_CLASS = 0x8000`. Use the symbolic name because values can differ between platforms or releases.
"""

BELOW_NORMAL_PRIORITY_CLASS: Any
"""
Declared as `BELOW_NORMAL_PRIORITY_CLASS = 0x4000`. Use the symbolic name because values can differ between platforms or releases.
"""

CREATE_BREAKAWAY_FROM_JOB: Any
"""
Declared as `CREATE_BREAKAWAY_FROM_JOB = 0x1000000`. Use the symbolic name because values can differ between platforms or releases.
"""

CREATE_DEFAULT_ERROR_MODE: Any
"""
Declared as `CREATE_DEFAULT_ERROR_MODE = 0x4000000`. Use the symbolic name because values can differ between platforms or releases.
"""

CREATE_NEW_CONSOLE: Any
"""
Declared as `CREATE_NEW_CONSOLE = 0x10`. Use the symbolic name because values can differ between platforms or releases.
"""

CREATE_NEW_PROCESS_GROUP: Any
"""
Declared as `CREATE_NEW_PROCESS_GROUP = 0x200`. Use the symbolic name because values can differ between platforms or releases.
"""

CREATE_NO_WINDOW: Any
"""
Declared as `CREATE_NO_WINDOW = 0x8000000`. Use the symbolic name because values can differ between platforms or releases.
"""

DETACHED_PROCESS: int
"""
Declared as `DETACHED_PROCESS = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

HIGH_PRIORITY_CLASS: Any
"""
Declared as `HIGH_PRIORITY_CLASS = 0x80`. Use the symbolic name because values can differ between platforms or releases.
"""

IDLE_PRIORITY_CLASS: Any
"""
Declared as `IDLE_PRIORITY_CLASS = 0x40`. Use the symbolic name because values can differ between platforms or releases.
"""

NORMAL_PRIORITY_CLASS: Any
"""
Declared as `NORMAL_PRIORITY_CLASS = 0x20`. Use the symbolic name because values can differ between platforms or releases.
"""

REALTIME_PRIORITY_CLASS: Any
"""
Declared as `REALTIME_PRIORITY_CLASS = 0x100`. Use the symbolic name because values can differ between platforms or releases.
"""

STARTF_USESHOWWINDOW: Any
"""
Declared as `STARTF_USESHOWWINDOW = 0x1`. Use the symbolic name because values can differ between platforms or releases.
"""

STARTF_USESTDHANDLES: Any
"""
Declared as `STARTF_USESTDHANDLES = 0x100`. Use the symbolic name because values can differ between platforms or releases.
"""

STD_ERROR_HANDLE: Any
"""
Declared as `STD_ERROR_HANDLE = 0xFFFFFFF4`. Use the symbolic name because values can differ between platforms or releases.
"""

STD_INPUT_HANDLE: Any
"""
Declared as `STD_INPUT_HANDLE = 0xFFFFFFF6`. Use the symbolic name because values can differ between platforms or releases.
"""

STD_OUTPUT_HANDLE: Any
"""
Declared as `STD_OUTPUT_HANDLE = 0xFFFFFFF5`. Use the symbolic name because values can differ between platforms or releases.
"""

SW_HIDE: int
"""
Declared as `SW_HIDE = 0`. Use the symbolic name because values can differ between platforms or releases.
"""
