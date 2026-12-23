defmodule Path do
  @moduledoc """
  This module provides conveniences for manipulating or retrieving file system paths.
  """

  @doc """
  Converts the given path to an absolute one.
  """
  @spec absname(t) :: binary

  @doc """
  Builds a path from `relative_to` to `path`.
  """
  @spec absname(t, t | (-> t)) :: binary

  @doc """
  Returns the last component of the path or the path itself if it does not contain any directory separators.
  """
  @spec basename(t) :: binary

  @doc """
  Returns the last component of `path` with the `extension` stripped.
  """
  @spec basename(t, t) :: binary

  @doc """
  Returns the directory component of `path`.
  """
  @spec dirname(t) :: binary

  @doc """
  Converts the path to an absolute one, expanding any `.` and `..` components and a leading `~`.
  """
  @spec expand(t) :: binary

  @doc """
  Expands the path relative to the path given as the second argument expanding any `.` and `..` characters.
  """
  @spec expand(t, t) :: binary

  @doc """
  Returns the extension of the last component of `path`.
  """
  @spec extname(t) :: binary

  @doc """
  Joins a list of paths.
  """
  @spec join(nonempty_list(t)) :: binary

  @doc """
  Joins two paths.
  """
  @spec join(t, t) :: binary

  @doc """
  Forces the path to be a relative path.
  """
  @spec relative(t) :: binary

  @doc """
  Returns the direct relative path from `path` in relation to `cwd`.
  """
  @spec relative_to(t, t, relative_to_opts) :: binary

  @doc """
  Convenience to get the path relative to the current working directory.
  """
  @spec relative_to_cwd(t, relative_to_opts) :: binary

  @doc """
  Returns the `path` with the `extension` stripped.
  """
  @spec rootname(t) :: binary

  @doc """
  Returns the `path` with the `extension` stripped.
  """
  @spec rootname(t, t) :: binary

  @doc """
  Safely joins two paths. Available since Elixir 1.21.0.
  """
  @spec safe_join(t, t) :: {:ok, t} | :error

  @doc """
  Returns a relative path that is protected from directory-traversal attacks. Available since Elixir 1.14.0.
  """
  @spec safe_relative(t, t) :: {:ok, binary} | :error

  @doc """
  Returns a relative path that is protected from directory-traversal attacks.
  """
  @spec safe_relative_to(t, t) :: {:ok, binary} | :error

  @doc """
  Splits the path into a list at the path separator.
  """
  @spec split(t) :: [binary]

  @doc """
  Returns the path type.
  """
  @spec type(t) :: :absolute | :relative | :volumerelative

  @doc """
  Traverses paths according to the given `glob` expression and returns a list of matches.
  """
  @spec wildcard(t, match_dot: boolean()) :: [binary]
end
