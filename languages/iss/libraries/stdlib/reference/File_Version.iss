/// Gets the version numbers of the specified file. Returns True if successful, False otherwise.
function GetVersionNumbers(const Filename: String; var VersionMS, VersionLS: Cardinal): Boolean;

/// Gets the individual version components of the specified file. Returns True if successful, False otherwise.
function GetVersionComponents(const Filename: String; var Major, Minor, Revision, Build: Word): Boolean;

/// Gets the version of the specified file as a string (in 0.0.0.0 format). Returns True if successful, False otherwise.
function GetVersionNumbersString(const Filename: String; var Version: String): Boolean;

/// Gets the packed version of the specified file. Returns True if successful, False otherwise. Always use ComparePackedVersion or SamePackedVersion to compare packed versions.
function GetPackedVersion(const Filename: String; var Version: Int64): Boolean;

/// Packs version numbers into a single value. Always use ComparePackedVersion or SamePackedVersion to compare packed versions.
function PackVersionNumbers(const VersionMS, VersionLS: Cardinal): Int64;

/// Packs individual version components into a single value. Always use ComparePackedVersion or SamePackedVersion to compare packed versions.
function PackVersionComponents(const Major, Minor, Revision, Build: Word): Int64;

/// Compares Version1 to Version2 . The return value is less than 0 if Version1 is less than Version2 , 0 if Version1 equals Version2 , or greater than 0 if Version1 is greater than Version2 .
function ComparePackedVersion(const Version1, Version2: Int64): Integer;

/// Compares the packed versions Version1 and Version2 and returns True if they are equal.
function SamePackedVersion(const Version1, Version2: Int64): Boolean;

/// Unpacks a packed version into version numbers.
procedure UnpackVersionNumbers(const Version: Int64; var VersionMS, VersionLS: Cardinal);

/// Unpacks a packed version into individual version components.
procedure UnpackVersionComponents(const Version: Int64; var Major, Minor, Revision, Build: Word);

/// Returns the specified packed version as a string (in 0.0.0.0 format).
function VersionToStr(const Version: Int64): String;

/// Returns the specified string (in 0.0.0.0 format) as a packed version. Returns True if successful, False otherwise. Partial version numbers (for example, '1.5' ) are allowed. Missing numbers will be appended as zeros. Extra numbers are ignored.
function StrToVersion(const VersionString: String; var Version: Int64): Boolean;
