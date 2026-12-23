-doc """
Erlang/OTP stdlib module. Call its exports as `array:Function(Args)`.
""".
-module(array).

  -doc """
  Append a single value to the right side of the array.
  """.
  -spec append(Value :: any(), Array :: array(Type)) -> array(Type).

  -doc """
  Concatenates a nonempty list of arrays.
  """.
  -spec concat(Arrays :: [array(Type)]) -> array(Type).

  -doc """
  Concatenates two arrays.
  """.
  -spec concat(A :: array(Type), B :: array(Type)) -> AB :: array(Type).

  -doc """
  Gets the value used for uninitialized entries.
  """.
  -spec default(Array :: array(Type)) -> Value :: Type.

  -doc """
  Fixes the array size to prevent it from growing automatically upon insertion.
  """.
  -spec fix(Array :: array(Type)) -> array(Type).

  -doc """
  Folds the array elements using the specified function and initial accumulator value.
  Types: `Function :: fun((Index :: array_indx(), Value :: Type, Acc :: A) -> A)`.
  """.
  -spec foldl(Function, InitialAcc :: A, Array :: array(Type)) -> A.

  -doc """
  Folds the array elements from Low to High using the specified function and initial accumulator value.
  Types: `Low :: array_indx(), High :: array_indx(), Function :: fun((Index :: array_indx(), Value :: Type, Acc :: A) -> A), Array :: array(Type)`.
  """.
  -spec foldl(Low, High, Function, InitialAcc :: A, Array) -> A.

  -doc """
  Folds the array elements right-to-left using the specified function and initial accumulator value.
  Types: `Function :: fun((Index :: array_indx(), Value :: Type, Acc :: A) -> A)`.
  """.
  -spec foldr(Function, InitialAcc :: A, Array :: array(Type)) -> A.

  -doc """
  Folds the array elements from High to Low using the specified function and initial accumulator value.
  Types: `Low :: array_indx(), High :: array_indx(), Function :: fun((Index :: array_indx(), Value :: Type, Acc :: A) -> A)`.
  """.
  -spec foldr(Low, High, Function, InitialAcc :: A, Array :: array(Type)) -> A.

  -doc """
  Equivalent to from(Fun, State, undefined).
  Types: `Function :: fun((State0 :: term()) -> {Type, State1 :: term()} | done)`.
  """.
  -spec from(Function, State :: term()) -> array(Type).

  -doc """
  Creates an extendible array with values obtained with Function(State).
  Types: `Function :: fun((State0 :: term()) -> {Type, State1 :: term()} | done)`.
  """.
  -spec from(Function, State :: term(), Default :: term()) -> array(Type).

  -doc """
  Equivalent to from_list(List, undefined).
  """.
  -spec from_list(List :: [Value :: Type]) -> array(Type).

  -doc """
  Converts a list to an extendible array.
  """.
  -spec from_list(List :: [Value :: Type], Default :: term()) -> array(Type).

  -doc """
  Equivalent to from_orddict(Orddict, undefined).
  """.
  -spec from_orddict(Orddict :: indx_pairs(Value :: Type)) -> array(Type).

  -doc """
  Converts an ordered list of pairs {Index, Value} to a corresponding extendible array.
  """.
  -spec from_orddict(Orddict :: indx_pairs(Value :: Type), Default :: dynamic()) -> array(Type).

  -doc """
  Gets the value of entry I.
  """.
  -spec get(I :: array_indx(), Array :: array(Type)) -> Value :: Type.

  -doc """
  Returns true if X is an array, otherwise false.
  """.
  -spec is_array(X :: term()) -> boolean().

  -doc """
  Checks if the array has fixed size.
  """.
  -spec is_fix(Array :: array()) -> boolean().

  -doc """
  Maps the specified function onto each array element.
  Types: `Function :: fun((Index :: array_indx(), Type1) -> Type2)`.
  """.
  -spec map(Function, Array :: array(Type1)) -> array(Type1 | Type2).

  -doc """
  Combined map and fold over the array elements using the specified function and initial accumulator value.
  Types: `Function :: fun((Index :: array_indx(), Value :: Type, Acc :: A) -> {Type, A})`.
  """.
  -spec mapfoldl(Function, InitialAcc :: A, Array :: array(Type)) -> {array(Type), A}.

  -doc """
  Combined map and fold over the array elements from Low to High using the specified function and initial accumulator value.
  Types: `Low :: array_indx(), High :: array_indx(), Function :: fun((Index :: array_indx(), Value :: Type, Acc :: A) -> {Type, A})`.
  """.
  -spec mapfoldl(Low, High, Function, InitialAcc :: A, Array :: array(Type)) -> {array(Type), A}.

  -doc """
  Combined map and fold over the array elements using the specified function and initial accumulator value.
  Types: `Function :: fun((Index :: array_indx(), Value :: Type, Acc :: A) -> {Type, A})`.
  """.
  -spec mapfoldr(Function, InitialAcc :: A, Array :: array(Type)) -> {array(Type), A}.

  -doc """
  Combined map and fold over the array elements from Low to High using the specified function and initial accumulator value.
  Types: `Low :: array_indx(), High :: array_indx(), Function :: fun((Index :: array_indx(), Value :: Type, Acc :: A) -> {Type, A})`.
  """.
  -spec mapfoldr(Low, High, Function, InitialAcc :: A, Array :: array(Type)) -> {array(Type), A}.

  -doc """
  Creates a new, extendible array with initial size zero.
  """.
  -spec new() -> array().

  -doc """
  Creates a new array according to the specified options.
  """.
  -spec new(Options :: array_opts()) -> array().

  -doc """
  Creates a new array according to the specified size and options.
  """.
  -spec new(Size :: non_neg_integer(), Options :: array_opts()) -> array().

  -doc """
  Prepend a single value to the left side of the array.
  """.
  -spec prepend(Value :: Type, Array :: array(Type)) -> array(Type).

  -doc """
  Makes the array extendible, reversing the effects of fix/1.
  """.
  -spec relax(Array :: array(Type)) -> array(Type).

  -doc """
  Resets entry I to the default value for the array.
  """.
  -spec reset(I :: array_indx(), Array :: array(Type)) -> array(Type).

  -doc """
  Changes the array size to that reported by sparse_size/1.
  """.
  -spec resize(Array :: array(Type)) -> array(Type).

  -doc """
  Change the array size.
  """.
  -spec resize(Size :: non_neg_integer(), Array :: array(Type)) -> array(Type).

  -doc """
  Sets entry I of the array to Value.
  """.
  -spec set(I :: array_indx(), Value :: Type, Array :: array(Type)) -> array(Type).

  -doc """
  Shift the array a number of steps to the left, or to the right if the number is negative.
  """.
  -spec shift(Steps :: integer(), Array :: array(Type)) -> array(Type).

  -doc """
  Gets the number of entries in the array.
  """.
  -spec size(Array :: array()) -> non_neg_integer().

  -doc """
  Extract a slice of the array.
  """.
  -spec slice(I :: array_indx(), Length :: non_neg_integer(), Array :: array(Type)) -> array(Type).

  -doc """
  Folds the array elements using the specified function and initial accumulator value, skipping default-valued entries.
  Types: `Function :: fun((Index :: array_indx(), Value :: Type, Acc :: A) -> A)`.
  """.
  -spec sparse_foldl(Function, InitialAcc :: A, Array :: array(Type)) -> A.

  -doc """
  Folds the array elements from Low to High using the specified function and initial accumulator value, skipping default-valued entries.
  Types: `Function :: fun((Index :: array_indx(), Value :: Type, Acc :: A) -> A)`.
  """.
  -spec sparse_foldl(Low :: array_indx(), High :: array_indx(), Function, InitialAcc :: A, Array :: array(Type)) -> A.

  -doc """
  Folds the array elements right-to-left using the specified function and initial accumulator value, skipping default-valued entries.
  Types: `Function :: fun((Index :: array_indx(), Value :: Type, Acc :: A) -> A)`.
  """.
  -spec sparse_foldr(Function, InitialAcc :: A, Array :: array(Type)) -> A.

  -doc """
  Folds the array elements from High to Low using the specified function and initial accumulator value, skipping default-valued entries.
  Types: `Function :: fun((Index :: array_indx(), Value :: Type, Acc :: A) -> A)`.
  """.
  -spec sparse_foldr(Low :: array_indx(), High :: array_indx(), Function, InitialAcc :: A, Array :: array(Type)) -> A.

  -doc """
  Maps the specified function onto each array element, skipping default-valued entries.
  Types: `Function :: fun((Index :: array_indx(), Type1) -> Type2)`.
  """.
  -spec sparse_map(Function, Array :: array(Type1)) -> array(Type1 | Type2).

  -doc """
  Like mapfoldl/3 but skips default-valued entries.
  Types: `Array :: array(Type1), Function :: fun((Index :: array_indx(), Value :: Type1, Acc :: A) -> {Type2, A}), ArrayRes :: array(Type1 | Type2)`.
  """.
  -spec sparse_mapfoldl(Function, InitialAcc :: A, Array) -> {ArrayRes, A}.

  -doc """
  Like mapfoldl/5 but skips default-valued entries.
  Types: `Low :: array_indx(), High :: array_indx(), Function :: fun((Index :: array_indx(), Value :: Type1, Acc :: A) -> {Type2, A}), Array :: array(Type1), ArrayRes :: array(Type1 | Type2)`.
  """.
  -spec sparse_mapfoldl(Low, High, Function, InitialAcc :: A, Array) -> {ArrayRes, A}.

  -doc """
  Like mapfoldr/3 but skips default-valued entries.
  Types: `Array :: array(Type1), Function :: fun((Index :: array_indx(), Value :: Type1, Acc :: A) -> {Type2, A}), ArrayRes :: array(Type1 | Type2)`.
  """.
  -spec sparse_mapfoldr(Function, InitialAcc :: A, Array) -> {ArrayRes, A}.

  -doc """
  Like mapfoldr/5 but skips default-valued entries.
  Types: `Low :: array_indx(), High :: array_indx(), Function :: fun((Index :: array_indx(), Value :: Type1, Acc :: A) -> {Type2, A}), Array :: array(Type1), ArrayRes :: array(Type1 | Type2)`.
  """.
  -spec sparse_mapfoldr(Low, High, Function, InitialAcc :: A, Array) -> {ArrayRes, A}.

  -doc """
  Gets the number of entries in the array up until the last non-default-valued entry.
  """.
  -spec sparse_size(Array :: array()) -> non_neg_integer().

  -doc """
  Converts the array to a list, skipping default-valued entries.
  """.
  -spec sparse_to_list(Array :: array(Type)) -> [Value :: Type].

  -doc """
  Converts the array to an ordered list of pairs {Index, Value}, skipping default-valued entries.
  """.
  -spec sparse_to_orddict(Array :: array(Type)) -> indx_pairs(Value :: Type).

  -doc """
  Converts the array to a list.
  """.
  -spec to_list(Array :: array(Type)) -> [Value :: Type].

  -doc """
  Converts the array to an ordered list of pairs {Index, Value}.
  """.
  -spec to_orddict(Array :: array(Type)) -> indx_pairs(Value :: Type).
