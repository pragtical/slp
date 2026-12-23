defmodule Enum do
  @moduledoc """
  Functions for working with collections (known as enumerables).
  """

  @doc """
  Returns `true` if all elements in `enumerable` are truthy.
  """
  @spec all?(t) :: boolean

  @doc """
  Returns `true` if `fun.(element)` is truthy for all elements in `enumerable`.
  """
  @spec all?(t, (element -> as_boolean(term))) :: boolean

  @doc """
  Returns `true` if at least one element in `enumerable` is truthy.
  """
  @spec any?(t) :: boolean

  @doc """
  Returns `true` if `fun.(element)` is truthy for at least one element in `enumerable`.
  """
  @spec any?(t, (element -> as_boolean(term))) :: boolean

  @doc """
  Finds the element at the given `index` (zero-based).
  """
  @spec at(t, index, default) :: element | default

  @doc """
  Splits enumerable on every element for which `fun` returns a new value.
  """
  @spec chunk_by(t, (element -> any)) :: [list]

  @doc """
  Shortcut to `chunk_every(enumerable, count, count)`. Available since Elixir 1.5.0.
  """
  @spec chunk_every(t, pos_integer) :: [list]

  @doc """
  Returns list of lists containing `count` elements each, where each new chunk starts `step` elements into the `enumerable`. Available since Elixir 1.5.0.
  """
  @spec chunk_every(t, pos_integer, pos_integer, t | :discard) :: [list]

  @doc """
  Given an enumerable of enumerables, concatenates the `enumerables` into a single list.
  """
  @spec concat(Enumerable.t(Enumerable.t(elem))) :: [elem] when elem: term

  @doc """
  Concatenates the enumerable on the `right` with the enumerable on the `left`.
  """
  @spec concat(Enumerable.t(elem), Enumerable.t(elem)) :: [elem] when elem: term

  @doc """
  Returns the size of the `enumerable`.
  """
  @spec count(t) :: non_neg_integer

  @doc """
  Returns the count of elements in the `enumerable` for which `fun` returns a truthy value.
  """
  @spec count(t, (element -> as_boolean(term))) :: non_neg_integer

  @doc """
  Counts the elements in the enumerable for which `fun` returns a truthy value, stopping at `limit`. Available since Elixir 1.12.0.
  """
  @spec count_until(t, (element -> as_boolean(term)), pos_integer) :: non_neg_integer

  @doc """
  Counts the enumerable stopping at `limit`. Available since Elixir 1.12.0.
  """
  @spec count_until(t, pos_integer) :: non_neg_integer

  @doc """
  Enumerates the `enumerable`, returning a list where all consecutive duplicate elements are collapsed to a single element.
  """
  @spec dedup(t) :: list

  @doc """
  Enumerates the `enumerable`, returning a list where all consecutive duplicate elements are collapsed to a single element.
  """
  @spec dedup_by(t, (element -> term)) :: list

  @doc """
  Drops the `amount` of elements from the `enumerable`.
  """
  @spec drop(t, integer) :: list

  @doc """
  Returns a list of every `nth` element in the `enumerable` dropped, starting with the first element.
  """
  @spec drop_every(t, non_neg_integer) :: list

  @doc """
  Drops elements at the beginning of the `enumerable` while `fun` returns a truthy value.
  """
  @spec drop_while(t, (element -> as_boolean(term))) :: list

  @doc """
  Invokes the given `fun` for each element in the `enumerable`.
  """
  @spec each(t, (element -> any)) :: :ok

  @doc """
  Determines if the `enumerable` is empty.
  """
  @spec empty?(t) :: boolean

  @doc """
  Finds the element at the given `index` (zero-based).
  """
  @spec fetch!(t, index) :: element

  @doc """
  Finds the element at the given `index` (zero-based).
  """
  @spec fetch(t, index) :: {:ok, element} | :error

  @doc """
  Filters the `enumerable`, i.e. returns only those elements for which `fun` returns a truthy value.
  """
  @spec filter(t, (element -> as_boolean(term))) :: list

  @doc """
  Returns the first element for which `fun` returns a truthy value. If no such element is found, returns `default`.
  """
  @spec find(t, default, (element -> any)) :: element | default

  @doc """
  Similar to `find/3`, but returns the index (zero-based) of the element instead of the element itself.
  """
  @spec find_index(t, (element -> any)) :: non_neg_integer | nil

  @doc """
  Similar to `find/3`, but returns the value of the function invocation instead of the element itself.
  """
  @spec find_value(t, default, (element -> found_value)) :: found_value | default

  @doc """
  Maps the given `fun` over `enumerable` and flattens the result only one level deep.
  """
  @spec flat_map(t, (element -> t)) :: list

  @doc """
  Maps and reduces an `enumerable`, flattening the results only one level deep.
  """
  @spec flat_map_reduce(t, acc, fun) :: {[any], acc}

  @doc """
  Returns a map with keys as unique elements of `enumerable` and values as the count of every element. Available since Elixir 1.10.0.
  """
  @spec frequencies(t) :: map

  @doc """
  Returns a map with keys as unique elements given by `key_fun` and values as the count of every element. Available since Elixir 1.10.0.
  """
  @spec frequencies_by(t, (element -> any)) :: map

  @doc """
  Splits the `enumerable` into groups based on `key_fun`.
  """
  @spec group_by(t, (element -> any), (element -> any)) :: map

  @doc """
  Intersperses `separator` between each element of the enumeration.
  """
  @spec intersperse(t, element) :: list

  @doc """
  Inserts the given `enumerable` into a `collectable`.
  """
  @spec into(Enumerable.t(), Collectable.t()) :: Collectable.t()

  @doc """
  Inserts the given `enumerable` into a `collectable` according to the transformation function.
  """
  @spec into(Enumerable.t(), Collectable.t(), (term -> term)) :: Collectable.t()

  @doc """
  Joins the given `enumerable` into a string using `joiner` as a separator.
  """
  @spec join(t, binary()) :: binary()

  @doc """
  Returns a list where each element is the result of invoking `fun` on each corresponding element of `enumerable`.
  """
  @spec map(t, (element -> any)) :: list

  @doc """
  Returns a list of results of invoking `fun` on every `nth` element of `enumerable`, starting with the first element. Available since Elixir 1.4.0.
  """
  @spec map_every(t, non_neg_integer, (element -> any)) :: list

  @doc """
  Maps and intersperses the given enumerable in one pass. Available since Elixir 1.10.0.
  """
  @spec map_intersperse(t, element(), (element -> any())) :: list()

  @doc """
  Maps and joins the given `enumerable` in one pass.
  """
  @spec map_join(t, String.t(), (element -> String.Chars.t())) :: String.t()

  @doc """
  Invokes the given function to each element in the `enumerable` to reduce it to a single element, while keeping an accumulator.
  """
  @spec map_reduce(t, acc, (element, acc -> {element, acc})) :: {list, acc}
  @doc """
  Select the greatest enumerated element using the supplied ordering. An empty input requires a fallback.
  """
  @spec max(t, (-> empty_result)) :: element | empty_result when empty_result: any

  @doc """
  Checks if `element` exists within the `enumerable`.
  """
  @spec member?(t, element) :: boolean
  @doc """
  Select the least enumerated element using the supplied ordering. An empty input requires a fallback.
  """
  @spec min(t, (-> empty_result)) :: element | empty_result when empty_result: any

  @doc """
  Returns a tuple with the minimal and the maximal elements in the enumerable.
  """
  @spec min_max(t, (-> empty_result)) :: {min :: element, max :: element} | empty_result

  @doc """
  Returns a tuple with the minimal and the maximal elements in the enumerable.
  """
  @spec min_max(t, (element, element -> boolean) | module()) :: {min :: element, max :: element}
  @doc """
  Return the original elements with minimum and maximum keys produced by the mapper.
  """
  @spec min_max_by(t, (element -> any), (-> empty_result)) :: {element, element} | empty_result

  @doc """
  Returns the product of all elements. Available since Elixir 1.12.0.
  """
  @spec product(t) :: number

  @doc """
  Maps and computes the product of the given `enumerable` in one pass. Available since Elixir 1.18.0.
  """
  @spec product_by(t, (element -> number)) :: number

  @doc """
  Returns a random element of an `enumerable`.
  """
  @spec random(t) :: element

  @doc """
  Invokes `fun` for each element in the `enumerable` with the accumulator.
  """
  @spec reduce(t, (element, acc -> acc)) :: acc

  @doc """
  Invokes `fun` for each element in the `enumerable` with the accumulator.
  """
  @spec reduce(t, acc, (element, acc -> acc)) :: acc

  @doc """
  Reduces `enumerable` until `fun` returns `{:halt, term}`.
  """
  @spec reduce_while(t, acc, (element, acc -> {:cont, acc} | {:halt, acc})) :: acc

  @doc """
  Returns a list of elements in `enumerable` excluding those for which the function `fun` returns a truthy value.
  """
  @spec reject(t, (element -> as_boolean(term))) :: list

  @doc """
  Returns a list of elements in `enumerable` in reverse order.
  """
  @spec reverse(t) :: list

  @doc """
  Reverses the elements in `enumerable`, appends the `tail`, and returns it as a list.
  """
  @spec reverse(t, t) :: list

  @doc """
  Reverses the `enumerable` in the range from initial `start_index` through `count` elements.
  """
  @spec reverse_slice(t, non_neg_integer, non_neg_integer) :: list

  @doc """
  Passes each element from `enumerable` to the `fun` as the first argument, stores the `fun` result in a list and passes the result as the second argument for the next computation.
  """
  @spec scan(t, (element, any -> any)) :: list

  @doc """
  Passes each element from `enumerable` to the `fun` as the first argument, stores the `fun` result in a list and passes the result as the second argument for the next computation.
  """
  @spec scan(t, any, (element, any -> any)) :: list

  @doc """
  Returns a list with the elements of `enumerable` shuffled.
  """
  @spec shuffle(t) :: list

  @doc """
  Returns a subset list of the given `enumerable` by `index_range`. Available since Elixir 1.6.0.
  """
  @spec slice(t, Range.t()) :: list

  @doc """
  Returns a subset list of the given `enumerable`, from `start_index` (zero-based) with `amount` number of elements if available.
  """
  @spec slice(t, index, non_neg_integer) :: list

  @doc """
  Slides a single or multiple elements given by `range_or_single_index` from `enumerable` to `insertion_index`. Available since Elixir 1.13.0.
  """
  @spec slide(t, Range.t() | index, index) :: list

  @doc """
  Sorts the `enumerable` according to Erlang's term ordering.
  """
  @spec sort(t) :: list

  @doc """
  Splits the `enumerable` into two enumerables, leaving `count` elements in the first one.
  """
  @spec split(t, integer) :: {list, list}

  @doc """
  Splits enumerable in two at the position of the element for which `fun` returns a falsy value (`false` or `nil`) for the first time.
  """
  @spec split_while(t, (element -> as_boolean(term))) :: {list, list}

  @doc """
  Splits the `enumerable` in two lists according to the given function `fun`. Available since Elixir 1.4.0.
  """
  @spec split_with(t, (element -> as_boolean(term))) :: {list, list}

  @doc """
  Returns the sum of all elements.
  """
  @spec sum(t) :: number

  @doc """
  Maps and sums the given `enumerable` in one pass. Available since Elixir 1.18.0.
  """
  @spec sum_by(t, (element -> number)) :: number

  @doc """
  Takes an `amount` of elements from the beginning or the end of the `enumerable`.
  """
  @spec take(t, integer) :: list

  @doc """
  Returns a list of every `nth` element in the `enumerable`, starting with the first element.
  """
  @spec take_every(t, non_neg_integer) :: list

  @doc """
  Takes `count` random elements from `enumerable`.
  """
  @spec take_random(t, non_neg_integer) :: list

  @doc """
  Takes the elements from the beginning of the `enumerable` while `fun` returns a truthy value.
  """
  @spec take_while(t, (element -> as_boolean(term))) :: list

  @doc """
  Converts `enumerable` to a list.
  """
  @spec to_list(t) :: [element]

  @doc """
  Enumerates the `enumerable`, removing all duplicate elements.
  """
  @spec uniq(t) :: list

  @doc """
  Enumerates the `enumerable`, by removing the elements for which function `fun` returned duplicate elements.
  """
  @spec uniq_by(t, (element -> term)) :: list

  @doc """
  Opposite of `zip/2`. Extracts two-element tuples from the given `enumerable` and groups them together.
  """
  @spec unzip(t) :: {[element], [element]}

  @doc """
  Sorts the `enumerable` and removes duplicate elements. Available since Elixir 1.22.0.
  """
  @spec usort(t, :asc | :desc | module() | {:asc | :desc, module()}) :: list

  @doc """
  Returns the `enumerable` with each element wrapped in a tuple alongside its index or according to a given function.
  """
  @spec with_index(t, (element, index -> value)) :: [value] when value: any

  @doc """
  Returns the `enumerable` with each element wrapped in a tuple alongside its index or according to a given function.
  """
  @spec with_index(t, integer) :: [{term, integer}]

  @doc """
  Zips corresponding elements from a finite collection of enumerables into a list of tuples. Available since Elixir 1.4.0.
  """
  @spec zip(enumerables) :: [tuple()] when enumerables: [t()] | t()

  @doc """
  Zips corresponding elements from two enumerables into a list of tuples.
  """
  @spec zip(t, t) :: [{any, any}]

  @doc """
  Reduces over all of the given enumerables, halting as soon as any enumerable is empty. Available since Elixir 1.12.0.
  """
  @spec zip_reduce(t, acc, ([term], acc -> acc)) :: acc when acc: term

  @doc """
  Reduces over two enumerables halting as soon as either enumerable is empty. Available since Elixir 1.12.0.
  """
  @spec zip_reduce(t, t, acc, (enum1_elem :: term, enum2_elem :: term, acc -> acc)) :: acc

  @doc """
  Zips corresponding elements from a finite collection of enumerables into list, transforming them with the `zip_fun` function as it goes. Available since Elixir 1.12.0.
  """
  @spec zip_with(t, ([term] -> term)) :: [term]

  @doc """
  Zips corresponding elements from two enumerables into a list, transforming them with the `zip_fun` function as it goes. Available since Elixir 1.12.0.
  """
  @spec zip_with(t, t, (enum1_elem :: term, enum2_elem :: term -> term)) :: [term]
end
