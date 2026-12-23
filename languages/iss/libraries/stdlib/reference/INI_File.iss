/// Returns True if the specified INI key exists.
function IniKeyExists(const Section, Key, Filename: String): Boolean;

/// Returns True if the specified INI section is empty.
function IsIniSectionEmpty(const Section, Filename: String): Boolean;

/// Reads a Boolean from an INI file.
function GetIniBool(const Section, Key: String; const Default: Boolean; const Filename: String): Boolean;

/// Reads a LongInt from an INI file. If the LongInt read is not between Min / Max then it returns Default . If Min = Max then Min / Max are ignored.
function GetIniInt(const Section, Key: String; const Default, Min, Max: LongInt; const Filename: String): LongInt;

/// Reads a String from an INI file.
function GetIniString(const Section, Key, Default, Filename: String): String;

/// Writes a Boolean to an INI file.
function SetIniBool(const Section, Key: String; const Value: Boolean; const Filename: String): Boolean;

/// Writes a LongInt to an INI file.
function SetIniInt(const Section, Key: String; const Value: LongInt; const Filename: String): Boolean;

/// Writes a string to an INI file.
function SetIniString(const Section, Key, Value, Filename: String): Boolean;

/// Deletes the specified section from an INI file.
procedure DeleteIniSection(const Section, Filename: String);

/// Deletes the specified key from an INI file.
procedure DeleteIniEntry(const Section, Key, Filename: String);
