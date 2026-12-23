defmodule IO.ANSI do
  @moduledoc """
  Functionality to render ANSI escape sequences.
  """

  @doc """
  Sets foreground color.
  """
  @spec color(0..255) :: String.t()

  @doc """
  Sets the foreground color from individual RGB values.
  """
  @spec color(0..5, 0..5, 0..5) :: String.t()

  @doc """
  Sets background color.
  """
  @spec color_background(0..255) :: String.t()

  @doc """
  Sets the background color from individual RGB values.
  """
  @spec color_background(0..5, 0..5, 0..5) :: String.t()

  @doc """
  Sends cursor to the absolute position specified by `line` and `column`.
  """
  @spec cursor(non_neg_integer, non_neg_integer) :: String.t()

  @doc """
  Sends cursor `lines` down.
  """
  @spec cursor_down(pos_integer) :: String.t()

  @doc """
  Sends cursor one column to the left.
  """
  @spec cursor_left() :: String.t()

  @doc """
  Sends cursor `columns` to the left.
  """
  @spec cursor_left(pos_integer) :: String.t()

  @doc """
  Sends cursor one column to the right.
  """
  @spec cursor_right() :: String.t()

  @doc """
  Sends cursor `columns` to the right.
  """
  @spec cursor_right(pos_integer) :: String.t()

  @doc """
  Sends cursor `lines` up.
  """
  @spec cursor_up(pos_integer) :: String.t()

  @doc """
  Formats a chardata-like argument by converting named ANSI sequences into actual ANSI codes.
  """
  @spec format(ansidata, boolean) :: IO.chardata()

  @doc """
  Formats a chardata-like argument by converting named ANSI sequences into actual ANSI codes.
  """
  @spec format_fragment(ansidata, boolean) :: IO.chardata()
end
