defmodule File do
  @moduledoc """
  This module contains functions to manipulate files.
  """

  @doc """
  The same as `cd/1`, but raises a `File.Error` exception if it fails.
  """
  @spec cd!(Path.t()) :: :ok

  @doc """
  Changes the current directory to the given `path`, executes the given function and then reverts back to the previous path regardless of whether there is an exception.
  """
  @spec cd!(Path.t(), (-> res)) :: res when res: var

  @doc """
  Sets the current working directory.
  """
  @spec cd(Path.t()) :: :ok | {:error, posix | :badarg | :no_translation}

  @doc """
  Same as `chgrp/2`, but raises a `File.Error` exception in case of failure. Otherwise `:ok`.
  """
  @spec chgrp!(Path.t(), non_neg_integer) :: :ok

  @doc """
  Changes the group given by the group ID `gid` for a given `file`. Returns `:ok` on success, or `{:error, reason}` on failure.
  """
  @spec chgrp(Path.t(), non_neg_integer) :: :ok | {:error, posix | :badarg}

  @doc """
  Same as `chmod/2`, but raises a `File.Error` exception in case of failure. Otherwise `:ok`.
  """
  @spec chmod!(Path.t(), non_neg_integer) :: :ok

  @doc """
  Changes the `mode` for a given `file`.
  """
  @spec chmod(Path.t(), non_neg_integer) :: :ok | {:error, posix | :badarg}

  @doc """
  Same as `chown/2`, but raises a `File.Error` exception in case of failure. Otherwise `:ok`.
  """
  @spec chown!(Path.t(), non_neg_integer) :: :ok

  @doc """
  Changes the owner given by the user ID `uid` for a given `file`. Returns `:ok` on success, or `{:error, reason}` on failure.
  """
  @spec chown(Path.t(), non_neg_integer) :: :ok | {:error, posix | :badarg}

  @doc """
  Closes the file referenced by `io_device`. It mostly returns `:ok`, except for some severe errors such as out of memory.
  """
  @spec close(io_device) :: :ok | {:error, posix | :badarg | :terminated}

  @doc """
  The same as `cp/3`, but raises a `File.CopyError` exception if it fails. Returns `:ok` otherwise.
  """
  @spec cp!(Path.t(), Path.t(), on_conflict: on_conflict_callback) :: :ok

  @doc """
  The same as `cwd/0`, but raises a `File.Error` exception if it fails.
  """
  @spec cwd!() :: binary

  @doc """
  Gets the current working directory.
  """
  @spec cwd() :: {:ok, binary} | {:error, posix | :badarg}

  @doc """
  Returns `true` if the given path is a directory.
  """
  @spec dir?(Path.t() | io_device, [dir_option]) :: boolean

  @doc """
  Returns `true` if the given path exists.
  """
  @spec exists?(Path.t() | io_device, [exists_option]) :: boolean

  @doc """
  Same as `ln/2` but raises a `File.LinkError` exception if it fails. Returns `:ok` otherwise. Available since Elixir 1.5.0.
  """
  @spec ln!(Path.t(), Path.t()) :: :ok

  @doc """
  Creates a hard link `new` to the file `existing`. Available since Elixir 1.5.0.
  """
  @spec ln(Path.t(), Path.t()) :: :ok | {:error, posix | :badarg}

  @doc """
  Same as `ln_s/2` but raises a `File.LinkError` exception if it fails. Returns `:ok` otherwise.
  """
  @spec ln_s!(Path.t(), Path.t()) :: :ok

  @doc """
  Creates a symbolic link `new` to the file or directory `existing`. Available since Elixir 1.5.0.
  """
  @spec ln_s(Path.t(), Path.t()) :: :ok | {:error, posix | :badarg}

  @doc """
  The same as `ls/1` but raises a `File.Error` exception in case of an error.
  """
  @spec ls!(Path.t()) :: [binary]

  @doc """
  Returns the list of files in the given directory.
  """
  @spec ls(Path.t()) :: {:ok, [binary]} | {:error, posix | :badarg | {:no_translation, binary}}

  @doc """
  Same as `lstat/2` but returns the `File.Stat` struct directly, or raises a `File.Error` exception if an error is returned.
  """
  @spec lstat!(Path.t(), stat_options) :: File.Stat.t()

  @doc """
  Returns information about the `path`. If the file is a symlink, sets the `type` to `:symlink` and returns a `File.Stat` struct for the link. For any other file, returns exactly the same values as `stat/2`.
  """
  @spec lstat(Path.t(), stat_options) :: {:ok, File.Stat.t()} | {:error, posix | :badarg}

  @doc """
  Same as `mkdir/1`, but raises a `File.Error` exception in case of failure. Otherwise `:ok`.
  """
  @spec mkdir!(Path.t()) :: :ok

  @doc """
  Tries to create the directory `path`.
  """
  @spec mkdir(Path.t()) :: :ok | {:error, posix | :badarg}

  @doc """
  Same as `mkdir_p/1`, but raises a `File.Error` exception in case of failure. Otherwise `:ok`.
  """
  @spec mkdir_p!(Path.t()) :: :ok

  @doc """
  Tries to create the directory `path`.
  """
  @spec mkdir_p(Path.t()) :: :ok | {:error, posix | :badarg}

  @doc """
  Similar to `open/2` but raises a `File.Error` exception if the file could not be opened. Returns the IO device otherwise.
  """
  @spec open!(Path.t(), (io_device | file_descriptor -> res)) :: res when res: var

  @doc """
  Similar to `open/2` but raises a `File.Error` exception if the file could not be opened. Returns the IO device otherwise.
  """
  @spec open!(Path.t(), [mode | :ram | :directory]) :: io_device | file_descriptor

  @doc """
  Similar to `open/3` but raises a `File.Error` exception if the file could not be opened.
  """
  @spec open!(Path.t(), [mode | :ram | :directory], (io_device | file_descriptor -> res)) :: res

  @doc """
  Returns a binary with the contents of the given filename, or raises a `File.Error` exception if an error occurs.
  """
  @spec read!(Path.t(), [exists_option]) :: binary when exists_option: :raw

  @doc """
  Same as `read_link/1` but returns the target directly, or raises a `File.Error` exception if an error is returned. Available since Elixir 1.5.0.
  """
  @spec read_link!(Path.t()) :: binary

  @doc """
  Reads the symbolic link at `path`. Available since Elixir 1.5.0.
  """
  @spec read_link(Path.t()) :: {:ok, binary} | {:error, posix | :badarg}

  @doc """
  Returns `true` if the path is a regular file.
  """
  @spec regular?(Path.t() | io_device, [regular_option]) :: boolean

  @doc """
  The same as `rename/2` but raises a `File.RenameError` exception if it fails. Returns `:ok` otherwise. Available since Elixir 1.9.0.
  """
  @spec rename!(Path.t(), Path.t()) :: :ok

  @doc """
  Renames the `source` file to `destination` file. It can be used to move files (and directories) between directories. If moving a file, you must fully specify the `destination` filename, it is not sufficient to simply specify its directory. Available since Elixir 1.1.0.
  """
  @spec rename(Path.t(), Path.t()) :: :ok | {:error, posix | :badarg}

  @doc """
  Same as `rm/1`, but raises a `File.Error` exception in case of failure. Otherwise `:ok`.
  """
  @spec rm!(Path.t()) :: :ok

  @doc """
  Tries to delete the file `path`.
  """
  @spec rm(Path.t()) :: :ok | {:error, posix | :badarg}

  @doc """
  Same as `rm_rf/1` but raises a `File.Error` exception in case of failures, otherwise returns the list of files or directories removed.
  """
  @spec rm_rf!(Path.t()) :: [binary]

  @doc """
  Removes files and directories recursively at the given `path`. Non-existing files are simply ignored (i.e. doesn't make this function fail).
  """
  @spec rm_rf(Path.t()) :: {:ok, [binary]} | {:error, posix | :badarg, binary}

  @doc """
  Same as `rmdir/1`, but raises a `File.Error` exception in case of failure. Otherwise `:ok`.
  """
  @spec rmdir!(Path.t()) :: :ok

  @doc """
  Tries to delete the dir at `path`.
  """
  @spec rmdir(Path.t()) :: :ok | {:error, posix | :badarg}

  @doc """
  Same as `stat/2` but returns the `File.Stat` directly, or raises a `File.Error` exception if an error is returned.
  """
  @spec stat!(Path.t() | io_device, stat_options) :: File.Stat.t()

  @doc """
  Shortcut for `File.stream!/3`.
  """
  @spec stream!(Path.t(), :line | pos_integer | [stream_mode]) :: File.Stream.t()

  @doc """
  Returns a `File.Stream` for the given `path` with the given `modes`.
  """
  @spec stream!(Path.t(), :line | pos_integer, [stream_mode]) :: File.Stream.t()

  @doc """
  Same as `touch/2` but raises a `File.Error` exception if it fails. Returns `:ok` otherwise.
  """
  @spec touch!(Path.t(), erlang_time() | posix_time()) :: :ok

  @doc """
  Same as `write/3` but raises a `File.Error` exception if it fails. Returns `:ok` otherwise.
  """
  @spec write!(Path.t(), iodata, [mode]) :: :ok

  @doc """
  Same as `write_stat/3` but raises a `File.Error` exception if it fails. Returns `:ok` otherwise.
  """
  @spec write_stat!(Path.t(), File.Stat.t(), stat_options) :: :ok

  @doc """
  Writes the given `File.Stat` back to the file system at the given path. Returns `:ok` or `{:error, reason}`.
  """
  @spec write_stat(Path.t(), File.Stat.t(), stat_options) :: :ok | {:error, posix | :badarg}
end
