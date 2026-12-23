-doc """
Erlang/OTP snmp module. Call its exports as `snmp_generic:Function(Args)`.
""".
-module(snmp_generic).

  -doc """
  Gets the index types of Name
  Types: `Name :: snmpa:name() | snmpa:name_db(), IndexTypes :: [snmp:asn1_type()]`.
  """.
  -spec get_index_types(Name) -> IndexTypes.

  -doc """
  Gets the value of the status column from Cols.
  Types: `Name :: snmpa:name() | snmpa:name_db(), Cols :: columns(), StatusCol :: term()`.
  """.
  -spec get_status_col(Name, Cols) -> false | {value, StatusCol}.

  -doc """
  Get a specific table info item or, if Item has the value 'all', a two tuple list (property list) is instead returned with all the items and their respctive values of the given table.
  Types: `Name :: snmpa:name() | snmpa:name_db(), Result :: pos_integer(); (Name, Item :: defvals) -> Result when Name :: snmpa:name() | snmpa:name_db(), Result :: [{Col, DefVal}], Col :: pos_integer(), DefVal :: term(); (Name, Item :: status_col) -> Result when Name :: snmpa:name() | snmpa:name_db(), Result :: pos_integer(); (Name, Item :: not_accessible) -> Result when Name :: snmpa:name() | snmpa:name_db(), Result :: [pos_integer()]; (Name, Item :: index_types) -> Result when Name :: snmpa:name() | snmpa:name_db(), Result :: [snmp:asn1_type()]; (Name, Item :: first_accessible) -> Result when Name :: snmpa:name() | snmpa:name_db(), Result :: pos_integer(); (Name, Item :: first_own_index) -> Result when Name :: snmpa:name() | snmpa:name_db(), Result :: non_neg_integer(); (Name, Item :: all) -> Result when Name :: snmpa:name() | snmpa:name_db(), Result :: [{table_info_item(), term()}]`.
  """.
  -spec get_table_info(Name, Item :: nbr_of_cols) -> Result.

  -doc """
  This is the default instrumentation function for tables.
  Types: `Op :: new | delete, NameDb :: snmpa:name_db(), Return :: term()`.
  """.
  -spec table_func(Op, NameDb) -> Return.

  -doc """
  This is the default instrumentation function for tables.
  Types: `Op :: get | get_next | is_set_ok | set | undo, RowIndex :: snmp:row_index(), Cols :: columns(), NameDb :: snmpa:name_db(), Return :: term()`.
  """.
  -spec table_func(Op, RowIndex, Cols, NameDb) -> Return.

  -doc """
  Returns a list with values for all columns in Cols. If a column is undefined, its value is noinit.
  Types: `NameDb :: snmpa:name_db(), RowIndex :: snmp:row_index(), Cols :: columns(), Values :: [noinit | Value], Value :: term()`.
  """.
  -spec table_get_elements(NameDb, RowIndex, Cols) -> Values.

  -doc """
  Finds the indices of the next row in the table. RestOid does not have to specify an existing row.
  Types: `NameDb :: snmpa:name_db(), RestOid :: [integer()], Result :: RowIndex | endOfTable, RowIndex :: snmp:row_index()`.
  """.
  -spec table_next(NameDb, RestOid) -> Result.

  -doc """
  Checks if a row in a table exists.
  Types: `NameDb :: snmpa:name_db(), RowIndex :: snmp:row_index(), Result :: boolean()`.
  """.
  -spec table_row_exists(NameDb, RowIndex) -> Result.

  -doc """
  Sets the elements in Cols to the row specified by RowIndex. No checks are performed on the new values.
  Types: `NameDb :: snmpa:name_db(), RowIndex :: snmp:row_index(), Columns :: [{Column, Value}], Column :: column(), Value :: term(), Result :: boolean()`.
  """.
  -spec table_set_elements(NameDb, RowIndex, Columns) -> Result.

  -doc """
  This is the default instrumentation function for variables.
  Types: `Name :: snmpa:name() | snmpa:name_db(), Result :: ok | boolean(); (Op :: delete, Name) -> Result when Name :: snmpa:name() | snmpa:name_db(), Result :: ok; (Op :: get, Name) -> Result when Name :: snmpa:name() | snmpa:name_db(), Result :: {value, Value} | genErr, Value :: term()`.
  """.
  -spec variable_func(Op :: new, Name) -> Result.

  -doc """
  This is the default instrumentation function for variables with operations; is_set_ok | set | undo.
  Types: `Value :: term(), Name :: snmpa:name() | snmpa:name_db(), Result :: noError; (Op :: set, Value, Name) -> Result when Value :: term(), Name :: snmpa:name() | snmpa:name_db(), Result :: noError | commitFailed; (Op :: undo, Value, Name) -> Result when Value :: term(), Name :: snmpa:name() | snmpa:name_db(), Result :: noError`.
  """.
  -spec variable_func(Op :: is_set_ok, Value, Name) -> Result.

  -doc """
  Gets the value of a variable.
  Types: `Name :: snmpa:name() | snmpa:name_db(), Value :: term()`.
  """.
  -spec variable_get(Name) -> {value, Value} | undefined.

  -doc """
  Sets a new value to a variable. The variable is created if it does not exist. No checks are made on the type of the new value.
  Types: `Name :: snmpa:name() | snmpa:name_db(), Value :: term()`.
  """.
  -spec variable_set(Name, Value) -> boolean().
