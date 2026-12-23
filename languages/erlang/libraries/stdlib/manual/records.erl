-doc """
Erlang/OTP stdlib module. Call its exports as `records:Function(Args)`.
""".
-module(records).

  -doc """
  Takes Fields and creates a native record Record with module Module and name RecordName.
  """.
  -spec create(Module :: module(), RecordName :: atom(), Fields :: [{atom(), term()}], Options :: create_options()) -> record().

  -doc """
  Returns value Value associated with Key if native record Record contains Key.
  Types: `Key :: atom(), Record :: record()`.
  """.
  -spec get(Key, Record) -> dynamic().

  -doc """
  Retrieves the definition for native record Name in module Module.
  """.
  -spec get_definition(Module :: module(), RecordName :: atom()) -> {create_options(), [{FieldName :: atom(), Default :: dynamic()} | (FieldName :: atom())]}.

  -doc """
  Returns a complete list of field names (keys) in native record Record, in the order of declaration.
  Types: `Record :: record(), Name :: atom()`.
  """.
  -spec get_field_names(Record) -> [Name].

  -doc """
  Returns the module Module in which the native record Record is defined.
  Types: `Record :: record(), Module :: module()`.
  """.
  -spec get_module(Record) -> Module.

  -doc """
  Returns the name Name of the native record Record.
  Types: `Record :: record(), Name :: atom()`.
  """.
  -spec get_name(Record) -> Name.

  -doc """
  Returns true if native record Record is exported; otherwise, returns false.
  """.
  -spec is_exported(record()) -> boolean().

  -doc """
  Takes a map FieldsMap and updates the values in native record Src as defined in module Module with name RecordName.
  """.
  -spec update(Src :: record(), Module :: module(), RecordName :: atom(), FieldsMap :: #{atom() => term()}) -> record().
