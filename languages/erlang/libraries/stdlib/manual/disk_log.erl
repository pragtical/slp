-doc """
Erlang/OTP kernel module. Call its exports as `disk_log:Function(Args)`.
""".
-module(disk_log).

  -doc """
  Returns the names of the disk logs accessible on the current node.
  Types: `Log :: log()`.
  """.
  -spec all() -> [Log].

  -doc """
  Asynchronously version of log/2.
  Types: `Log :: log(), Term :: term()`.
  """.
  -spec alog(Log, Term) -> notify_ret().

  -doc """
  Asynchronously version of log_terms/2.
  Types: `Log :: log(), TermList :: [term()]`.
  """.
  -spec alog_terms(Log, TermList) -> notify_ret().

  -doc """
  Asynchronously version of blog/2.
  Types: `Log :: log(), Bytes :: iodata()`.
  """.
  -spec balog(Log, Bytes) -> notify_ret().

  -doc """
  Asynchronously version of blog_terms/2.
  Types: `Log :: log(), ByteList :: [iodata()]`.
  """.
  -spec balog_terms(Log, ByteList) -> notify_ret().

  -doc """
  Equivalent to bchunk(Log, Cont, infinity).
  Types: `Log :: log(), Continuation :: start | continuation()`.
  """.
  -spec bchunk(Log, Continuation) -> bchunk_ret().

  -doc """
  Equivalent to chunk(Log, Continuation, N) except that it returns the binaries read from the file, that is it does not call binary_to_term/1.
  Types: `Log :: log(), Continuation :: start | continuation(), N :: pos_integer() | infinity`.
  """.
  -spec bchunk(Log, Continuation, N) -> bchunk_ret().

  -doc """
  Equivalent to block(Log, true).
  Types: `Log :: log()`.
  """.
  -spec block(Log) -> ok | {error, block_error_rsn()}.

  -doc """
  With a call to block/2 a process can block a log.
  Types: `Log :: log(), QueueLogRecords :: boolean()`.
  """.
  -spec block(Log, QueueLogRecords) -> ok | {error, block_error_rsn()}.

  -doc """
  Equivalent to log/2 except that it is used for externally formatted logs.
  Types: `Log :: log(), Bytes :: iodata()`.
  """.
  -spec blog(Log, Bytes) -> ok | {error, Reason :: log_error_rsn()}.

  -doc """
  Equivalent to log_terms/2 except that it is used for externally formatted logs.
  Types: `Log :: log(), BytesList :: [iodata()]`.
  """.
  -spec blog_terms(Log, BytesList) -> ok | {error, Reason :: log_error_rsn()}.

  -doc """
  Equivalent to reopen except that it is used for externally formatted logs.
  Types: `Log :: log(), File :: file:filename(), BHead :: iodata()`.
  """.
  -spec breopen(Log, File, BHead) -> ok | {error, reopen_error_rsn()}.

  -doc """
  Equivalent to truncate/2 for externally formatted logs.
  Types: `Log :: log(), BHead :: iodata()`.
  """.
  -spec btruncate(Log, BHead) -> ok | {error, trunc_error_rsn()}.

  -doc """
  Changes the value of option head or head_func for an owner of a disk log.
  Types: `Log :: log(), Header :: {head, dlog_head_opt()} | {head_func, MFA :: {atom(), atom(), list()}}, Reason :: no_such_log | nonode | {read_only_mode, Log} | {blocked_log, Log} | {badarg, head}`.
  """.
  -spec change_header(Log, Header) -> ok | {error, Reason}.

  -doc """
  Changes the value of option notify for an owner of a disk log.
  Types: `Log :: log(), Owner :: pid(), Notify :: boolean(), Reason :: no_such_log | nonode | {blocked_log, Log} | {badarg, notify} | {not_owner, Owner}`.
  """.
  -spec change_notify(Log, Owner, Notify) -> ok | {error, Reason}.

  -doc """
  Changes the size of an open log. For a halt log, the size can always be increased, but it cannot be decreased to something less than the current file size.
  Types: `Log :: log(), Size :: dlog_size(), Reason :: no_such_log | nonode | {read_only_mode, Log} | {blocked_log, Log} | {new_size_too_small, Log, CurrentSize :: pos_integer()} | {badarg, size} | {file_error, file:filename(), file_error()}`.
  """.
  -spec change_size(Log, Size) -> ok | {error, Reason}.

  -doc """
  Equivalent to chunk(Log, Continuation, infinity).
  Types: `Log :: log(), Continuation :: start | continuation()`.
  """.
  -spec chunk(Log, Continuation) -> chunk_ret().

  -doc """
  Efficiently reads the terms that are appended to an internally formatted log.
  Types: `Log :: log(), Continuation :: start | continuation(), N :: pos_integer() | infinity`.
  """.
  -spec chunk(Log, Continuation, N) -> chunk_ret().

  -doc """
  Returns the pair {node, Node}, describing the chunk continuation returned by chunk/2,3, bchunk/2,3, or chunk_step/3.
  Types: `Continuation :: continuation(), InfoList :: [{node, Node :: node()}, ...], Reason :: {no_continuation, Continuation}`.
  """.
  -spec chunk_info(Continuation) -> InfoList | {error, Reason}.

  -doc """
  Can be used with chunk/2,3 and bchunk/2,3 to search through an internally formatted wrap log.
  Types: `Log :: log(), Continuation :: start | continuation(), Step :: integer(), Reason :: no_such_log | end_of_log | {format_external, Log} | {blocked_log, Log} | {badarg, continuation} | {file_error, file:filename(), file_error()}`.
  """.
  -spec chunk_step(Log, Continuation, Step) -> {ok, any()} | {error, Reason}.

  -doc """
  Closes a disk log properly.
  Types: `Log :: log()`.
  """.
  -spec close(Log) -> ok | {error, close_error_rsn()}.

  -doc """
  Given the error returned by any function in this module, this function returns a descriptive string of the error in English.
  Types: `Error :: term()`.
  """.
  -spec format_error(Error) -> io_lib:chars().

  -doc """
  Forces the internally formatted disk log to start logging to the next log file. It can be used, for example, with change_size/2 to reduce the amount of disk space allocated by the disk log.
  Types: `Log :: log()`.
  """.
  -spec inc_wrap_file(Log) -> ok | {error, inc_wrap_error_rsn()}.

  -doc """
  Returns a list of {Tag, Value} pairs describing a log running on the node.
  Types: `Log :: log(), InfoList :: [dlog_info()]`.
  """.
  -spec info(Log) -> InfoList | {error, no_such_log}.

  -doc """
  Synchronously appends a term to a internally formatted disk log. Returns ok or {error, Reason} when the term is written to disk.
  Types: `Log :: log(), Term :: term()`.
  """.
  -spec log(Log, Term) -> ok | {error, Reason :: log_error_rsn()}.

  -doc """
  Synchronously appends a list of items to an internally formatted log.
  Types: `Log :: log(), TermList :: [term()]`.
  """.
  -spec log_terms(Log, TermList) -> ok | {error, Reason :: log_error_rsn()}.

  -doc """
  For wrap logs, it forces the disk log to start logging to the next log file. It can be used, for example, with change_size/2 to reduce the amount of disk space allocated by the disk log.
  Types: `Log :: log()`.
  """.
  -spec next_file(Log) -> ok | {error, next_file_error_rsn()}.

  -doc """
  Open a new disk_log file for reading or writing.
  Types: `ArgL :: dlog_options()`.
  """.
  -spec open(ArgL) -> open_ret().

  -doc """
  Returns the log name given the pid of a disk log process on the current node, or undefined if the specified pid is not a disk log process.
  Types: `Pid :: pid(), Log :: log()`.
  """.
  -spec pid2name(Pid) -> {ok, Log} | undefined.

  -doc """
  Equivalent to reopen(Log, File, Head) where Head is the Head specified in open/1.
  Types: `Log :: log(), File :: file:filename()`.
  """.
  -spec reopen(Log, File) -> ok | {error, reopen_error_rsn()}.

  -doc """
  Renames an internally formatted log file to File and then recreates a new log file. If a wrap/rotate log exists, File is used as the base name of the renamed files.
  Types: `Log :: log(), File :: file:filename(), Head :: term()`.
  """.
  -spec reopen(Log, File, Head) -> ok | {error, reopen_error_rsn()}.

  -doc """
  Ensures that the contents of the log are written to the disk. This is usually a rather expensive operation.
  Types: `Log :: log()`.
  """.
  -spec sync(Log) -> ok | {error, sync_error_rsn()}.

  -doc """
  Equivalent to truncate(Log, Head) where Head is the Head specified in open/1.
  Types: `Log :: log()`.
  """.
  -spec truncate(Log) -> ok | {error, trunc_error_rsn()}.

  -doc """
  Removes all items from an internally formatted disk log. The argument Head or is written first in the newly truncated log.
  Types: `Log :: log(), Head :: term()`.
  """.
  -spec truncate(Log, Head) -> ok | {error, trunc_error_rsn()}.

  -doc """
  Unblocks a log. A log can only be unblocked by the blocking process.
  Types: `Log :: log()`.
  """.
  -spec unblock(Log) -> ok | {error, unblock_error_rsn()}.
