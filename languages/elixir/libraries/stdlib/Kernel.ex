defmodule Kernel do
  @moduledoc """
  `Kernel` is Elixir's default environment.
  """

  @doc """
  Returns an integer or float which is the arithmetical absolute value of `number`.
  """
  @spec abs(number) :: number

  @doc """
  Invokes the given anonymous function `fun` with the list of arguments `args`.
  """
  @spec apply(fun, [any]) :: any

  @doc """
  Invokes the given function from `module` with the list of arguments `args`.
  """
  @spec apply(module, function_name :: atom, [any]) :: any

  @doc """
  Extracts the part of the binary at `start` with `size`.
  """
  @spec binary_part(binary, non_neg_integer, integer) :: binary

  @doc """
  Returns a binary from the offset given by the start of the range to the offset given by the end of the range. Available since Elixir 1.14.0.
  """
  @spec binary_slice(binary, Range.t()) :: binary

  @doc """
  Returns a binary starting at the offset `start` and of the given `size`. Available since Elixir 1.14.0.
  """
  @spec binary_slice(binary, integer, non_neg_integer) :: binary

  @doc """
  Returns an integer which is the size in bits of `bitstring`.
  """
  @spec bit_size(bitstring) :: non_neg_integer

  @doc """
  Returns the number of bytes needed to contain `bitstring`.
  """
  @spec byte_size(bitstring) :: non_neg_integer

  @doc """
  Returns the smallest integer greater than or equal to `number`. Available since Elixir 1.8.0.
  """
  @spec ceil(number) :: integer

  @doc """
  Defines a custom guard with the given name. Available since Elixir 1.6.0.
  """
  @spec defguard(Macro.t()) :: Macro.t()

  @doc """
  Defines a private macro suitable for use in guard expressions. Available since Elixir 1.6.0.
  """
  @spec defguardp(Macro.t()) :: Macro.t()

  @doc """
  Performs an integer division.
  """
  @spec div(integer, neg_integer | pos_integer) :: integer

  @doc """
  Gets the element at the zero-based `index` in `tuple`.
  """
  @spec elem(tuple, non_neg_integer) :: term

  @doc """
  Stops the execution of the calling process with the given reason.
  """
  @spec exit(term) :: no_return

  @doc """
  Returns the largest integer smaller than or equal to `number`. Available since Elixir 1.8.0.
  """
  @spec floor(number) :: integer

  @doc """
  Returns `true` if `module` is loaded and contains a public `function` with the given `arity`, otherwise `false`.
  """
  @spec function_exported?(module, atom, arity) :: boolean

  @doc """
  Gets a value from a nested structure with nil-safe handling.
  """
  @spec get_in(Access.t(), nonempty_list(term)) :: term

  @doc """
  Returns the head of a list. Raises `ArgumentError` if the list is empty.
  """
  @spec hd(nonempty_maybe_improper_list(elem, term)) :: elem when elem: term

  @doc """
  Inspects the given argument according to the `Inspect` protocol. The second argument is a keyword list with options to control inspection.
  """
  @spec inspect(Inspect.t(), [Inspect.Opts.new_opt()]) :: String.t()

  @doc """
  Returns `true` if `term` is an atom, otherwise returns `false`.
  """
  @spec is_atom(term) :: boolean

  @doc """
  Returns `true` if `term` is a binary, otherwise returns `false`.
  """
  @spec is_binary(term) :: boolean

  @doc """
  Returns `true` if `term` is a bitstring (including a binary), otherwise returns `false`.
  """
  @spec is_bitstring(term) :: boolean

  @doc """
  Returns `true` if `term` is either the atom `true` or the atom `false` (i.e., a boolean), otherwise returns `false`.
  """
  @spec is_boolean(term) :: boolean

  @doc """
  Returns `true` if `term` is a floating-point number, otherwise returns `false`.
  """
  @spec is_float(term) :: boolean

  @doc """
  Returns `true` if `term` is a function, otherwise returns `false`.
  """
  @spec is_function(term) :: boolean

  @doc """
  Returns `true` if `term` is a function that can be applied with `arity` number of arguments; otherwise returns `false`.
  """
  @spec is_function(term, non_neg_integer) :: boolean

  @doc """
  Returns `true` if `term` is an integer, otherwise returns `false`.
  """
  @spec is_integer(term) :: boolean

  @doc """
  Returns `true` if `term` is a list with zero or more elements, otherwise returns `false`.
  """
  @spec is_list(term) :: boolean

  @doc """
  Returns `true` if `term` is a map, otherwise returns `false`.
  """
  @spec is_map(term) :: boolean

  @doc """
  Returns `true` if `key` is a key in `map`, otherwise returns `false`.
  """
  @spec is_map_key(map, term) :: boolean

  @doc """
  Returns `true` if `term` is either an integer or a floating-point number; otherwise returns `false`.
  """
  @spec is_number(term) :: boolean

  @doc """
  Returns `true` if `term` is a PID (process identifier), otherwise returns `false`.
  """
  @spec is_pid(term) :: boolean

  @doc """
  Returns `true` if `term` is a port identifier, otherwise returns `false`.
  """
  @spec is_port(term) :: boolean

  @doc """
  Returns `true` if `term` is a reference, otherwise returns `false`.
  """
  @spec is_reference(term) :: boolean

  @doc """
  Returns `true` if `term` is a tuple, otherwise returns `false`.
  """
  @spec is_tuple(term) :: boolean

  @doc """
  Returns the length of `list`.
  """
  @spec length(list) :: non_neg_integer

  @doc """
  Returns `true` if `module` is loaded and contains a public `macro` with the given `arity`, otherwise `false`.
  """
  @spec macro_exported?(module, atom, arity) :: boolean

  @doc """
  Returns an almost unique reference.
  """
  @spec make_ref() :: reference

  @doc """
  Returns the size of a map.
  """
  @spec map_size(map) :: non_neg_integer

  @doc """
  Returns the biggest of the two given terms according to their structural comparison.
  """
  @spec max(first, second) :: first | second when first: term, second: term

  @doc """
  Returns the smallest of the two given terms according to their structural comparison.
  """
  @spec min(first, second) :: first | second when first: term, second: term

  @doc """
  Returns an atom representing the name of the local node. If the node is not alive, `:nonode@nohost` is returned instead.
  """
  @spec node() :: node

  @doc """
  Returns the node where the given argument is located. The argument can be a PID, a reference, or a port. If the local node is not alive, `:nonode@nohost` is returned.
  """
  @spec node(pid | reference | port) :: node

  @doc """
  Pops a key from the given nested structure.
  """
  @spec pop_in(data, nonempty_list(Access.get_and_update_fun(term, data) | term)) :: {term, data}

  @doc """
  Puts `value` at the given zero-based `index` in `tuple`.
  """
  @spec put_elem(tuple, non_neg_integer, term) :: tuple

  @doc """
  Puts a value in a nested structure.
  """
  @spec put_in(Access.t(), nonempty_list(term), term) :: Access.t()

  @doc """
  Computes the remainder of an integer division.
  """
  @spec rem(integer, neg_integer | pos_integer) :: integer

  @doc """
  Rounds a number to the nearest integer.
  """
  @spec round(number) :: integer

  @doc """
  Returns the PID (process identifier) of the calling process.
  """
  @spec self() :: pid

  @doc """
  Sends a message to the given `dest` and returns the message.
  """
  @spec send(dest :: Process.dest(), message) :: message when message: any

  @doc """
  Spawns the given function and returns its PID.
  """
  @spec spawn((-> any)) :: pid

  @doc """
  Spawns the given function `fun` from the given `module` passing it the given `args` and returns its PID.
  """
  @spec spawn(module, atom, list) :: pid

  @doc """
  Spawns the given function, links it to the current process, and returns its PID.
  """
  @spec spawn_link((-> any)) :: pid

  @doc """
  Spawns the given function `fun` from the given `module` passing it the given `args`, links it to the current process, and returns its PID.
  """
  @spec spawn_link(module, atom, list) :: pid

  @doc """
  Spawns the given function, monitors it and returns its PID and monitoring reference.
  """
  @spec spawn_monitor((-> any)) :: {pid, reference}

  @doc """
  Spawns the given module and function passing the given args, monitors it and returns its PID and monitoring reference.
  """
  @spec spawn_monitor(module, atom, list) :: {pid, reference}

  @doc """
  Similar to `struct/2` but checks for key validity.
  """
  @spec struct!(module | struct, keyword() | map()) :: struct

  @doc """
  Creates and updates a struct.
  """
  @spec struct(module | struct, keyword() | map()) :: struct

  @doc """
  A non-local return from a function.
  """
  @spec throw(term) :: no_return

  @doc """
  Returns the tail of a list. Raises `ArgumentError` if the list is empty.
  """
  @spec tl(nonempty_maybe_improper_list(elem, last)) :: maybe_improper_list(elem, last) | last

  @doc """
  Constructs a millisecond timeout from the given components, duration, or timeout. Available since Elixir 1.17.0.
  """
  @spec to_timeout([{unit, non_neg_integer()}] | timeout() | Duration.t()) :: timeout()

  @doc """
  Returns the integer part of `number`.
  """
  @spec trunc(number) :: integer

  @doc """
  Returns the size of a tuple.
  """
  @spec tuple_size(tuple) :: non_neg_integer

  @doc """
  Updates a key in a nested structure.
  """
  @spec update_in(Access.t(), nonempty_list(term), (term -> term)) :: Access.t()
end
