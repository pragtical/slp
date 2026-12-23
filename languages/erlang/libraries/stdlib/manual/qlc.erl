-doc """
Erlang/OTP stdlib module. Call its exports as `qlc:Function(Args)`.
""".
-module(qlc).

  -doc """
  Returns a query handle. When evaluating query handle QH, all answers to the first query handle in QHL are returned, followed by all answers to the remaining query handles in QHL.
  Types: `QHL :: [query_handle_or_list()], QH :: query_handle()`.
  """.
  -spec append(QHL) -> QH.

  -doc """
  Returns a query handle. When evaluating query handle QH3, all answers to QH1 are returned, followed by all answers to QH2.
  Types: `QH1 :: query_handle_or_list(), QH2 :: query_handle_or_list(), QH3 :: query_handle()`.
  """.
  -spec append(QH1, QH2) -> QH3.

  -doc """
  Equivalent to cursor(QH, []).
  Types: `QH :: query_handle_or_list(), Cursor :: query_cursor()`.
  """.
  -spec cursor(QH) -> Cursor.

  -doc """
  Creates a query cursor and makes the calling process the owner of the cursor.
  Types: `QH :: query_handle_or_list(), Options :: [Option] | Option, Option :: {cache_all, cache()} | cache_all | {max_list_size, max_list_size()} | {spawn_options, spawn_options()} | {tmpdir_usage, tmp_file_usage()} | {tmpdir, tmp_directory()} | {unique_all, boolean()} | unique_all, Cursor :: query_cursor()`.
  """.
  -spec cursor(QH, Options) -> Cursor.

  -doc """
  Deletes a query cursor. Only the owner of the cursor can delete the cursor.
  Types: `QueryCursor :: query_cursor()`.
  """.
  -spec delete_cursor(QueryCursor) -> ok.

  -doc """
  Equivalent to eval(QH, []).
  Types: `QH :: query_handle_or_list(), Answers :: answers(), Error :: {error, module(), Reason}, Reason :: file_sorter:reason()`.
  """.
  -spec e(QH) -> Answers | Error.

  -doc """
  Equivalent to eval(QH, Options).
  Types: `QH :: query_handle_or_list(), Options :: [Option] | Option, Option :: {cache_all, cache()} | cache_all | {max_list_size, max_list_size()} | {tmpdir_usage, tmp_file_usage()} | {tmpdir, tmp_directory()} | {unique_all, boolean()} | unique_all, Answers :: answers(), Error :: {error, module(), Reason}, Reason :: file_sorter:reason()`.
  """.
  -spec e(QH, Options) -> Answers | Error.

  -doc """
  Equivalent to eval(QH, []).
  Types: `QH :: query_handle_or_list(), Answers :: answers(), Error :: {error, module(), Reason}, Reason :: file_sorter:reason()`.
  """.
  -spec eval(QH) -> Answers | Error.

  -doc """
  Evaluates a query handle in the calling process and collects all answers in a list.
  Types: `QH :: query_handle_or_list(), Answers :: answers(), Options :: [Option] | Option, Option :: {cache_all, cache()} | cache_all | {max_list_size, max_list_size()} | {tmpdir_usage, tmp_file_usage()} | {tmpdir, tmp_directory()} | {unique_all, boolean()} | unique_all, Error :: {error, module(), Reason}, Reason :: file_sorter:reason()`.
  """.
  -spec eval(QH, Options) -> Answers | Error.

  -doc """
  Equivalent to fold(Function, Acc0, QH, []).
  Types: `QH :: query_handle_or_list(), Function :: fun((answer(), AccIn) -> AccOut), Acc0 :: term(), Acc1 :: term(), AccIn :: term(), AccOut :: term(), Error :: {error, module(), Reason}, Reason :: file_sorter:reason()`.
  """.
  -spec fold(Function, Acc0, QH) -> Acc1 | Error.

  -doc """
  Calls Function on successive answers to the query handle together with an extra argument AccIn.
  Types: `QH :: query_handle_or_list(), Function :: fun((answer(), AccIn) -> AccOut), Acc0 :: term(), Acc1 :: term(), AccIn :: term(), AccOut :: term(), Options :: [Option] | Option, Option :: {cache_all, cache()} | cache_all | {max_list_size, max_list_size()} | {tmpdir_usage, tmp_file_usage()} | {tmpdir, tmp_directory()} | {unique_all, boolean()} | unique_all, Error :: {error, module(), Reason}, Reason :: file_sorter:reason()`.
  """.
  -spec fold(Function, Acc0, QH, Options) -> Acc1 | Error.

  -doc """
  Returns a descriptive string in English of an error tuple returned by some of the functions of the qlc module or the parse transform. This function is mainly used by the compiler invoking the parse transform.
  Types: `Error :: {error, module(), term()} | atom() | {atom(), term()} | {atom(), term(), term()}, Chars :: io_lib:chars()`.
  """.
  -spec format_error(Error) -> Chars.

  -doc """
  Equivalent to info(QH, []).
  Types: `QH :: query_handle_or_list(), Info :: abstract_expr() | string()`.
  """.
  -spec info(QH) -> Info.

  -doc """
  Returns information about a query handle. The information describes the simplifications and optimizations that are the results of preparing the query for evaluation. This function is probably mainly useful during debugging.
  Types: `QH :: query_handle_or_list(), Options :: [Option] | Option, Option :: EvalOption | ReturnOption, EvalOption :: {cache_all, cache()} | cache_all | {max_list_size, max_list_size()} | {tmpdir_usage, tmp_file_usage()} | {tmpdir, tmp_directory()} | {unique_all, boolean()} | unique_all, ReturnOption :: {depth, Depth} | {flat, boolean()} | {format, Format} | {n_elements, NElements}, Depth :: infinity | non_neg_integer(), Format :: abstract_code | string, NElements :: infinity | pos_integer(), Info :: abstract_expr() | string()`.
  """.
  -spec info(QH, Options) -> Info.

  -doc """
  Equivalent to keysort(KeyPos, QH1, []).
  Types: `KeyPos :: key_pos(), QH1 :: query_handle_or_list(), QH2 :: query_handle()`.
  """.
  -spec keysort(KeyPos, QH1) -> QH2.

  -doc """
  Returns a query handle. When evaluating query handle QH2, the answers to query handle QH1 are sorted by file_sorter:keysort/4 according to the options.
  Types: `KeyPos :: key_pos(), SortOptions :: sort_options(), QH1 :: query_handle_or_list(), QH2 :: query_handle()`.
  """.
  -spec keysort(KeyPos, QH1, SortOptions) -> QH2.

  -doc """
  Equivalent to next_answers(C, 10).
  Types: `QueryCursor :: query_cursor(), Answers :: answers(), Error :: {error, module(), Reason}, Reason :: file_sorter:reason()`.
  """.
  -spec next_answers(QueryCursor) -> Answers | Error.

  -doc """
  Returns some or all of the remaining answers to a query cursor. Only the owner of QueryCursor can retrieve answers.
  Types: `QueryCursor :: query_cursor(), Answers :: answers(), NumberOfAnswers :: all_remaining | pos_integer(), Error :: {error, module(), Reason}, Reason :: file_sorter:reason()`.
  """.
  -spec next_answers(QueryCursor, NumberOfAnswers) -> Answers | Error.

  -doc """
  Equivalent to q(QLC, []).
  Types: `QLC :: query_list_comprehension(), QH :: query_handle()`.
  """.
  -spec q(QLC) -> QH.

  -doc """
  Returns a query handle for a QLC. The QLC must be the first argument to this function, otherwise it is evaluated as an ordinary list comprehension. It is also necessary to add the following line to the source code:
  Types: `QH :: query_handle(), Options :: [Option] | Option, Option :: {max_lookup, MaxLookup} | {cache, cache()} | cache | {join, Join} | {lookup, Lookup} | {unique, boolean()} | unique, MaxLookup :: non_neg_integer() | infinity, Join :: any | lookup | merge | nested_loop, Lookup :: boolean() | any, QLC :: query_list_comprehension()`.
  """.
  -spec q(QLC, Options) -> QH.

  -doc """
  Equivalent to sort(QH, []).
  Types: `QH1 :: query_handle_or_list(), QH2 :: query_handle()`.
  """.
  -spec sort(QH1) -> QH2.

  -doc """
  Returns a query handle. When evaluating query handle QH2, the answers to query handle QH1 are sorted by file_sorter:sort/3 according to the options.
  Types: `SortOptions :: sort_options(), QH1 :: query_handle_or_list(), QH2 :: query_handle()`.
  """.
  -spec sort(QH1, SortOptions) -> QH2.

  -doc """
  Equivalent to string_to_handle(QueryString, []).
  Types: `QueryString :: string(), QH :: query_handle(), Error :: {error, module(), Reason}, Reason :: erl_parse:error_info() | erl_scan:error_info()`.
  """.
  -spec string_to_handle(QueryString) -> QH | Error.

  -doc """
  Equivalent to string_to_handle(QueryString, Options, erl_eval:new_bindings()).
  Types: `QueryString :: string(), Options :: [Option] | Option, Option :: {max_lookup, MaxLookup} | {cache, cache()} | cache | {join, Join} | {lookup, Lookup} | {unique, boolean()} | unique, MaxLookup :: non_neg_integer() | infinity, Join :: any | lookup | merge | nested_loop, Lookup :: boolean() | any, QH :: query_handle(), Error :: {error, module(), Reason}, Reason :: erl_parse:error_info() | erl_scan:error_info()`.
  """.
  -spec string_to_handle(QueryString, Options) -> QH | Error.

  -doc """
  A string version of q/1,2. When the query handle is evaluated, the fun created by the parse transform is interpreted by erl_eval. The query string is to be one single QLC terminated by a period.
  Types: `QueryString :: string(), Options :: [Option] | Option, Option :: {max_lookup, MaxLookup} | {cache, cache()} | cache | {join, Join} | {lookup, Lookup} | {unique, boolean()} | unique, MaxLookup :: non_neg_integer() | infinity, Join :: any | lookup | merge | nested_loop, Lookup :: boolean() | any, Bindings :: erl_eval:binding_struct(), QH :: query_handle(), Error :: {error, module(), Reason}, Reason :: erl_parse:error_info() | erl_scan:error_info()`.
  """.
  -spec string_to_handle(QueryString, Options, Bindings) -> QH | Error.

  -doc """
  Returns a query handle for a QLC table. In Erlang/OTP there is support for ETS, Dets, and Mnesia tables, but many other data structures can be turned into QLC tables. This is accomplished by letting function(s) in the module implementing the data structure create a query handle by calling qlc:table/2.
  Types: `TraverseFun :: TraverseFun0 | TraverseFun1, TraverseFun0 :: fun(() -> TraverseResult), TraverseFun1 :: fun((match_expression()) -> TraverseResult), TraverseResult :: Objects | term(), Objects :: [] | [term() | ObjectList], ObjectList :: TraverseFun0 | Objects, Options :: [Option] | Option, Option :: {format_fun, FormatFun} | {info_fun, InfoFun} | {lookup_fun, LookupFun} | {parent_fun, ParentFun} | {post_fun, PostFun} | {pre_fun, PreFun} | {key_equality, KeyComparison}, FormatFun :: undefined | fun((SelectedObjects) -> FormatedTable), SelectedObjects :: all | {all, NElements, DepthFun} | {match_spec, match_expression()} | {lookup, Position, Keys} | {lookup, Position, Keys, NElements, DepthFun}, NElements :: infinity | pos_integer(), DepthFun :: fun((term()) -> term()), FormatedTable :: {Mod, Fun, Args} | abstract_expr() | string(), InfoFun :: undefined | fun((InfoTag) -> InfoValue), InfoTag :: indices | is_unique_objects | keypos | num_of_objects, InfoValue :: undefined | term(), LookupFun :: undefined | fun((Position, Keys) -> LookupResult), LookupResult :: [term()] | term(), ParentFun :: undefined | fun(() -> ParentFunValue), PostFun :: undefined | fun(() -> term()), PreFun :: undefined | fun((PreArgs) -> term()), PreArgs :: [PreArg], PreArg :: {parent_value, ParentFunValue} | {stop_fun, StopFun}, ParentFunValue :: undefined | term(), StopFun :: undefined | fun(() -> term()), KeyComparison :: '=:=' | '==', Position :: pos_integer(), Keys :: [term()], Mod :: atom(), Fun :: atom(), Args :: [term()], QH :: query_handle()`.
  """.
  -spec table(TraverseFun, Options) -> QH.
