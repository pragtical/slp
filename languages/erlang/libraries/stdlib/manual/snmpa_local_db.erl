-doc """
Erlang/OTP snmp module. Call its exports as `snmpa_local_db:Function(Args)`.
""".
-module(snmpa_local_db).

  -doc """
  This function can be used to manually dump the database to file.
  Types: `Reason :: term()`.
  """.
  -spec dump() -> ok | {error, Reason}.

  -doc """
  Performs an ets/dets matching on the table.
  Types: `Table :: snmpa:name_db() | snmpa:name(), Pattern :: ets:match_pattern(), Match :: term()`.
  """.
  -spec match(Table, Pattern) -> [Match].

  -doc """
  Equivalent to print/2.
  """.
  -spec print() -> term().

  -doc """
  Equivalent to print/2.
  Types: `Table :: snmpa:name()`.
  """.
  -spec print(Table) -> term().

  -doc """
  Prints the contents of the database on screen. This is useful for debugging since the STANDARD-MIB and OTP-SNMPEA-MIB (and maybe your own MIBs) are stored in snmpa_local_db.
  Types: `Table :: snmpa:name(), Db :: volatile | persistent`.
  """.
  -spec print(Table, Db) -> term().

  -doc """
  Creates a table. If the table already exist, the old copy is destroyed.
  Types: `Table :: snmpa:name_db() | snmpa:name()`.
  """.
  -spec table_create(Table) -> boolean().

  -doc """
  Creates a row in a table. Row is a tuple with values for all columns, including the index columns.
  Types: `Table :: snmpa:name_db() | snmpa:name(), RowIndex :: snmp:row_index(), Row :: tuple()`.
  """.
  -spec table_create_row(Table, RowIndex, Row) -> boolean().

  -doc """
  Deletes a table.
  Types: `Table :: snmpa:name_db() | snmpa:name()`.
  """.
  -spec table_delete(Table) -> true.

  -doc """
  Deletes the row in the table.
  Types: `Table :: snmpa:name_db() | snmpa:name(), RowIndex :: snmp:row_index()`.
  """.
  -spec table_delete_row(Table, RowIndex) -> boolean().

  -doc """
  Checks if a table exists.
  Types: `Table :: snmpa:name_db() | snmpa:name()`.
  """.
  -spec table_exists(Table) -> boolean().

  -doc """
  Get a column value (element) from a row of the table.
  Types: `Table :: snmpa:name_db() | snmpa:name(), RowIndex :: snmp:row_index(), Col :: snmp:column(), Value :: term()`.
  """.
  -spec table_get_element(Table, RowIndex, Col) -> {value, Value} | undefined.

  -doc """
  Row is a tuple with values for all columns, including the index columns.
  Types: `Table :: snmpa:name_db() | snmpa:name(), RowIndex :: snmp:row_index(), Row :: tuple()`.
  """.
  -spec table_get_row(Table, RowIndex) -> Row | undefined.

  -doc """
  Update the specified columnar objects of the row of this table.
  Types: `Table :: snmpa:name_db() | snmpa:name(), RowIndex :: snmp:row_index(), Cols :: [{Col, Value}], Col :: snmp:column(), Value :: term()`.
  """.
  -spec table_set_elements(Table, RowIndex, Cols) -> boolean().
