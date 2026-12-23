defmodule IO do
  @moduledoc """
  Functions handling input/output (IO).
  """

  @doc """
  Reads from the IO `device`. The operation is Unicode unsafe.
  """
  @spec binread(device, :eof | :line | non_neg_integer) :: iodata | nodata

  @doc """
  Returns a raw, line-based `IO.Stream` on `:stdio`. The operation is Unicode unsafe. Available since Elixir 1.12.0.
  """
  @spec binstream() :: Enumerable.t(binary)

  @doc """
  Converts the IO `device` into an `IO.Stream`. The operation is Unicode unsafe.
  """
  @spec binstream(device, :line | pos_integer) :: Enumerable.t()

  @doc """
  Writes `iodata` to the given `device`.
  """
  @spec binwrite(device, iodata) :: :ok

  @doc """
  Converts chardata into a string.
  """
  @spec chardata_to_string(chardata) :: String.t()

  @doc """
  Gets a number of characters from the IO `device`.
  """
  @spec getn(device, chardata | String.Chars.t(), pos_integer | :eof) :: chardata | nodata

  @doc """
  Reads a line from the IO `device`.
  """
  @spec gets(device, chardata | String.Chars.t()) :: chardata | nodata

  @doc """
  Inspects `item` according to the given options using the IO `device`.
  """
  @spec inspect(device, item, inspect_opts) :: item when item: var

  @doc """
  Inspects and writes the given `item` to the standard output.
  """
  @spec inspect(item, inspect_opts) :: item when item: var

  @doc """
  Checks if an IO data (the length is zero). Available since Elixir 1.20.0.
  """
  @spec iodata_empty?(iodata) :: boolean

  @doc """
  Returns the size of an IO data.
  """
  @spec iodata_length(iodata) :: non_neg_integer

  @doc """
  Converts IO data into a binary
  """
  @spec iodata_to_binary(iodata) :: binary

  @doc """
  Writes `item` to the given `device`, similar to `write/2`, but adds a newline at the end.
  """
  @spec puts(device, chardata | String.Chars.t()) :: :ok

  @doc """
  Reads from the IO `device`.
  """
  @spec read(device, :eof | :line | non_neg_integer) :: chardata | nodata

  @doc """
  Returns a line-based `IO.Stream` on `:stdio`. Available since Elixir 1.12.0.
  """
  @spec stream() :: Enumerable.t(String.t())

  @doc """
  Converts the IO `device` into an `IO.Stream`.
  """
  @spec stream(device, :line | pos_integer) :: Enumerable.t()

  @doc """
  Writes a `message` to stderr, along with the current stacktrace.
  """
  @spec warn(chardata | String.Chars.t()) :: :ok

  @doc """
  Writes `chardata` to the given `device`.
  """
  @spec write(device, chardata | String.Chars.t()) :: :ok
end
