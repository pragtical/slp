-doc """
Erlang/OTP snmp module. Call its exports as `snmp_index:Function(Args)`.
""".
-module(snmp_index).

  -doc """
  Deletes a complete index structure (i.e. the ets table holding the index). The index can no longer be referenced after this call. See the warning note above.
  Types: `Index :: index()`.
  """.
  -spec delete(Index) -> true.

  -doc """
  Deletes a key and its value from the index structure. Returns a new structure.
  Types: `Index :: index(), Key :: key(), NewIndex :: index()`.
  """.
  -spec delete(Index, Key) -> NewIndex.

  -doc """
  Gets the item with key KeyOid. Could be used from within an SNMP instrumentation function.
  Types: `Index :: index(), KeyOid :: snmp:oid(), Value :: term()`.
  """.
  -spec get(Index, KeyOid) -> {ok, {KeyOid, Value}} | undefined.

  -doc """
  Gets the last item in the index structure.
  Types: `Index :: index(), KeyOid :: snmp:oid(), Value :: term()`.
  """.
  -spec get_last(Index) -> {ok, {KeyOid, Value}} | undefined.

  -doc """
  Gets the next item in the SNMP lexicographic ordering, after KeyOid in the index structure. KeyOid does not have to refer to an existing item in the index.
  Types: `Index :: index(), KeyOid :: snmp:oid(), NextKeyOid :: snmp:oid(), Value :: term()`.
  """.
  -spec get_next(Index, KeyOid) -> {ok, {NextKeyOid, Value}} | undefined.

  -doc """
  Inserts a new key value tuple into the index structure. If an item with the same key already exists, the new Value overwrites the old value.
  Types: `Index :: index(), Key :: key(), Value :: term(), NewIndex :: index()`.
  """.
  -spec insert(Index, Key, Value) -> NewIndex.

  -doc """
  Converts Key to an OBJECT IDENTIFIER.
  Types: `Index :: index(), Key :: key(), KeyOid :: snmp:oid()`.
  """.
  -spec key_to_oid(Index, Key) -> KeyOid.

  -doc """
  Create an new anonymous snmp index structure.
  Types: `KeyTypes :: key_types(), Index :: index()`.
  """.
  -spec new(KeyTypes) -> Index.

  -doc """
  Creates a new named snmp index structure.
  Types: `KeyTypes :: key_types(), Name :: atom(), Index :: index()`.
  """.
  -spec new(KeyTypes, Name) -> Index.
