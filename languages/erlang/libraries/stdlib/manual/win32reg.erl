-doc """
Erlang/OTP stdlib module. Call its exports as `win32reg:Function(Args)`.
""".
-module(win32reg).

  -doc """
  Changes the current key to another key. Works like cd. The key can be specified as a relative path or as an absolute path, starting with \.
  Types: `RegHandle :: reg_handle(), Key :: string(), ReturnValue :: ok | {error, ErrorId :: atom()}`.
  """.
  -spec change_key(RegHandle, Key) -> ReturnValue.

  -doc """
  Creates a key, or just changes to it, if it is already there. Works like a combination of mkdir and cd. Calls the Win32 API function RegCreateKeyEx().
  Types: `RegHandle :: reg_handle(), Key :: string(), ReturnValue :: ok | {error, ErrorId :: atom()}`.
  """.
  -spec change_key_create(RegHandle, Key) -> ReturnValue.

  -doc """
  Closes the registry. After that, the RegHandle cannot be used.
  Types: `RegHandle :: reg_handle()`.
  """.
  -spec close(RegHandle) -> ok.

  -doc """
  Returns the path to the current key. This is the equivalent of pwd.
  Types: `RegHandle :: reg_handle(), ReturnValue :: {ok, string()}`.
  """.
  -spec current_key(RegHandle) -> ReturnValue.

  -doc """
  Deletes the current key, if it is valid. Calls the Win32 API function RegDeleteKey(). Notice that this call does not change the current key (unlike change_key_create/2). This means that after the call, the current key is invalid.
  Types: `RegHandle :: reg_handle(), ReturnValue :: ok | {error, ErrorId :: atom()}`.
  """.
  -spec delete_key(RegHandle) -> ReturnValue.

  -doc """
  Deletes a named value on the current key. The atom default is used for the default value.
  Types: `RegHandle :: reg_handle(), Name :: name(), ReturnValue :: ok | {error, ErrorId :: atom()}`.
  """.
  -spec delete_value(RegHandle, Name) -> ReturnValue.

  -doc """
  Expands a string containing environment variables between percent characters. Anything between two % is taken for an environment variable, and is replaced by the value. Two consecutive % are replaced by one %.
  Types: `String :: string(), ExpandedString :: string()`.
  """.
  -spec expand(String) -> ExpandedString.

  -doc """
  Converts a POSIX error code to a string (by calling file:format_error/1).
  Types: `ErrorId :: atom(), ErrorString :: string()`.
  """.
  -spec format_error(ErrorId) -> ErrorString.

  -doc """
  Opens the registry for reading or writing. The current key is the root (HKEY_CLASSES_ROOT). Flag read in the mode list can be omitted.
  Types: `OpenModeList :: [OpenMode], OpenMode :: read | write, ReturnValue :: {ok, RegHandle} | {error, ErrorId :: enotsup}, RegHandle :: reg_handle()`.
  """.
  -spec open(OpenModeList) -> ReturnValue.

  -doc """
  Sets the named (or default) value to value. Calls the Win32 API function RegSetValueEx(). The value can be of three types, and the corresponding registry type is used. The supported types are the following:
  Types: `RegHandle :: reg_handle(), Name :: name(), Value :: value(), ReturnValue :: ok | {error, ErrorId :: atom()}`.
  """.
  -spec set_value(RegHandle, Name, Value) -> ReturnValue.

  -doc """
  Returns a list of subkeys to the current key. Calls the Win32 API function EnumRegKeysEx().
  Types: `RegHandle :: reg_handle(), ReturnValue :: {ok, [SubKey]} | {error, ErrorId :: atom()}, SubKey :: string()`.
  """.
  -spec sub_keys(RegHandle) -> ReturnValue.

  -doc """
  Retrieves the named value (or default) on the current key. Registry values of type REG_SZ are returned as strings. Type REG_DWORD values are returned as integers. All other types are returned as binaries.
  Types: `RegHandle :: reg_handle(), Name :: name(), ReturnValue :: {ok, Value :: value()} | {error, ErrorId :: atom()}`.
  """.
  -spec value(RegHandle, Name) -> ReturnValue.

  -doc """
  Retrieves a list of all values on the current key. The values have types corresponding to the registry types, see value/2. Calls the Win32 API function EnumRegValuesEx().
  Types: `RegHandle :: reg_handle(), ReturnValue :: {ok, [ValuePair]} | {error, ErrorId :: atom()}, ValuePair :: {Name :: name(), Value :: value()}`.
  """.
  -spec values(RegHandle) -> ReturnValue.
