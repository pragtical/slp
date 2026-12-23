-doc """
Erlang/OTP odbc module. Call its exports as `odbc:Function(Args)`.
""".
-module(odbc).

  -doc """
  Equivalent to commit/3.
  Types: `ConnectionReference :: connection_reference(), CommitMode :: commit | rollback, Reason :: not_an_explicit_commit_connection | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec commit(ConnectionReference, CommitMode) -> ok | {error, Reason}.

  -doc """
  Commits or rollbacks a transaction. Needed on connections where automatic commit is turned off.
  Types: `ConnectionReference :: connection_reference(), CommitMode :: commit | rollback, TimeOut :: erlang:timeout(), Reason :: not_an_explicit_commit_connection | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec commit(ConnectionReference, CommitMode, TimeOut) -> ok | {error, Reason}.

  -doc """
  Opens a connection to the database. The connection is associated with the process that created it and can only be accessed through it. This function may spawn new processes to handle the connection. These processes will terminate if the process that created the connection dies or if you call disconnect/1.
  Types: `ConnectionStr :: string(), Options :: [{auto_commit, on | off} | {timeout, timeout()} | {binary_strings, on | off} | {tuple_row, on | off} | {scrollable_cursors, on | off} | {trace_driver, on | off} | {extended_errors, on | off} | {max_long_column_size, 0..4294967295}], ConnectionReferense :: connection_reference(), Reason :: port_program_executable_not_found | common_reason()`.
  """.
  -spec connect(ConnectionStr, Options) -> {ok, ConnectionReferense} | {error, Reason}.

  -doc """
  Equivalent to describe_table/3.
  Types: `ConnectionReference :: connection_reference(), Table :: string(), Description :: [{col_name(), odbc_data_type()}], Reason :: process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec describe_table(ConnectionReference, Table) -> {ok, Description} | {error, Reason}.

  -doc """
  Queries the database to find out the ODBC data types of the columns of the table Table.
  Types: `ConnectionReference :: connection_reference(), Table :: string(), TimeOut :: erlang:timeout(), Description :: [{col_name(), odbc_data_type()}], Reason :: process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec describe_table(ConnectionReference, Table, TimeOut) -> {ok, Description} | {error, Reason}.

  -doc """
  Closes a connection to a database. This will also terminate all processes that may have been spawned when the connection was opened. This call will always succeed. If the connection cannot be disconnected gracefully it will be brutally killed. However you may receive an error message as result if you try to disconnect a connection started by another process.
  Types: `ConnectionReferense :: connection_reference(), Reason :: process_not_owner_of_odbc_connection | extended_error()`.
  """.
  -spec disconnect(ConnectionReferense) -> ok | {error, Reason}.

  -doc """
  Equivalent to first/2.
  Types: `ConnectionReference :: connection_reference(), Result :: selected(), Reason :: result_set_does_not_exist | driver_does_not_support_function | scrollable_cursors_disabled | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec first(ConnectionReference) -> Result | {error, Reason}.

  -doc """
  Returns the first row of the result set and positions a cursor at this row.
  Types: `ConnectionReference :: connection_reference(), TimeOut :: erlang:timeout(), Result :: selected(), Reason :: result_set_does_not_exist | driver_does_not_support_function | scrollable_cursors_disabled | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec first(ConnectionReference, TimeOut) -> Result | {error, Reason}.

  -doc """
  Equivalent to last/2.
  Types: `ConnectionReference :: connection_reference(), Result :: selected(), Reason :: result_set_does_not_exist | driver_does_not_support_function | scrollable_cursors_disabled | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec last(ConnectionReference) -> Result | {error, Reason}.

  -doc """
  Returns the last row of the result set and positions a cursor at this row.
  Types: `ConnectionReference :: connection_reference(), TimeOut :: erlang:timeout(), Result :: selected(), Reason :: result_set_does_not_exist | driver_does_not_support_function | scrollable_cursors_disabled | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec last(ConnectionReference, TimeOut) -> Result | {error, Reason}.

  -doc """
  Equivalent to next/2.
  Types: `ConnectionReference :: connection_reference(), Result :: selected(), Reason :: result_set_does_not_exist | driver_does_not_support_function | scrollable_cursors_disabled | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec next(ConnectionReference) -> Result | {error, Reason}.

  -doc """
  Returns the next row of the result set relative the current cursor position and positions the cursor at this row. If the cursor is positioned at the last row of the result set when this function is called the returned value will be {selected, ColNames,[]} e.i. the list of row values is empty indicating that there is no more data to fetch.
  Types: `ConnectionReference :: connection_reference(), TimeOut :: erlang:timeout(), Result :: selected(), Reason :: result_set_does_not_exist | driver_does_not_support_function | scrollable_cursors_disabled | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec next(ConnectionReference, TimeOut) -> Result | {error, Reason}.

  -doc """
  Equivalent to param_query/4.
  Types: `ConnectionReference :: connection_reference(), SQLQuery :: string(), Params :: [{odbc_data_type(), [value()]}] | [{odbc_data_type(), in | out | inout, [value()]}], Result :: selected() | updated(), Reason :: driver_does_not_support_function | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec param_query(ConnectionReference, SQLQuery, Params) -> Result | {error, Reason}.

  -doc """
  Executes a parameterized SQL query. For an example see the "Using the Erlang API" in the Erlang ODBC User's Guide.
  Types: `ConnectionReference :: connection_reference(), SQLQuery :: string(), Params :: [{odbc_data_type(), [value()]}] | [{odbc_data_type(), in | out | inout, [value()]}], TimeOut :: erlang:timeout(), Result :: selected() | updated(), Reason :: driver_does_not_support_function | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec param_query(ConnectionReference, SQLQuery, Params, TimeOut) -> Result | {error, Reason}.

  -doc """
  Equivalent to prev/2.
  Types: `ConnectionReference :: connection_reference(), Result :: selected(), Reason :: result_set_does_not_exist | driver_does_not_support_function | scrollable_cursors_disabled | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec prev(ConnectionReference) -> Result | {error, Reason}.

  -doc """
  Returns the previous row of the result set relative the current cursor position and positions the cursor at this row.
  Types: `ConnectionReference :: connection_reference(), TimeOut :: erlang:timeout(), Result :: selected(), Reason :: result_set_does_not_exist | driver_does_not_support_function | scrollable_cursors_disabled | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec prev(ConnectionReference, TimeOut) -> Result | {error, Reason}.

  -doc """
  Equivalent to select/4.
  Types: `ConnectionReference :: connection_reference(), Position :: next | {relative, integer()} | {absolute, integer()}, N :: integer(), Result :: selected(), Reason :: result_set_does_not_exist | driver_does_not_support_function | scrollable_cursors_disabled | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec select(ConnectionReference, Position, N) -> Result | {error, Reason}.

  -doc """
  Selects N consecutive rows of the result set. 
  Types: `ConnectionReference :: connection_reference(), Position :: next | {relative, integer()} | {absolute, integer()}, N :: integer(), TimeOut :: erlang:timeout(), Result :: selected(), Reason :: result_set_does_not_exist | driver_does_not_support_function | scrollable_cursors_disabled | process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec select(ConnectionReference, Position, N, TimeOut) -> Result | {error, Reason}.

  -doc """
  Equivalent to select_count/3.
  Types: `ConnectionReference :: connection_reference(), SQLQuery :: string(), NrRows :: n_rows(), Reason :: process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec select_count(ConnectionReference, SQLQuery) -> {ok, NrRows} | {error, Reason}.

  -doc """
  Executes a SQL SELECT query and associates the result set with the connection. A cursor is positioned before the first row in the result set and the tuple {ok, NrRows} is returned.
  Types: `ConnectionReference :: connection_reference(), SQLQuery :: string(), TimeOut :: erlang:timeout(), NrRows :: n_rows(), Reason :: process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec select_count(ConnectionReference, SQLQuery, TimeOut) -> {ok, NrRows} | {error, Reason}.

  -doc """
  Equivalent to sql_query/3.
  Types: `ConnectionReference :: connection_reference(), SQLQuery :: string(), Result :: updated() | selected(), Reason :: process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec sql_query(ConnectionReference, SQLQuery) -> Result | {error, Reason}.

  -doc """
  Executes a SQL query or a batch of SQL queries. If it is a SELECT query the result set is returned, on the format {selected, ColNames, Rows}. For other query types the tuple {updated, NRows} is returned, and for batched queries, if the driver supports them, this function can also return a list of result tuples.
  Types: `ConnectionReference :: connection_reference(), SQLQuery :: string(), TimeOut :: erlang:timeout(), Result :: updated() | selected(), Reason :: process_not_owner_of_odbc_connection | common_reason()`.
  """.
  -spec sql_query(ConnectionReference, SQLQuery, TimeOut) -> Result | {error, Reason}.

  -doc """
  Equivalent to start/1.
  Types: `Reason :: term()`.
  """.
  -spec start() -> ok | {error, Reason}.

  -doc """
  Starts the odbc application. Default type is temporary. See application(3)
  Types: `Type :: permanent | transient | temporary, Reason :: term()`.
  """.
  -spec start(Type) -> ok | {error, Reason}.

  -doc """
  Stops the odbc application. See application(3)
  """.
  -spec stop() -> ok.
