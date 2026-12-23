/// Returns True if the specified registry key exists.
function RegKeyExists(const RootKey: HKEY; const SubKeyName: String): Boolean;

/// Returns True if the specified registry key and value exist.
function RegValueExists(const RootKey: HKEY; const SubKeyName, ValueName: String): Boolean;

/// Opens the specified registry key and reads the names of its subkeys into the specified string array Names . Returns True if successful, False otherwise.
function RegGetSubkeyNames(const RootKey: HKEY; const SubKeyName: String; var Names: TArrayOfString): Boolean;

/// Opens the specified registry key and reads the names of its values into the specified string array Names . Returns True if successful, False otherwise.
function RegGetValueNames(const RootKey: HKEY; const SubKeyName: String; var Names: TArrayOfString): Boolean;

/// Queries the specified REG_SZ - or REG_EXPAND_SZ -type value, and returns the data in ResultStr . Returns True if successful. When False is returned, ResultStr is unmodified.
function RegQueryStringValue(const RootKey: HKEY; const SubKeyName, ValueName: String; var ResultStr: String): Boolean;

/// Queries the specified REG_MULTI_SZ -type registry value, and returns the data in ResultStr . Returns True if successful. When False is returned, ResultStr is unmodified.
function RegQueryMultiStringValue(const RootKey: HKEY; const SubKeyName, ValueName: String; var ResultStr: String): Boolean;

/// Queries the specified REG_DWORD -type registry value, and returns the data in ResultDWord . Returns True if successful. When False is returned, ResultDWord is unmodified.
function RegQueryDWordValue(const RootKey: HKEY; const SubKeyName, ValueName: String; var ResultDWord: Cardinal): Boolean;

/// Queries the specified registry value, and returns the data in ResultStr . Returns True if successful. When False is returned, ResultStr is unmodified.
function RegQueryBinaryValue(const RootKey: HKEY; const SubKeyName, ValueName: String; var ResultStr: AnsiString): Boolean;

/// Writes the specified REG_SZ -type registry value. Returns True if successful, False otherwise.
function RegWriteStringValue(const RootKey: HKEY; const SubKeyName, ValueName, Data: String): Boolean;

/// Writes the specified REG_EXPAND_SZ -type registry value. Returns True if successful, False otherwise.
function RegWriteExpandStringValue(const RootKey: HKEY; const SubKeyName, ValueName, Data: String): Boolean;

/// Writes the specified REG_MULTI_SZ -type registry value. Returns True if successful, False otherwise.
function RegWriteMultiStringValue(const RootKey: HKEY; const SubKeyName, ValueName, Data: String): Boolean;

/// Writes the specified REG_DWORD -type registry value. Returns True if successful, False otherwise.
function RegWriteDWordValue(const RootKey: HKEY; const SubKeyName, ValueName: String; const Data: Cardinal): Boolean;

/// Writes the specified REG_BINARY -type registry value. Returns True if successful, False otherwise.
function RegWriteBinaryValue(const RootKey: HKEY; const SubKeyName, ValueName: String; const Data: AnsiString): Boolean;

/// Deletes the specified key and all subkeys. Returns True if successful, False otherwise.
function RegDeleteKeyIncludingSubkeys(const RootKey: HKEY; const SubkeyName: String): Boolean;

/// Deletes the specified subkey if it has no subkeys or values. Returns True if successful, False otherwise.
function RegDeleteKeyIfEmpty(const RootKey: HKEY; const SubkeyName: String): Boolean;

/// Deletes the specified value. Returns True if successful, False otherwise.
function RegDeleteValue(const RootKey: HKEY; const SubKeyName, ValueName: String): Boolean;
