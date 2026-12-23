uses SysUtils;

/// Add a date and time.
function ComposeDateTime(Date,Time : TDateTime): TDateTime;

/// Converts a TDateTime value to a TimeStamp structure.
function DateTimeToTimeStamp(DateTime: TDateTime): TTimeStamp;

/// Convert a TimeStamp value to a TDateTime value.
function TimeStampToDateTime(const TimeStamp: TTimeStamp): TDateTime;

/// Convert a number of milliseconds to a TDateTime value. MSecsToTimeStamp converts the given number of milliseconds to a TTimeStamp date/time notation.
function MSecsToTimeStamp(MSecs: comp): TTimeStamp;

/// Convert a number of milliseconds to a TDateTime value. MSecsToTimeStamp converts the given number of milliseconds to a TTimeStamp date/time notation.
function MSecsToTimeStamp(MSecs: Int64): TTimeStamp;

/// Converts a timestamp to a number of milliseconds. TimeStampToMSecs converts TimeStamp to the number of milliseconds since 1/1/0001.
function TimeStampToMSecs(const TimeStamp: TTimeStamp): Int64;

/// Try to encode a date, and indicate success.
function TryEncodeDate(Year,Month,Day : Word; Out Date : TDateTime): Boolean;

/// Try to encode a time, and indicate success.
function TryEncodeTime(Hour, Min, Sec, MSec:word; Out Time : TDateTime): boolean;

/// Encode a Year,Month,Day to a TDateTime value. EncodeDate encodes the Year, Month and Day variables to a date in TDateTime format. It does the opposite of the procedure.
function EncodeDate(Year, Month, Day: word): TDateTime;

/// Encode a Hour,Min,Sec,millisec to a TDateTime value. EncodeTime encodes the Hour, Minute, Second, MilliSecond variables to a TDateTime format result. It does the opposite of the procedure.
function EncodeTime(Hour, Minute, Second, MilliSecond:word): TDateTime;

/// Decode a TDateTime to a year,month,day triplet.
procedure DecodeDate(Date: TDateTime; out Year, Month, Day: word);

/// Decode a date with additional date of the week.
function DecodeDateFully(const DateTime: TDateTime; out Year, Month, Day, DOW: Word): Boolean;

/// Decode a TDateTime to a hour,minute,second,millisec quartet.
procedure DecodeTime(Time: TDateTime; out Hour, Minute, Second, MilliSecond: word);

/// Converts a TDateTime value to a systemtime structure.
procedure DateTimeToSystemTime(DateTime: TDateTime; out SystemTime: TSystemTime);

/// Convert a system time to a TDateTime value.
function SystemTimeToDateTime(const SystemTime: TSystemTime): TDateTime;

/// Returns the day of the week.
function DayOfWeek(DateTime: TDateTime): integer;

/// Return the current date.
function Date(): TDateTime;

/// Returns the current time.
function Time(): TDateTime;

/// Returns the current date and time.
function Now(): TDateTime;

/// Increases the month in a TDateTime value with a given amount.
function IncMonth(const DateTime: TDateTime; NumberOfMonths: integer = 1 ): TDateTime;

/// Increase a date with a certain amount of months. IncAMonth increases the date as specified by Year, Month, Day with NumberOfMonths. It takes care of the number of days in a month when calculating the result.
procedure IncAMonth(var Year, Month, Day: Word; NumberOfMonths: Integer = 1);

/// Determine whether a year is a leap year.
function IsLeapYear(Year: Word): boolean;

/// Converts a TDateTime value to a date string with a predefined format. DateToStr converts Date to a string representation. It uses ShortDateFormat as it's formatting string. It is hence completely equivalent to a FormatDateTime('ddddd', Date).
function DateToStr(Date: TDateTime): string;

/// Converts a TDateTime value to a date string with a predefined format. DateToStr converts Date to a string representation. It uses ShortDateFormat as it's formatting string. It is hence completely equivalent to a FormatDateTime('ddddd', Date).
function DateToStr(Date: TDateTime; const FormatSettings: TFormatSettings): string;

/// Convert a TDateTime time to a string using a predefined format. TimeToStr converts the time in Time to a string. It uses the LongTimeFormat variable to see what formatting needs to be applied. It is therefore entirely equivalent to a FormatDateTime('tt',Time) call.
function TimeToStr(Time: TDateTime): string;

/// Convert a TDateTime time to a string using a predefined format. TimeToStr converts the time in Time to a string. It uses the LongTimeFormat variable to see what formatting needs to be applied. It is therefore entirely equivalent to a FormatDateTime('tt',Time) call.
function TimeToStr(Time: TDateTime; const FormatSettings: TFormatSettings): string;

/// Converts a TDateTime value to a string using a predefined format. DateTimeToStr returns a string representation of DateTime using the formatting specified in ShortDateFormat and LongTimeFormat. It corresponds to a call to FormatDateTime('c',DateTime) (see ).
function DateTimeToStr(DateTime: TDateTime; ForceTimeIfZero : Boolean = False): string;

/// Converts a TDateTime value to a string using a predefined format. DateTimeToStr returns a string representation of DateTime using the formatting specified in ShortDateFormat and LongTimeFormat. It corresponds to a call to FormatDateTime('c',DateTime) (see ).
function DateTimeToStr(DateTime: TDateTime; const FormatSettings: TFormatSettings; ForceTimeIfZero : Boolean = False): string;

/// Convert a date string to a TDateTime value.
function StrToDate(const S: PChar; Len : integer; const useformat : string; separator : Char = #0): TDateTime;

/// Convert a date string to a TDateTime value.
function StrToDate(const S: string; FormatSettings: TFormatSettings): TDateTime;

/// Convert a date string to a TDateTime value.
function StrToDate(const S: ShortString; const useformat : string; separator : Char = #0): TDateTime;

/// Convert a date string to a TDateTime value.
function StrToDate(const S: String; const useformat : string; separator : Char = #0): TDateTime;

/// Convert a date string to a TDateTime value.
function StrToDate(const S: ShortString; separator : Char): TDateTime;

/// Convert a date string to a TDateTime value.
function StrToDate(const S: ShortString): TDateTime;

/// Convert a date string to a TDateTime value.
function StrToDate(const S: String; separator : Char): TDateTime;

/// Convert a date string to a TDateTime value.
function StrToDate(const S: String): TDateTime;

/// Convert a null-terminated string to an ansistring. Converts a null terminated string in Str to an Ansitring, and returns this string. This string is NOT truncated at 255 characters as is the system unit's version.
function StrPas(Src : PChar; len: integer = 0): String;

/// Convert a time string to a TDateTime value.
function StrToTime(const S: PChar; Len : integer; separator : Char = #0): TDateTime;

/// Convert a time string to a TDateTime value.
function StrToTime(const S: string; FormatSettings : TFormatSettings): TDateTime;

/// Convert a time string to a TDateTime value.
function StrToTime(const s: ShortString; separator : Char): TDateTime;

/// Convert a time string to a TDateTime value.
function StrToTime(const s: String; separator : Char): TDateTime;

/// Convert a time string to a TDateTime value.
function StrToTime(const s: ShortString): TDateTime;

/// Convert a time string to a TDateTime value.
function StrToTime(const s: String): TDateTime;

/// Convert a date/time string to a TDateTime value. StrToDateTime converts the string S to a TDateTime date and time value. The date and time parts must be separated by a space.
function StrToDateTime(const s: String; const FormatSettings : TFormatSettings): TDateTime;

/// Convert a date/time string to a TDateTime value. StrToDateTime converts the string S to a TDateTime date and time value. The date and time parts must be separated by a space.
function StrToDateTime(const s: String): TDateTime;

/// Convert a date/time string to a TDateTime value. StrToDateTime converts the string S to a TDateTime date and time value. The date and time parts must be separated by a space.
function StrToDateTime(const s: ShortString; const FormatSettings : TFormatSettings): TDateTime;

/// Return a string representation of a TDateTime value with a given format. FormatDateTime formats the date and time encoded in DateTime according to the formatting given in FormatStr. The complete list of formatting characters can be found in .
function FormatDateTime(const FormatStr: string; DateTime: TDateTime; Options : TFormatDateTimeOptions = []): string;

/// Return a string representation of a TDateTime value with a given format. FormatDateTime formats the date and time encoded in DateTime according to the formatting given in FormatStr. The complete list of formatting characters can be found in .
function FormatDateTime(const FormatStr: string; DateTime: TDateTime; const FormatSettings: TFormatSettings; Options : TFormatDateTimeOptions = []): string;

/// Converts a TDateTime value to a string with a given format. DateTimeToString returns in Result a string representation of DateTime using the formatting specified in FormatStr.
procedure DateTimeToString(out Result: string; const FormatStr: string; const DateTime: TDateTime; Options : TFormatDateTimeOptions = []);

/// Converts a TDateTime value to a string with a given format. DateTimeToString returns in Result a string representation of DateTime using the formatting specified in FormatStr.
procedure DateTimeToString(out Result: string; const FormatStr: string; const DateTime: TDateTime; const FormatSettings: TFormatSettings; Options : TFormatDateTimeOptions = []);

/// Convert a TDateTime value to a file age (integer).
function DateTimeToFileDate(DateTime : TDateTime): Int64;

/// Return the current year.
function CurrentYear(): Word;

/// Convert a FileDate value to a TDateTime value.
function FileDateToDateTime(Filedate : Int64): TDateTime;

/// Try to convert a string with a date indication to a TDateTime value.
function TryStrToDate(const S: ShortString; out Value: TDateTime): Boolean;

/// Try to convert a string with a date indication to a TDateTime value.
function TryStrToDate(const S: ShortString; out Value: TDateTime; const useformat : string; separator : Char = #0): Boolean;

/// Try to convert a string with a date indication to a TDateTime value.
function TryStrToDate(const S: String; out Value: TDateTime; const useformat : string; separator : Char = #0): Boolean;

/// Try to convert a string with a date indication to a TDateTime value.
function TryStrToDate(const S: ShortString; out Value: TDateTime; separator : Char): Boolean;

/// Try to convert a string with a date indication to a TDateTime value.
function TryStrToDate(const S: String; out Value: TDateTime): Boolean;

/// Try to convert a string with a date indication to a TDateTime value.
function TryStrToDate(const S: String; out Value: TDateTime; separator : Char): Boolean;

/// Try to convert a string with a date indication to a TDateTime value.
function TryStrToDate(const S: string; out Value: TDateTime; const FormatSettings: TFormatSettings): Boolean;

/// Try to convert a string with a time indication to a TDateTime value. TryStrToTime tries to convert the string S to a TDateTime time value, and stores the result in Value. The time must consist of 1 to 4 digits, separated by the TimeSeparator character. If two numbers are given, they are supposed to form the hour and minutes.
function TryStrToTime(const S: ShortString; out Value: TDateTime; separator : Char): Boolean;

/// Try to convert a string with a time indication to a TDateTime value. TryStrToTime tries to convert the string S to a TDateTime time value, and stores the result in Value. The time must consist of 1 to 4 digits, separated by the TimeSeparator character. If two numbers are given, they are supposed to form the hour and minutes.
function TryStrToTime(const S: ShortString; out Value: TDateTime): Boolean;

/// Try to convert a string with a time indication to a TDateTime value. TryStrToTime tries to convert the string S to a TDateTime time value, and stores the result in Value. The time must consist of 1 to 4 digits, separated by the TimeSeparator character. If two numbers are given, they are supposed to form the hour and minutes.
function TryStrToTime(const S: String; out Value: TDateTime; separator : Char): Boolean;

/// Try to convert a string with a time indication to a TDateTime value. TryStrToTime tries to convert the string S to a TDateTime time value, and stores the result in Value. The time must consist of 1 to 4 digits, separated by the TimeSeparator character. If two numbers are given, they are supposed to form the hour and minutes.
function TryStrToTime(const S: String; out Value: TDateTime): Boolean;

/// Try to convert a string with a time indication to a TDateTime value. TryStrToTime tries to convert the string S to a TDateTime time value, and stores the result in Value. The time must consist of 1 to 4 digits, separated by the TimeSeparator character. If two numbers are given, they are supposed to form the hour and minutes.
function TryStrToTime(const S: string; out Value: TDateTime; const FormatSettings: TFormatSettings): Boolean;

/// Try to convert a string with date/time indication to a TDateTime value.
function TryStrToDateTime(const S: ShortString; out Value: TDateTime): Boolean;

/// Try to convert a string with date/time indication to a TDateTime value.
function TryStrToDateTime(const S: String; out Value: TDateTime): Boolean;

/// Try to convert a string with date/time indication to a TDateTime value.
function TryStrToDateTime(const S: string; out Value: TDateTime; const FormatSettings: TFormatSettings): Boolean;

/// Convert string to date, returning a default value.
function StrToDateDef(const S: ShortString; const Defvalue : TDateTime): TDateTime;

/// Convert string to time, returning a default value.
function StrToTimeDef(const S: ShortString; const Defvalue : TDateTime): TDateTime;

/// Convert string to date/time, returning a default value.
function StrToDateTimeDef(const S: ShortString; const Defvalue : TDateTime): TDateTime;

/// Convert string to date/time, returning a default value.
function StrToDateTimeDef(const S: String; const Defvalue : TDateTime; const FormatSettings: TFormatSettings): TDateTime;

/// Convert string to date, returning a default value.
function StrToDateDef(const S: ShortString; const Defvalue : TDateTime; separator : AnsiChar): TDateTime;

/// Convert string to time, returning a default value.
function StrToTimeDef(const S: ShortString; const Defvalue : TDateTime; separator : AnsiChar): TDateTime;

/// Convert string to date, returning a default value.
function StrToDateDef(const S: String; const Defvalue : TDateTime): TDateTime;

/// Convert string to time, returning a default value.
function StrToTimeDef(const S: String; const Defvalue : TDateTime): TDateTime;

/// Convert string to date/time, returning a default value.
function StrToDateTimeDef(const S: String; const Defvalue : TDateTime): TDateTime;

/// Convert string to date, returning a default value.
function StrToDateDef(const S: String; const Defvalue : TDateTime; separator : Char): TDateTime;

/// Convert string to time, returning a default value.
function StrToTimeDef(const S: String; const Defvalue : TDateTime; separator : Char): TDateTime;

/// Replace the time part.
procedure ReplaceTime(var dati:TDateTime; NewTime : TDateTime);

/// Replace the date part of a date/time stamp.
procedure ReplaceDate(var DateTime: TDateTime; const NewDate: TDateTime);

/// Return local timezone offset. GetLocalTimeOffset returns the local timezone offset in minutes. This is the difference between UTC time and local time:
function GetLocalTimeOffset(): Integer;

/// Return local timezone offset. GetLocalTimeOffset returns the local timezone offset in minutes. This is the difference between UTC time and local time:
function GetLocalTimeOffset(const DateTime: TDateTime; const InputIsUTC: Boolean; out Offset: Integer; out isDST : Boolean): Boolean;

/// Return local timezone offset. GetLocalTimeOffset returns the local timezone offset in minutes. This is the difference between UTC time and local time:
function GetLocalTimeOffset(const DateTime: TDateTime; const InputIsUTC: Boolean; out Offset: Integer): Boolean;

/// Return local timezone offset. GetLocalTimeOffset returns the local timezone offset in minutes. This is the difference between UTC time and local time:
function GetLocalTimeOffset(const DateTime: TDateTime; const InputIsUTC: Boolean): Integer;

/// Try to encode a date, and indicate success.
function TryEncodeDate(Year, Month, Day: Word; out Date: TDateTime): Boolean;

/// Try to encode a time, and indicate success.
function TryEncodeTime(Hour, Min, Sec, MSec: Word; out Time: TDateTime): Boolean;

/// Encode a Year,Month,Day to a TDateTime value. EncodeDate encodes the Year, Month and Day variables to a date in TDateTime format. It does the opposite of the procedure.
function EncodeDate(Year, Month, Day :word): TDateTime;

/// Convert a date string to a TDateTime value.
function StrToDate(const S: String; FormatSettings : TFormatSettings): TDateTime;

/// Try to convert a string with date/time indication to a TDateTime value.
function TryStrToDateTime(const S : String; out Value: TDateTime): Boolean;

/// Get the local time.
procedure GetLocalTime(var SystemTime: TSystemTime);

/// Return local timezone offset. GetLocalTimeOffset returns the local timezone offset in minutes. This is the difference between UTC time and local time:
function GetLocalTimeOffset(const DateTime: TDateTime; const InputIsUTC: Boolean = False): Integer;

/// Return the drive ID based on a drive letter.
function GetDriveIDFromLetter(Const ADrive : PathStr): Byte;

/// Set the current directory of the application.
function SetCurrentDir(Const NewDir: PathStr): Boolean;

/// Create a new directory. CreateDir creates a new directory with name NewDir. If the directory doesn't contain an absolute path, then the directory is created below the current working directory.
function CreateDir(Const NewDir: PathStr): Boolean;

/// Remove a directory from the file system. RemoveDir removes directory Dir from the disk. If the directory is not absolute, it is appended to the current working directory.
function RemoveDir(Const Dir: PathStr): Boolean;

/// Create a chain of directories.
function ForceDirectories(Const Dir: PathStr): Boolean;

/// Return the amount of free diskspace. DiskFree returns the free space (in bytes) on disk Drive. Drive is the number of the disk drive:
function DiskFree(drive: byte): int64;

/// Return the total amount of diskspace. DiskSize returns the size (in bytes) of disk Drive. Drive is the number of the disk drive:
function DiskSize(drive: byte): int64;

/// Set the current directory of the application.
function SetCurrentDir(Const NewDir : RawByteString): Boolean;

/// Create a new directory. CreateDir creates a new directory with name NewDir. If the directory doesn't contain an absolute path, then the directory is created below the current working directory.
function CreateDir(Const NewDir : RawByteString): Boolean;

/// Remove a directory from the file system. RemoveDir removes directory Dir from the disk. If the directory is not absolute, it is appended to the current working directory.
function RemoveDir(Const Dir : RawByteString): Boolean;

/// Create a chain of directories.
function ForceDirectories(Const Dir: RawByteString): Boolean;

/// Return the drive ID based on a drive letter.
function GetDriveIDFromLetter(Const ADrive : RawByteString): Byte;

/// Set the current directory of the application.
function SetCurrentDir(Const NewDir : UnicodeString): Boolean;

/// Create a new directory. CreateDir creates a new directory with name NewDir. If the directory doesn't contain an absolute path, then the directory is created below the current working directory.
function CreateDir(Const NewDir : UnicodeString): Boolean;

/// Remove a directory from the file system. RemoveDir removes directory Dir from the disk. If the directory is not absolute, it is appended to the current working directory.
function RemoveDir(Const Dir : UnicodeString): Boolean;

/// Create a chain of directories.
function ForceDirectories(Const Dir: UnicodeString): Boolean;

/// Return the drive ID based on a drive letter.
function GetDriveIDFromLetter(Const ADrive : UnicodeString): Byte;

/// Open an existing file and return a file handle. FileOpen opens a file with name FileName with mode Mode. Mode can be one of the following constants:
function FileOpen(Const FileName : unicodestring; Mode : Integer): THandle;

/// Create a new file and return a handle to it. FileCreate creates a new file with name FileName on the disk and returns a file handle which can be used to read or write from the file with the and functions.
function FileCreate(Const FileName : UnicodeString): THandle;

/// Create a new file and return a handle to it. FileCreate creates a new file with name FileName on the disk and returns a file handle which can be used to read or write from the file with the and functions.
function FileCreate(Const FileName : UnicodeString; Rights : Integer): THandle;

/// Create a new file and return a handle to it. FileCreate creates a new file with name FileName on the disk and returns a file handle which can be used to read or write from the file with the and functions.
function FileCreate(Const FileName : UnicodeString; ShareMode : Integer; Rights : Integer): THandle;

/// Return the timestamp of a file. FileAge in it's simplest form returns the last modification time of file FileName as an opaque os-dependent file timestamp. In this case, the return value can be transformed to a TDateTime value with the function.
function FileAge(Const FileName : UnicodeString): Int64;

/// Check whether a particular file exists in the file system. FileExists returns True if a file with name FileName exists on the disk, False otherwise. On windows, this function will return False if a directory is passed as FileName.
function FileExists(Const FileName : UnicodeString; FollowLink : Boolean): Boolean;

/// Check whether a directory exists in the file system.
function DirectoryExists(Const Directory : UnicodeString; FollowLink : Boolean): Boolean;

/// Return attributes of a file. FileGetAttr returns the attribute settings of file FileName. The attribute is a OR-ed combination of the following constants:
function FileGetAttr(Const FileName : UnicodeString): Longint;

/// Set the attributes of a file. FileSetAttr sets the attributes of FileName to Attr. If the function was successful, 0 is returned, -1 otherwise. Attr can be set to an OR-ed combination of the predefined faXXX constants.
function FileSetAttr(Const Filename : UnicodeString; Attr: longint): Longint;

/// Delete a file from the file system.
function DeleteFile(Const FileName : UnicodeString): Boolean;

/// Rename a file.
function RenameFile(Const OldName, NewName : UnicodeString): Boolean;

/// Check whether a file is read-only.
function FileIsReadOnly(const FileName: UnicodeString): Boolean;

/// Set the date of a file. FileSetDate sets the file date of the open file with handle Handle or to Age, where Age is a DOS date-and-time stamp value.
function FileSetDate(Const FileName : UnicodeString;Age : Int64): Longint;

/// Return the timestamp of a file. FileAge in it's simplest form returns the last modification time of file FileName as an opaque os-dependent file timestamp. In this case, the return value can be transformed to a TDateTime value with the function.
function FileAge(const FileName: RawByteString; out FileDateTime: TDateTime; FollowLink: Boolean = True): Boolean;

/// Return the timestamp of a file. FileAge in it's simplest form returns the last modification time of file FileName as an opaque os-dependent file timestamp. In this case, the return value can be transformed to a TDateTime value with the function.
function FileAge(const FileName: UnicodeString; out FileDateTime: TDateTime; FollowLink: Boolean = True): Boolean;

/// Get the target filename and size of a symlink.
function FileGetSymLinkTarget(const FileName: UnicodeString; out SymLinkRec: TUnicodeSymLinkRec): Boolean;

/// Search for a file in a path.
function FileSearch(Const Name, DirList : UnicodeString; Options : TFileSearchoptions = [sfoImplicitCurrentDir]): UnicodeString;

/// Search for a file in a path.
function FileSearch(Const Name, DirList : UnicodeString; ImplicitCurrentDir : Boolean): UnicodeString;

/// Search for an executable. ExeSearch searches for an executable Name in the list of directories DirList (a list of directories, separator by PathSeparator. If the current OS also searches implicitly in the current working directory, the current directory is searched in the first place.
function ExeSearch(Const Name : UnicodeString; Const DirList : UnicodeString ='' ): UnicodeString;

/// Search for a file in a path.
function FileSearch(Const Name, DirList : RawByteString; Options : TFileSearchoptions = [sfoImplicitCurrentDir]): RawByteString;

/// Search for a file in a path.
function FileSearch(Const Name, DirList : RawByteString; ImplicitCurrentDir : Boolean): RawByteString;

/// Search for an executable. ExeSearch searches for an executable Name in the list of directories DirList (a list of directories, separator by PathSeparator. If the current OS also searches implicitly in the current working directory, the current directory is searched in the first place.
function ExeSearch(Const Name : RawByteString; Const DirList : RawByteString ='' ): RawByteString;

/// Open an existing file and return a file handle. FileOpen opens a file with name FileName with mode Mode. Mode can be one of the following constants:
function FileOpen(Const FileName : rawbytestring; Mode : Integer): THandle;

/// Create a new file and return a handle to it. FileCreate creates a new file with name FileName on the disk and returns a file handle which can be used to read or write from the file with the and functions.
function FileCreate(Const FileName : RawByteString): THandle;

/// Create a new file and return a handle to it. FileCreate creates a new file with name FileName on the disk and returns a file handle which can be used to read or write from the file with the and functions.
function FileCreate(Const FileName : RawByteString; Rights : Integer): THandle;

/// Create a new file and return a handle to it. FileCreate creates a new file with name FileName on the disk and returns a file handle which can be used to read or write from the file with the and functions.
function FileCreate(Const FileName : RawByteString; ShareMode : Integer; Rights : Integer): THandle;

/// Return the timestamp of a file. FileAge in it's simplest form returns the last modification time of file FileName as an opaque os-dependent file timestamp. In this case, the return value can be transformed to a TDateTime value with the function.
function FileAge(Const FileName : RawByteString): Int64;

/// Check whether a particular file exists in the file system. FileExists returns True if a file with name FileName exists on the disk, False otherwise. On windows, this function will return False if a directory is passed as FileName.
function FileExists(Const FileName : RawByteString; FollowLink : Boolean): Boolean;

/// Check whether a directory exists in the file system.
function DirectoryExists(Const Directory : RawByteString; FollowLink : Boolean): Boolean;

/// Return attributes of a file. FileGetAttr returns the attribute settings of file FileName. The attribute is a OR-ed combination of the following constants:
function FileGetAttr(Const FileName : RawByteString): Longint;

/// Set the attributes of a file. FileSetAttr sets the attributes of FileName to Attr. If the function was successful, 0 is returned, -1 otherwise. Attr can be set to an OR-ed combination of the predefined faXXX constants.
function FileSetAttr(Const Filename : RawByteString; Attr: longint): Longint;

/// Delete a file from the file system.
function DeleteFile(Const FileName : RawByteString): Boolean;

/// Rename a file.
function RenameFile(Const OldName, NewName : RawByteString): Boolean;

/// Check whether a file is read-only.
function FileIsReadOnly(const FileName: RawByteString): Boolean;

/// Set the date of a file. FileSetDate sets the file date of the open file with handle Handle or to Age, where Age is a DOS date-and-time stamp value.
function FileSetDate(Const FileName : RawByteString;Age : Int64): Longint;

/// Get the target filename and size of a symlink.
function FileGetSymLinkTarget(const FileName: RawByteString; out SymLinkRec: TRawbyteSymLinkRec): Boolean;

/// Get the target filename and size of a symlink.
function FileGetSymLinkTarget(const FileName: UnicodeString; out TargetName: UnicodeString): Boolean;

/// Get the target filename and size of a symlink.
function FileGetSymLinkTarget(const FileName: RawByteString; out TargetName: RawByteString): Boolean;

/// Extract OS handle from an untyped file or text file.
function GetFileHandle(var f : File): THandle;

/// Extract OS handle from an untyped file or text file.
function GetFileHandle(var f : Text): THandle;

/// Start a file search and return a findhandle.
function FindFirst(Const Path : RawByteString; Attr : Longint; out Rslt : TRawByteSearchRec): Longint;

/// Find the next entry in a findhandle. FindNext finds a next occurrence of a search sequence initiated by FindFirst. If another record matching the criteria in Rslt is found, 0 is returned, a nonzero constant is returned otherwise.
function FindNext(Var Rslt : TRawByteSearchRec): Longint;

/// Start a file search and return a findhandle.
function FindFirst(Const Path : UnicodeString; Attr : Longint; out Rslt : TUnicodeSearchRec): Longint;

/// Find the next entry in a findhandle. FindNext finds a next occurrence of a search sequence initiated by FindFirst. If another record matching the criteria in Rslt is found, 0 is returned, a nonzero constant is returned otherwise.
function FindNext(Var Rslt : TUnicodeSearchRec): Longint;

/// Close a find handle. FindClose ends a series of / calls, and frees any memory used by these calls. It is absolutely necessary to do this call, or huge memory losses may occur.
procedure FindClose(Var f: TRawByteSearchRec);

/// Close a find handle. FindClose ends a series of / calls, and frees any memory used by these calls. It is absolutely necessary to do this call, or huge memory losses may occur.
procedure FindClose(Var f: TUnicodeSearchRec);

/// Synchronize file contents to disk.
function FileFlush(Handle: THandle): Boolean;

/// Return the contents of a file as an array of bytes.
function GetFileContents(Const aFileName : RawByteString): TBytes;

/// Return the contents of a file as an array of bytes.
function GetFileContents(Const aFileName : UnicodeString): TBytes;

/// Return the contents of a file as an array of bytes.
function GetFileContents(Const aHandle : THandle): TBytes;

/// Return the contents of a file as a string.
function GetFileAsString(Const aFileName : RawByteString; aEncoding : TEncoding): RawByteString;

/// Return the contents of a file as a string.
function GetFileAsString(Const aFileName : RawByteString): RawByteString;

/// Return the contents of a file as a string.
function GetFileAsString(Const aFileName : UnicodeString): UnicodeString;

/// Return the contents of a file as a string.
function GetFileAsString(Const aFileName : UnicodeString; aEncoding : TEncoding): UnicodeString;

/// Return the file time of an opened file.
function FileGetDate(Handle : THandle; out FileDateTime: TDateTime): Boolean;

/// Set the date of a file. FileSetDate sets the file date of the open file with handle Handle or to Age, where Age is a DOS date-and-time stamp value.
function FileSetDate(Handle : THandle; const FileDateTime: TDateTime): Longint;

/// Set the date of a file. FileSetDate sets the file date of the open file with handle Handle or to Age, where Age is a DOS date-and-time stamp value.
function FileSetDate(Const FileName : UnicodeString;const FileDateTime : TDateTime): Longint;

/// Set the date of a file. FileSetDate sets the file date of the open file with handle Handle or to Age, where Age is a DOS date-and-time stamp value.
function FileSetDate(Const FileName : RawByteString;const FileDateTime : TDateTime): Longint;

/// Check whether a particular file exists in the file system. FileExists returns True if a file with name FileName exists on the disk, False otherwise. On windows, this function will return False if a directory is passed as FileName.
function FileExists(Const FileName : UnicodeString; FollowLink : Boolean = True): Boolean;

/// Check whether a directory exists in the file system.
function DirectoryExists(Const Directory : UnicodeString; FollowLink : Boolean = True): Boolean;

/// Close a find handle. FindClose ends a series of / calls, and frees any memory used by these calls. It is absolutely necessary to do this call, or huge memory losses may occur.
procedure FindClose(Var F : TUnicodeSearchrec);

/// Search for an executable. ExeSearch searches for an executable Name in the list of directories DirList (a list of directories, separator by PathSeparator. If the current OS also searches implicitly in the current working directory, the current directory is searched in the first place.
function ExeSearch(Const Name : UnicodeString; Const DirList : UnicodeString = ''): UnicodeString;

/// Check whether a file is read-only.
function FileIsReadOnly(const FileName : UnicodeString): Boolean;

/// Check whether a particular file exists in the file system. FileExists returns True if a file with name FileName exists on the disk, False otherwise. On windows, this function will return False if a directory is passed as FileName.
function FileExists(Const FileName : RawByteString; FollowLink : Boolean = True): Boolean;

/// Check whether a directory exists in the file system.
function DirectoryExists(Const Directory : RawByteString; FollowLink: Boolean = True): Boolean;

/// Search for an executable. ExeSearch searches for an executable Name in the list of directories DirList (a list of directories, separator by PathSeparator. If the current OS also searches implicitly in the current working directory, the current directory is searched in the first place.
function ExeSearch(Const Name : RawByteString; Const DirList : RawByteString = ''): RawByteString;

/// Read data from a file handle in a buffer. FileRead reads Count bytes from file-handle Handle and stores them into Buffer. Buffer must be at least Count bytes long. No checking on this is performed, so be careful not to overwrite any memory. Handle must be the result of a call.
function FileRead(Handle : THandle; out Buffer; Count : longint): Longint;

/// Write data from a buffer to a given file handle. FileWrite writes Count bytes from Buffer to the file with handle Handle. Prior to this call, the file must have been opened for writing. Buffer must be at least Count bytes large, or a memory access error may occur.
function FileWrite(Handle : THandle; const Buffer; Count : Longint): Longint;

/// Set the current file position on a file handle. FileSeek sets the file pointer on position Offset, starting from Origin. Origin can be one of the following values:
function FileSeek(Handle : THandle; FOffset, Origin: Longint): Longint;

/// Set the current file position on a file handle. FileSeek sets the file pointer on position Offset, starting from Origin. Origin can be one of the following values:
function FileSeek(Handle : THandle; FOffset: Int64; Origin: Longint): Int64;

/// Close a file handle. FileClose closes the file handle Handle. After this call, attempting to read or write from the handle will result in an error.
procedure FileClose(Handle : THandle);

/// Truncate an open file to a given size. FileTruncate truncates the file with handle Handle to Size bytes. The file must have been opened for writing prior to this call. The function returns True is successful, False otherwise.
function FileTruncate(Handle : THandle;Size: Int64): boolean;

/// Close a find handle. FindClose ends a series of / calls, and frees any memory used by these calls. It is absolutely necessary to do this call, or huge memory losses may occur.
procedure FindClose(Var F : TRawByteSearchrec);

/// Return the file time of an opened file.
function FileGetDate(Handle : THandle): Int64;

/// Set the date of a file. FileSetDate sets the file date of the open file with handle Handle or to Age, where Age is a DOS date-and-time stamp value.
function FileSetDate(Handle : THandle;Age : Int64): Longint;

/// Change the extension of a filename. ChangeFileExt changes the file extension in FileName to Extension. The extension Extension includes the starting . (dot). The previous extension of FileName are all characters after the last ., the . character included.
function ChangeFileExt(const FileName, Extension: PathStr): PathStr;

/// Extract the path from a filename. ExtractFilePath returns the path part (including drive letter) from FileName. The path consists of all characters before the last directory separator character ('/' or '\'), including the directory separator itself. In case there is only a drive letter, that will be returned.
function ExtractFilePath(const FileName: PathStr): PathStr;

/// Extract the drive and directory part of a filename.
function ExtractFileDir(const FileName: PathStr): PathStr;

/// Extract the drive part from a filename. Extracts the drive letter from a filename. Note that some operating systems do not support drive letters.
function ExtractFileDrive(const FileName: PathStr): PathStr;

/// Extract the filename part from a full path filename. ExtractFileName returns the filename part from FileName. The filename consists of all characters after the last directory separator character ('/' or '\') or drive letter.
function ExtractFileName(const FileName: PathStr): PathStr;

/// Return the extension from a filename. ExtractFileExt returns the extension (including the .(dot) character) of FileName.
function ExtractFileExt(const FileName: PathStr): PathStr;

/// Returns a 8.3 path name.
function ExtractShortPathName(Const FileName : PathStr): PathStr;

/// Expand a relative filename to an absolute filename. ExpandFileName expands the filename to an absolute filename. It changes all directory separator characters to the one appropriate for the system first.
function ExpandFileName(Const FileName : PathStr): PathStr;

/// Expand a relative filename to an absolute filename. ExpandFileName expands the filename to an absolute filename. It changes all directory separator characters to the one appropriate for the system first.
function ExpandFileName(Const FileName, BasePath : PathStr): PathStr;

/// Expand a relative filename to an absolute UNC filename. ExpandUNCFileName runs on FileName and then attempts to replace the drive letter by the name of a shared disk.
function ExpandUNCFileName(Const FileName : PathStr): PathStr;

/// Expand a filename entered as case insensitive to the full path as stored on the disk.
function ExpandFileNameCase(const FileName: PathStr; out MatchFound: TFilenameCaseMatch): PathStr;

/// Extract a relative path from a filename, given a base directory. ExtractRelativePath constructs a relative path to go from BaseName to DestName. If DestName is on another drive (Not on Unix-like platforms) then the whole Destname is returned.
function ExtractRelativepath(Const BaseName,DestName : PathStr): PathStr;

/// Convert known directory separators to the current directory separator.
procedure DoDirSeparators(Var FileName : PathStr);

/// Set the directory separators to the known directory separators.
function SetDirSeparators(Const FileName : PathStr): PathStr;

/// Return a list of directory names from a path.
function GetDirs(Var DirName : PathStr; Var Dirs : Array of PathPChar): Longint;

/// Add trailing directory separator to a pathname, if needed. IncludeTrailingPathDelimiter adds a trailing path delimiter character () to Path if none is present yet, and returns the result.
function IncludeTrailingPathDelimiter(Const Path : PathStr): PathStr;

/// Add trailing directory separator to a pathname, if needed.
function IncludeTrailingBackslash(Const Path : PathStr): PathStr;

/// Strip trailing directory separator from a pathname, if needed.
function ExcludeTrailingBackslash(Const Path: PathStr): PathStr;

/// Strip trailing directory separator from a pathname, if needed.
function ExcludeTrailingPathDelimiter(Const Path: PathStr): PathStr;

/// Prepend a path delimiter if there is not already one.
function IncludeLeadingPathDelimiter(Const Path : PathStr): PathStr;

/// Strip the leading path delimiter of a path.
function ExcludeLeadingPathDelimiter(Const Path: PathStr): PathStr;

/// Is the character at the given position a pathdelimiter ?
function IsPathDelimiter(Const Path: PathStr; Index: Integer): Boolean;

/// Concatenate an array of paths to form a single path.
function ConcatPaths(const Paths: array of PathStr): PathStr;

/// Extract the drive and directory part of a filename.
function ExtractFileDir(Const FileName : PathStr): PathStr;

/// Check whether a class or given interface supports an interface.
function Supports(const Instance: IInterface; const AClass: TClass; out Obj): Boolean;

/// Check whether a class or given interface supports an interface.
function Supports(const Instance: IInterface; const IID: TGUID; out Intf): Boolean;

/// Check whether a class or given interface supports an interface.
function Supports(const Instance: TObject; const IID: TGUID; out Intf): Boolean;

/// Check whether a class or given interface supports an interface.
function Supports(const Instance: TObject; const IID: Shortstring; out Intf): Boolean;

/// Check whether a class or given interface supports an interface.
function Supports(const Instance: IInterface; const AClass: TClass): Boolean;

/// Check whether a class or given interface supports an interface.
function Supports(const Instance: IInterface; const IID: TGUID): Boolean;

/// Check whether a class or given interface supports an interface.
function Supports(const Instance: TObject; const IID: TGUID): Boolean;

/// Check whether a class or given interface supports an interface.
function Supports(const Instance: TObject; const IID: Shortstring): Boolean;

/// Check whether a class or given interface supports an interface.
function Supports(const AClass: TClass; const IID: TGUID): Boolean;

/// Check whether a class or given interface supports an interface.
function Supports(const AClass: TClass; const IID: Shortstring): Boolean;

/// Try to transform a string to a GUID.
function TryStringToGUID(const S: string; out Guid: TGUID): Boolean;

/// Convert a string to a native TGUID type. StringToGUID converts the string S to a valid GUID. The string S should be of the form
function StringToGUID(const S: string): TGUID;

/// Convert a TGUID to a string representation. GUIDToString converts the GUID identifier in GUID to a string representation in the form
function GUIDToString(const GUID: TGUID): string;

/// Check whether two TGUID variables are equal.
function IsEqualGUID(const guid1, guid2: TGUID): Boolean;

/// Return the index of a GUID in an array of GUID values.
function GuidCase(const GUID: TGUID; const List: array of TGuid): Integer;

/// Return the value of an environment variable. GetEnvironmentVariable returns the value of the EnvVar environment variable. If the specified variable does not exist or EnvVar is empty, an empty string is returned.
function GetEnvironmentVariable(Const EnvVar : AnsiString): AnsiString;

/// Return the value of an environment variable. GetEnvironmentVariable returns the value of the EnvVar environment variable. If the specified variable does not exist or EnvVar is empty, an empty string is returned.
function GetEnvironmentVariable(Const EnvVar : UnicodeString): UnicodeString;

/// Return Application vendor Name.
function VendorName(): String;

/// Return a default application name. ApplicationName returns the name of the current application. Standard this is equal to the filename part minus extension of ParamStr(0), but it can be customized by setting the callback.
function ApplicationName(): String;

/// Return an appropriate name for an application configuration file. GetAppConfigFile returns the name of a file in which the application can store its configuration parameters. The exact name and location of the file depends on the customs of the operating system.
function GetAppConfigFile(Global : Boolean): String;

/// Return the appropriate directory for the application's configuration files.
function GetAppConfigDir(Global : Boolean): String;

/// Return an appropriate name for an application configuration file. GetAppConfigFile returns the name of a file in which the application can store its configuration parameters. The exact name and location of the file depends on the customs of the operating system.
function GetAppConfigFile(Global : Boolean; SubDir : Boolean): String;

/// Returns the current user's home directory. GetUserDir returns the home directory of the current user. On Unix-like systems (that includes Mac OS X), this is the value of the HOME environment variable. On Windows, this is the PROFILE special folder. On all other platforms, the application installation directory is returned.
function GetUserDir(): String;

/// Return name of system's temporary directory. GetTempDir returns the temporary directory of the system. If Global is True (the default value) it returns the system temporary directory, if it is False then a directory private to the user is returned. The returned name will end with a directory delimiter character.
function GetTempDir(Global : Boolean): String;

/// Return name of system's temporary directory. GetTempDir returns the temporary directory of the system. If Global is True (the default value) it returns the system temporary directory, if it is False then a directory private to the user is returned. The returned name will end with a directory delimiter character.
function GetTempDir(): String;

/// Return the name of a temporary file. GetTempFileName returns the name of a temporary file in directory Dir. The name of the file starts with Prefix.
function GetTempFileName(Const Dir,Prefix : String): String;

/// Return the name of a temporary file. GetTempFileName returns the name of a temporary file in directory Dir. The name of the file starts with Prefix.
function GetTempFileName(): String;

/// Return the name of a temporary file. GetTempFileName returns the name of a temporary file in directory Dir. The name of the file starts with Prefix.
function GetTempFileName(Dir,Prefix: PAnsiChar; uUnique: DWORD; TempFileName: PAnsiChar): DWORD;

/// Return the last code from the OS. GetLastOSError returns the error code from the last operating system call. It does not reset this code. In general, it should be called when an operating system call reported an error condition. In that case, GetLastOSError gives extended information about the error.
function GetLastOSError(): Integer;

/// Raise an exception with the last Operating System error code.
procedure RaiseLastOSError();

/// Raise an exception with the last Operating System error code.
procedure RaiseLastOSError(LastError: Integer);

/// Check for OS error and raise exception.
procedure CheckOSError(LastError: Integer);

/// Return an environment variable by index. GetEnvironmentString returns the Index-th environment variable. The index is 1 based, and is bounded from above by the result of .
function GetEnvironmentString(Index : Integer): RTLString;

/// Return the number of variables in the environment. GetEnvironmentVariableCount returns the number of variables in the environment. The number is 1 based, but the result may be zero if there are no environment variables.
function GetEnvironmentVariableCount(): Integer;

/// Suspend execution of a program for a certain time. Sleep suspends the execution of the program for the specified number of milliseconds (milliseconds). After the specified period has expired, program execution resumes.
procedure Sleep(milliseconds: Cardinal);

/// Execute another process (program).
function ExecuteProcess(Const Path: RawByteString; Const ComLine: RawByteString;Flags:TExecuteFlags=[]): integer;

/// Execute another process (program).
function ExecuteProcess(Const Path: RawByteString; Const ComLine: Array of RawByteString;Flags:TExecuteFlags=[]): integer;

/// Execute another process (program).
function ExecuteProcess(Const Path: UnicodeString; Const ComLine: UnicodeString;Flags:TExecuteFlags=[]): integer;

/// Execute another process (program).
function ExecuteProcess(Const Path: UnicodeString; Const ComLine: Array of UnicodeString;Flags:TExecuteFlags=[]): integer;

/// Compare 2 filenames. AnsiCompareFileName compares 2 filenames S1 and S2, and returns
function AnsiCompareFileName(const S1, S2: string): SizeInt;

/// Are two filenames referring to the same file ?
function SameFileName(const S1, S2: string): Boolean;

/// Convert filename to lowercase. AnsiLowerCaseFileName simply returns the result of
function AnsiLowerCaseFileName(const S: string): string;

/// Convert filename to uppercase. AnsiUpperCaseFileName simply returns the result of
function AnsiUpperCaseFileName(const S: string): string;

/// Return Position of one ansistring in another.
function AnsiPos(const Substr, S: string): SizeInt;

/// Return position of one null-terminated substring in another.
function AnsiStrPos(Str, SubStr: PAnsiChar): PAnsiChar;

/// Find last occurrence of a character in a null-terminated string.
function AnsiStrRScan(Str: PAnsiChar; Chr: AnsiChar): PAnsiChar;

/// Find first occurrence of a character in a null-terminated string.
function AnsiStrScan(Str: PAnsiChar; Chr: AnsiChar): PAnsiChar;

/// Calculate a hash from a null-terminated string.
function HashName(Name: PAnsiChar): LongWord;

/// Return the bytes of a string in a TBytes array.
function BytesOf(const Val: RawByteString): TBytes;

/// Return the bytes of a string in a TBytes array.
function BytesOf(const Val: AnsiChar): TBytes;

/// Check whether a char is in a set of characters. CharInSet returns True if Ch matches one of the characters in CSet, it returns False otherwise. It is equivalent to
function CharInSet(Ch:AnsiChar;Const CSet : TSysCharSet): Boolean;

/// Compare 2 filenames. AnsiCompareFileName compares 2 filenames S1 and S2, and returns
function AnsiCompareFileName(const S1, S2 : string): SizeInt;

/// Convert filename to lowercase. AnsiLowerCaseFileName simply returns the result of
function AnsiLowerCaseFileName(const s : string): string;

/// Convert filename to uppercase. AnsiUpperCaseFileName simply returns the result of
function AnsiUpperCaseFileName(const s : string): string;

/// Return Position of one ansistring in another.
function AnsiPos(const substr,s : string): SizeInt;

/// Return position of one null-terminated substring in another.
function AnsiStrPos(str,substr : PAnsiChar): PAnsiChar;

/// Find last occurrence of a character in a null-terminated string.
function AnsiStrRScan(Str : PAnsiChar;Chr : AnsiChar): PAnsiChar;

/// Find first occurrence of a character in a null-terminated string.
function AnsiStrScan(Str : PAnsiChar;Chr: AnsiChar): PAnsiChar;

/// Check whether a char is in a set of characters. CharInSet returns True if Ch matches one of the characters in CSet, it returns False otherwise. It is equivalent to
function CharInSet(Ch: AnsiChar;Const CSet : TSysCharSet): Boolean;

/// Convert a numeric codepage identifier to a codepage name.
function CodePageToCodePageName(cp: TSystemCodePage): AnsiString;

/// Return a numeric identifier for the codepage.
function CodePageNameToCodePage(const cpname: AnsiString): TSystemCodePage;

/// Big-endian UTF-16 Unicode encoding. TBigEndianUnicodeEncoding is the encoding class used to represent the UTF-16 big-endian encoding.
procedure TBigEndianUnicodeEncoding();

/// Format a string with given arguments. Format replaces all placeholders inFmt with the arguments passed in Args and returns the resulting string. A placeholder looks as follows:
function Format(Const Fmt : AnsiString; const Args : Array of const; const FormatSettings: TFormatSettings): AnsiString;

/// Format Unicode string.
function UnicodeFormat(Const Fmt : UnicodeString; const Args : Array of const; Const FormatSettings: TFormatSettings): UnicodeString;

/// Format a wide string. WideFormat does the same as but accepts as a formatting string a WideString. The resulting string is also a WideString.
function WideFormat(Const Fmt : WideString; const Args : Array of const; Const FormatSettings: TFormatSettings): WideString;

/// Format a string with given arguments. Format replaces all placeholders inFmt with the arguments passed in Args and returns the resulting string. A placeholder looks as follows:
function Format(const args: array of const): AnsiString;

/// Check whether a given string is a delimiter character.
function IsDelimiter(const Delimiters: AnsiString; Index: SizeInt): Boolean;

/// Return the last occurrence of a set of delimiters in a string.
function LastDelimiter(const Delims: AnsiString): SizeInt;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(): AnsiString;

/// Trim whitespace from the beginning of a string. Trim strips blank characters (spaces and control characters) at the beginning of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimLeft(): AnsiString;

/// Trim whitespace from the end of a string. Trim strips blank characters (spaces and control characters) at the end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimRight(): AnsiString;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(const ATrimChars: array of AnsiChar): AnsiString;

/// Trim whitespace from the beginning of a string. Trim strips blank characters (spaces and control characters) at the beginning of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimLeft(const ATrimChars: array of AnsiChar): AnsiString;

/// Trim whitespace from the end of a string. Trim strips blank characters (spaces and control characters) at the end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimRight(const ATrimChars: array of AnsiChar): AnsiString;

/// Format a string with given arguments. Format replaces all placeholders inFmt with the arguments passed in Args and returns the resulting string. A placeholder looks as follows:
function Format(const args: array of const): WideString;

/// Check whether a given string is a delimiter character.
function IsDelimiter(const Delimiters: WideString; Index: SizeInt): Boolean;

/// Return the last occurrence of a set of delimiters in a string.
function LastDelimiter(const Delims: WideString): SizeInt;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(): WideString;

/// Trim whitespace from the beginning of a string. Trim strips blank characters (spaces and control characters) at the beginning of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimLeft(): WideString;

/// Trim whitespace from the end of a string. Trim strips blank characters (spaces and control characters) at the end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimRight(): WideString;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(const ATrimChars: array of WideChar): WideString;

/// Trim whitespace from the beginning of a string. Trim strips blank characters (spaces and control characters) at the beginning of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimLeft(const ATrimChars: array of WideChar): WideString;

/// Trim whitespace from the end of a string. Trim strips blank characters (spaces and control characters) at the end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimRight(const ATrimChars: array of WideChar): WideString;

/// Format a string with given arguments. Format replaces all placeholders inFmt with the arguments passed in Args and returns the resulting string. A placeholder looks as follows:
function Format(const args: array of const): UnicodeString;

/// Check whether a given string is a delimiter character.
function IsDelimiter(const Delimiters: UnicodeString; Index: SizeInt): Boolean;

/// Return the last occurrence of a set of delimiters in a string.
function LastDelimiter(const Delims: UnicodeString): SizeInt;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(): UnicodeString;

/// Trim whitespace from the beginning of a string. Trim strips blank characters (spaces and control characters) at the beginning of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimLeft(): UnicodeString;

/// Trim whitespace from the end of a string. Trim strips blank characters (spaces and control characters) at the end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimRight(): UnicodeString;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(const ATrimChars: array of UnicodeChar): UnicodeString;

/// Trim whitespace from the beginning of a string. Trim strips blank characters (spaces and control characters) at the beginning of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimLeft(const ATrimChars: array of UnicodeChar): UnicodeString;

/// Trim whitespace from the end of a string. Trim strips blank characters (spaces and control characters) at the end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimRight(const ATrimChars: array of UnicodeChar): UnicodeString;

/// Format a string with given arguments. Format replaces all placeholders inFmt with the arguments passed in Args and returns the resulting string. A placeholder looks as follows:
function Format(const args: array of const): ShortString;

/// Check whether a given string is a delimiter character.
function IsDelimiter(const Delimiters: ShortString; Index: SizeInt): Boolean;

/// Return the last occurrence of a set of delimiters in a string.
function LastDelimiter(const Delims: ShortString): SizeInt;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(): ShortString;

/// Trim whitespace from the beginning of a string. Trim strips blank characters (spaces and control characters) at the beginning of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimLeft(): ShortString;

/// Trim whitespace from the end of a string. Trim strips blank characters (spaces and control characters) at the end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimRight(): ShortString;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(const ATrimChars: array of AnsiChar): ShortString;

/// Trim whitespace from the beginning of a string. Trim strips blank characters (spaces and control characters) at the beginning of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimLeft(const ATrimChars: array of AnsiChar): ShortString;

/// Trim whitespace from the end of a string. Trim strips blank characters (spaces and control characters) at the end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimRight(const ATrimChars: array of AnsiChar): ShortString;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(const S: TStringType; const ATrimChars: array of TStringChar; mode: TTrimMode): TStringType;

/// Helper type for strings. TStringHelper adds various helper routines to the string type. These are mostly conversion routines, and some formatting routines.
procedure TStringHelper();

/// Convert a null-terminated string to an ansistring. Converts a null terminated string in Str to an Ansitring, and returns this string. This string is NOT truncated at 255 characters as is the system unit's version.
function StrPas(Str: PAnsiChar): string;

/// Allocate a null-terminated string on the heap. StrAlloc reserves memory on the heap for a string with length Len, terminating #0 included, and returns a pointer to it.
function StrAlloc(Size: cardinal): PAnsiChar;

/// Allocate room for new null-terminated string.
function strnew(p : PAnsiChar): PAnsiChar;

/// Copy an ansistring to a null-terminated string. StrPCopy Converts the Ansistring in Source to a Null-terminated string, and copies it to Dest. Dest needs enough room to contain the string Source, i.e. Length(Source)+1 bytes.
function StrPCopy(Dest: PAnsiChar; Const Source: RawByteString): PAnsiChar;

/// Copy a limited number of characters from an ansistring to a null-terminated string.
function StrPLCopy(Dest: PAnsiChar; Const Source: RawByteString; MaxLen: SizeUInt): PAnsiChar;

/// Dispose of a null-terminated string on the heap. StrDispose frees any memory allocated for Str. This function will only function correctly if Str has been allocated on the heap, for example using StrAlloc or StrNew from the SysUtils unit.
procedure StrDispose(Str: PAnsiChar);

/// Return the size of a null-terminated string allocated on the heap.
function StrBufSize(Str: PAnsiChar): Cardinal;

/// Length of a null-terminated string.
function StrLen(p:PAnsiChar): sizeint;

/// Copy a null-terminated string.
function StrCopy(dest,source : PAnsiChar): PAnsiChar;

/// Copy a null-terminated string, limited in length.
function StrLCopy(dest,source : PAnsiChar;maxlen : SizeInt): PAnsiChar;

/// Copy a null-terminated string, return a pointer to the end.
function StrECopy(dest,source : PAnsiChar): PAnsiChar;

/// Return a pointer to the end of a null-terminated string.
function StrEnd(p : PAnsiChar): PAnsiChar;

/// Concatenate 2 null-terminated strings.
function StrCat(dest,source : PAnsiChar): PAnsiChar;

/// Compare 2 null-terminated strings, case sensitive. Compares the null-terminated strings S1 and S2. The result is
function StrComp(str1,str2 : PAnsiChar): SizeInt;

/// Compare limited number of characters of 2 null-terminated strings. Compares maximum L characters of the null-terminated strings S1 and S2. The result is
function StrLComp(str1,str2 : PAnsiChar;l : SizeInt): SizeInt;

/// Compare 2 null-terminated strings, case insensitive. Compares the null-terminated strings S1 and S2, ignoring case. The result is
function StrIComp(str1,str2 : PAnsiChar): SizeInt;

/// Move a null-terminated string to new location.
function StrMove(dest,source : PAnsiChar;l : SizeInt): PAnsiChar;

/// Concatenate 2 null-terminated strings, with length boundary.
function StrLCat(dest,source : PAnsiChar;l : SizeInt): PAnsiChar;

/// Find first occurrence of a character in a null-terminated string.
function StrScan(p : PAnsiChar;c : AnsiChar): PAnsiChar;

/// Find last occurrence of a character in a null-terminated string. Returns a pointer to the last occurrence of the character C in the null-terminated string P. If C does not occur, returns Nil.
function StrRScan(p : PAnsiChar;c : AnsiChar): PAnsiChar;

/// Convert null-terminated string to all-lowercase.
function StrLower(p : PAnsiChar): PAnsiChar;

/// Convert null-terminated string to all-uppercase. Converts P to an all-uppercase string. Returns P.
function StrUpper(p : PAnsiChar): PAnsiChar;

/// Compare limited number of characters in 2 null-terminated strings, ignoring case. Compares maximum L characters of the null-terminated strings S1 and S2, ignoring case. The result is
function StrLIComp(str1,str2 : PAnsiChar;l : SizeInt): SizeInt;

/// Find position of one null-terminated substring in another.
function StrPos(str1,str2 : PAnsiChar): PAnsiChar;

/// Allocate a new ansistring on the heap. NewStr assigns a new dynamic string on the heap, copies S into it, and returns a pointer to the newly assigned string.
function NewStr(const S: string): PString;

/// Allocate a new ansistring on the heap. NewStr assigns a new dynamic string on the heap, copies S into it, and returns a pointer to the newly assigned string.
function NewStr(Const S: ShortString): PShortString;

/// Dispose an ansistring from the heap. DisposeStr removes the dynamically allocated string S from the heap, and releases the occupied memory.
procedure DisposeStr(S: PString);

/// Dispose an ansistring from the heap. DisposeStr removes the dynamically allocated string S from the heap, and releases the occupied memory.
procedure DisposeStr(S: PShortString);

/// Assigns an ansistring to a null-terminated string. AssignStr allocates S to P. The old value of P is disposed of.
procedure AssignStr(var P: PString; const S: string);

/// Append one ansistring to another. AppendStr appends S to Dest.
procedure AppendStr(var Dest: String; const S: string);

/// Is the character code the lead character of a multi-byte character.
function IsLeadChar(C: AnsiChar): Boolean;

/// Is the character code the lead character of a multi-byte character.
function IsLeadChar(B: Byte): Boolean;

/// Return an uppercase version of a string.
function UpperCase(Const S : AnsiString): AnsiString;

/// Return an uppercase version of a string.
function UpperCase(const s: ansistring; LocaleOptions: TLocaleOptions): ansistring;

/// Return a lowercase version of a string. LowerCase returns the lowercase equivalent of S. Ansi characters are not taken into account, only ASCII codes below 127 are converted. It is completely equivalent to the lowercase function of the system unit, and is provided for compatibility only.
function Lowercase(Const S : AnsiString): AnsiString;

/// Return a lowercase version of a string. LowerCase returns the lowercase equivalent of S. Ansi characters are not taken into account, only ASCII codes below 127 are converted. It is completely equivalent to the lowercase function of the system unit, and is provided for compatibility only.
function LowerCase(const s: ansistring; LocaleOptions: TLocaleOptions): ansistring;

/// Return a lowercase version of a string. LowerCase returns the lowercase equivalent of S. Ansi characters are not taken into account, only ASCII codes below 127 are converted. It is completely equivalent to the lowercase function of the system unit, and is provided for compatibility only.
function LowerCase(const V: variant): string;

/// Compare 2 ansistrings case-sensitively, ignoring special characters. CompareStr compares two strings, S1 and S2, and returns the following result:
function CompareStr(const S1, S2: string): Integer;

/// Compare 2 ansistrings case-sensitively, ignoring special characters. CompareStr compares two strings, S1 and S2, and returns the following result:
function CompareStr(const S1, S2: string; LocaleOptions: TLocaleOptions): Integer;

/// Compare 2 memory locations. CompareMemRange compares the 2 memory locations pointed to by P1 and P2 byte per byte. It stops comparing after Length bytes have been compared, or when it has encountered 2 different bytes. The result is then
function CompareMemRange(P1, P2: Pointer; Length: PtrUInt): integer;

/// Compare two memory areas. CompareMem compares, byte by byte, 2 memory areas pointed to by P1 and P2, for a length of L bytes.
function CompareMem(P1, P2: Pointer; Length: PtrUInt): Boolean;

/// Compare 2 ansistrings case insensitive. CompareText compares two strings, S1 and S2, and returns the following result:
function CompareText(const S1, S2: string): Integer;

/// Compare 2 ansistrings case insensitive. CompareText compares two strings, S1 and S2, and returns the following result:
function CompareText(const S1, S2: string; LocaleOptions: TLocaleOptions): Integer;

/// Checks whether 2 strings are the same (case insensitive).
function SameText(const s1,s2:String): Boolean;

/// Checks whether 2 strings are the same (case insensitive).
function SameText(const s1,s2:String; LocaleOptions: TLocaleOptions): Boolean;

/// Check whether 2 strings are the same, case insensitive.
function SameStr(const s1,s2:String): Boolean;

/// Check whether 2 strings are the same, case insensitive.
function SameStr(const s1,s2:String; LocaleOptions: TLocaleOptions): Boolean;

/// Checks whether 2 strings are the same (case insensitive).
function AnsiSameText(const s1,s2:String): Boolean;

/// Checks whether 2 strings are the same (case sensitive). SameText calls with S1 and S2 as parameters and returns True if the result of that call is zero, or False otherwise.
function AnsiSameStr(const s1,s2:String): Boolean;

/// Return a pointer to the last character of a string. This function returns a pointer to the last character of S.
function AnsiLastChar(const S: AnsiString): PAnsiChar;

/// Return a pointer to the last character of a string. This function returns a pointer to the last character of S.
function AnsiLastChar(const S: UnicodeString): PWideChar;

/// Return a pointer to the last character of a string. Return a pointer to the last character of the null-terminated string.
function AnsiStrLastChar(Str: PAnsiChar): PAnsiChar;

/// Return an uppercase version of a string, taking into account special characters. AnsiUpperCase converts the string S to uppercase characters and returns the resulting string. It takes into account the operating system language settings when doing this, so special characters are converted correctly as well.
function AnsiUpperCase(const s: string): string;

/// Return a lowercase version of a string. AnsiLowerCase converts the string S to lowercase characters and returns the resulting string. It takes into account the operating system language settings when doing this, so special characters are converted correctly as well.
function AnsiLowerCase(const s: string): string;

/// Compare 2 ansistrings, case sensitive, using locale settings. AnsiCompareStr compares two strings and returns the following result:
function AnsiCompareStr(const S1, S2: string): integer;

/// Compare 2 ansistrings, case insensitive, using locale settings. AnsiCompareText compares two strings and returns the following result:
function AnsiCompareText(const S1, S2: string): integer;

/// Compare two null-terminated strings. Case sensitive. AnsiStrComp compares 2 PChar strings, and returns the following result:
function AnsiStrComp(S1, S2: PAnsiChar): integer;

/// Compare two null-terminated strings. Case insensitive. AnsiStrIComp compares 2 PChar strings, and returns the following result:
function AnsiStrIComp(S1, S2: PAnsiChar): integer;

/// Compare a limited number of characters of 2 strings. AnsiStrLComp functions the same as , but compares at most MaxLen characters. If the first MaxLen characters in both strings are the same, then zero is returned.
function AnsiStrLComp(S1, S2: PAnsiChar; MaxLen: SizeUInt): Integer;

/// Compares a given number of characters of a string, case insensitive. AnsiStrLIComp compares the first Maxlen characters of 2 PChar strings, S1 and S2, and returns the following result:
function AnsiStrLIComp(S1, S2: PAnsiChar; MaxLen: SizeUint): Integer;

/// Convert a null-terminated string to all-lowercase characters.
function AnsiStrLower(Str: PAnsiChar): PAnsiChar;

/// Convert a null-terminated string to all-uppercase characters.
function AnsiStrUpper(Str: PAnsiChar): PAnsiChar;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(const S: ansistring; mode: TTrimMode): ansistring;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(const S: ansistring): ansistring;

/// Trim whitespace from the beginning of a string. Trim strips blank characters (spaces and control characters) at the beginning of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimLeft(const S: ansistring): ansistring;

/// Trim whitespace from the end of a string. Trim strips blank characters (spaces and control characters) at the end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimRight(const S: ansistring): ansistring;

/// Return a quotes version of a string.
function QuotedStr(const S: string): string;

/// Return a quoted version of a string. AnsiQuotedString quotes the string S and returns the result. This means that it puts the Quote character at both the beginning and end of the string and replaces any occurrence of Quote in S with 2 Quote characters. The action of AnsiQuotedString can be reversed by .
function AnsiQuotedStr(const S: string; Quote: Char): string;

/// Removes the first quoted string from a string.
function AnsiExtractQuotedStr(var Src: PWideChar; Quote: WideChar): Widestring;

/// Removes the first quoted string from a string.
function AnsiExtractQuotedStr(var Src: PAnsiChar; Quote: AnsiChar): Ansistring;

/// Removes the first quoted string from a string.
function AnsiExtractQuotedStr(var Src: PWideChar; Quote: AnsiChar): Widestring;

/// Convert possible line-endings to the currently valid line ending. AdjustLineBreaks will change all occurrences of #13 and #10 characters with the correct line-ending characters for the current platform, or the specified platform if the 'Style' parameter was specified.
function AdjustLineBreaks(const S: string): string;

/// Convert possible line-endings to the currently valid line ending. AdjustLineBreaks will change all occurrences of #13 and #10 characters with the correct line-ending characters for the current platform, or the specified platform if the 'Style' parameter was specified.
function AdjustLineBreaks(const S: string; Style: TTextLineBreakStyle): string;

/// Check whether a string is a valid identifier name.
function IsValidIdent(const Ident: string; AllowDots: Boolean = False; StrictDots: Boolean = False): Boolean;

/// Convert an integer value to a decimal string.
function IntToStr(Value: Longint): string;

/// Convert an integer value to a decimal string.
function IntToStr(Value: int64): string;

/// Convert an integer value to a decimal string.
function IntToStr(Value: QWord): string;

/// Unsigned integer to String.
function UIntToStr(Value: QWord): string;

/// Unsigned integer to String.
function UIntToStr(Value: Cardinal): string;

/// Convert an integer value to a hexadecimal string.
function IntToHex(Value: Longint; Digits: integer): string;

/// Convert an integer value to a hexadecimal string.
function IntToHex(Value: int64; Digits: integer): string;

/// Convert an integer value to a hexadecimal string.
function IntToHex(Value: QWord; Digits: integer): string;

/// Convert an integer value to a hexadecimal string.
function IntToHex(Value: Int8): string;

/// Convert an integer value to a hexadecimal string.
function IntToHex(Value: UInt8): string;

/// Convert an integer value to a hexadecimal string.
function IntToHex(Value: Int16): string;

/// Convert an integer value to a hexadecimal string.
function IntToHex(Value: UInt16): string;

/// Convert an integer value to a hexadecimal string.
function IntToHex(Value: Int32): string;

/// Convert an integer value to a hexadecimal string.
function IntToHex(Value: UInt32): string;

/// Convert an integer value to a hexadecimal string.
function IntToHex(Value: Int64): string;

/// Convert an integer value to a hexadecimal string.
function IntToHex(Value: UInt64): string;

/// Try to convert a string to an integer, and report on success.
function TryStrToInt(const s: string; out i : Longint): boolean;

/// Convert a string to an integer value. StrToInt will convert the string S to a 32-bit signed integer. If the string contains invalid characters or has an invalid format, then an is raised.
function StrToInt(const S: string): Longint;

/// Convert a string to an Int64 value. StrToInt64 converts the string S to a Int64 value, and returns this value. The string can only contain numerical characters, and optionally a minus sign as the first character. Whitespace is not allowed.
function StrToInt64(const S: string): int64;

/// Try to convert a string to an int64 value, and report on success.
function TryStrToInt64(const s: string; Out i : int64): boolean;

/// Convert a string to a QWord.
function StrToQWord(const s: string): QWord;

/// Convert a string to unsigned integer value. StrToUInt64 will convert the string Sto an unsigned 64-bit integer. If the string contains invalid characters or has an invalid format, then an is raised.
function StrToUInt64(const s: string): UInt64;

/// Convert string to DWord (cardinal).
function StrToDWord(const s: string): DWord;

/// Try to convert a string to DWord (cardinal). TryStrToDWord will try to convert the string S to a DWord value. It returns True if the conversion was successful, and in that case returns the value in D.
function TryStrToDWord(const s: string; Out D: DWord): boolean;

/// Convert a string to unsigned integer value. StrToUInt will convert the string Sto an unsigned 32-bit integer. If the string contains invalid characters or has an invalid format, then an is raised.
function StrToUInt(const s: string): Cardinal;

/// Try to convert a string to an unsigned integer, and report on success.
function TryStrToUInt(const s: string; out C: Cardinal): Boolean;

/// Try to convert a string to a QWord value, and report on success.
function TryStrToQWord(const s: string; Out Q: QWord): boolean;

/// Try to convert a string to an unsigned 64-bit integer, and report on success.
function TryStrToUInt64(const s: string; Out u: UInt64): boolean;

/// Convert a string to an integer value, with a default value. StrToIntDef will convert a string to an integer. If the string contains invalid characters or has an invalid format, then Default is returned.
function StrToIntDef(const S: string; Default: Longint): Longint;

/// Convert string to DWord (cardinal), using default. StrToDWordDef will try to convert the string S to a DWord value. If the conversion was successful, it returns the value.
function StrToDWordDef(const S: string; Default: DWord): DWord;

/// Convert a string to an unsigned integer value, with a default value. StrToIntDef will convert a string to an integer. If the string contains invalid characters or has an invalid format, then Default is returned.
function StrToUIntDef(const S: string; Default: Cardinal): Cardinal;

/// Convert a string to an Int64 value, with a default value.
function StrToInt64Def(const S: string; Default: int64): int64;

/// Try to convert a string to a QWord, returning a default value in case of failure.
function StrToQWordDef(const S: string; Default: QWord): QWord;

/// Convert a string to an unsigned 64-bit integer value, with a default value. StrToIntDef will convert a string to an unsigned 64-bit integer. If the string contains invalid characters or has an invalid format, then Default is returned.
function StrToUInt64Def(const S: string; Default: UInt64): UInt64;

/// Load a string from the resource tables.
function LoadStr(Ident: integer): string;

/// Format a string with given arguments. Format replaces all placeholders inFmt with the arguments passed in Args and returns the resulting string. A placeholder looks as follows:
function Format(Const Fmt : AnsiString; const Args : Array of const): AnsiString;

/// Format a string with given arguments and store the result in a buffer.
function FormatBuf(Var Buffer; BufLen : Cardinal; Const Fmt; fmtLen : Cardinal; Const Args : Array of const; Const FormatSettings: TFormatSettings): Cardinal;

/// Format a string with given arguments and store the result in a buffer.
function FormatBuf(Var Buffer; BufLen : Cardinal; Const Fmt; fmtLen : Cardinal; Const Args : Array of const): Cardinal;

/// Format a string with given arguments.
procedure FmtStr(Var Res: string; const Fmt : string; Const args: Array of const; Const FormatSettings: TFormatSettings);

/// Format a string with given arguments.
procedure FmtStr(Var Res: String; Const Fmt : String; Const args: Array of const);

/// Format a string with given arguments, store the result in a buffer.
function StrFmt(Buffer,Fmt : PChar; Const args: Array of const): PChar;

/// Format a string with given arguments, store the result in a buffer.
function StrFmt(Buffer,Fmt : PChar; Const Args: Array of const; Const FormatSettings: TFormatSettings): PChar;

/// Format a string with given arguments, but with limited length.
function StrLFmt(Buffer : PChar; Maxlen : Cardinal;Fmt : PChar; Const args: Array of const): PChar;

/// Format a string with given arguments, but with limited length.
function StrLFmt(Buffer : PChar; Maxlen : Cardinal;Fmt : PChar; Const args: Array of const; Const FormatSettings: TFormatSettings): PChar;

/// Convert a buffer to a float value. TextToFloat converts the string in Buffer to a floating point value. Buffer should contain a valid string representation of a floating point value (either in decimal or scientific notation).
function TextToFloat(Buffer: PAnsiChar; Out Value; ValueType: TFloatValue): Boolean;

/// Convert a buffer to a float value. TextToFloat converts the string in Buffer to a floating point value. Buffer should contain a valid string representation of a floating point value (either in decimal or scientific notation).
function TextToFloat(Buffer: PAnsiChar; Out Value; ValueType: TFloatValue; Const FormatSettings: TFormatSettings): Boolean;

/// Convert a string to a floating-point value. StrToFloat converts the string S to a floating point value. S should contain a valid string representation of a floating point value (either in decimal or scientific notation). The thousandseparator character may however not be used.
function StrToFloat(Const S: String): Extended;

/// Convert a string to a floating-point value. StrToFloat converts the string S to a floating point value. S should contain a valid string representation of a floating point value (either in decimal or scientific notation). The thousandseparator character may however not be used.
function StrToFloat(Const S : String; Const FormatSettings: TFormatSettings): Extended;

/// Convert a string to a float, with a default value.
function StrToFloatDef(const S: string; const Default: Extended): Extended;

/// Convert a string to a float, with a default value.
function StrToFloatDef(Const S: String; Const Default: Extended; Const FormatSettings: TFormatSettings): Extended;

/// Convert a buffer to a float value. TextToFloat converts the string in Buffer to a floating point value. Buffer should contain a valid string representation of a floating point value (either in decimal or scientific notation).
function TextToFloat(Buffer: PChar; Out Value: Extended; Const FormatSettings: TFormatSettings): Boolean;

/// Convert a buffer to a float value. TextToFloat converts the string in Buffer to a floating point value. Buffer should contain a valid string representation of a floating point value (either in decimal or scientific notation).
function TextToFloat(Buffer: PChar; Out Value: Extended): Boolean;

/// Convert a buffer to a float value. TextToFloat converts the string in Buffer to a floating point value. Buffer should contain a valid string representation of a floating point value (either in decimal or scientific notation).
function TextToFloat(Buffer: PChar; Out Value; ValueType: TFloatValue): Boolean;

/// Convert a buffer to a float value. TextToFloat converts the string in Buffer to a floating point value. Buffer should contain a valid string representation of a floating point value (either in decimal or scientific notation).
function TextToFloat(Buffer: PChar; Out Value; ValueType: TFloatValue; Const FormatSettings: TFormatSettings): Boolean;

/// Try to convert a string to a float.
function TryStrToFloat(Const S : String; Out Value: Single): Boolean;

/// Try to convert a string to a float.
function TryStrToFloat(Const S : String; Out Value: Single; Const FormatSettings: TFormatSettings): Boolean;

/// Try to convert a string to a float.
function TryStrToFloat(Const S : String; Out Value: Double): Boolean;

/// Try to convert a string to a float.
function TryStrToFloat(Const S : String; Out Value: Double; Const FormatSettings: TFormatSettings): Boolean;

/// Try to convert a string to a float.
function TryStrToFloat(Const S : String; Out Value: Extended): Boolean;

/// Try to convert a string to a float.
function TryStrToFloat(Const S : String; Out Value: Extended; Const FormatSettings: TFormatSettings): Boolean;

/// Convert a float value to a string using a fixed format. FloatToStr converts the floating point variable Value to a string representation. It will choose the shortest possible notation of the two following formats:
function FloatToStr(Value: Extended; Const FormatSettings: TFormatSettings): String;

/// Convert a float value to a string using a fixed format. FloatToStr converts the floating point variable Value to a string representation. It will choose the shortest possible notation of the two following formats:
function FloatToStr(Value: Extended): String;

/// Convert a float value to a string using a fixed format. FloatToStr converts the floating point variable Value to a string representation. It will choose the shortest possible notation of the two following formats:
function FloatToStr(Value: Currency; Const FormatSettings: TFormatSettings): String;

/// Convert a float value to a string using a fixed format. FloatToStr converts the floating point variable Value to a string representation. It will choose the shortest possible notation of the two following formats:
function FloatToStr(Value: Currency): String;

/// Convert a float value to a string using a fixed format. FloatToStr converts the floating point variable Value to a string representation. It will choose the shortest possible notation of the two following formats:
function FloatToStr(Value: Double; Const FormatSettings: TFormatSettings): String;

/// Convert a float value to a string using a fixed format. FloatToStr converts the floating point variable Value to a string representation. It will choose the shortest possible notation of the two following formats:
function FloatToStr(Value: Double): String;

/// Convert a float value to a string using a fixed format. FloatToStr converts the floating point variable Value to a string representation. It will choose the shortest possible notation of the two following formats:
function FloatToStr(Value: Single; Const FormatSettings: TFormatSettings): String;

/// Convert a float value to a string using a fixed format. FloatToStr converts the floating point variable Value to a string representation. It will choose the shortest possible notation of the two following formats:
function FloatToStr(Value: Single): String;

/// Convert a float value to a string using a fixed format. FloatToStr converts the floating point variable Value to a string representation. It will choose the shortest possible notation of the two following formats:
function FloatToStr(Value: Comp; Const FormatSettings: TFormatSettings): String;

/// Convert a float value to a string using a fixed format. FloatToStr converts the floating point variable Value to a string representation. It will choose the shortest possible notation of the two following formats:
function FloatToStr(Value: Comp): String;

/// Convert a float value to a string using a fixed format. FloatToStr converts the floating point variable Value to a string representation. It will choose the shortest possible notation of the two following formats:
function FloatToStr(Value: Int64): String;

/// Convert a float value to a string using a fixed format. FloatToStr converts the floating point variable Value to a string representation. It will choose the shortest possible notation of the two following formats:
function FloatToStr(Value: Int64; Const FormatSettings: TFormatSettings): String;

/// Return a string representation of a float, with a given format.
function FloatToText(Buffer: PAnsiChar; Value: Extended; format: TFloatFormat; Precision, Digits: Integer; Const FormatSettings: TFormatSettings): Longint;

/// Return a string representation of a float, with a given format.
function FloatToText(Buffer: PWideChar; Value: Extended; format: TFloatFormat; Precision, Digits: Integer; Const FormatSettings: TFormatSettings): Longint;

/// Return a string representation of a float, with a given format.
function FloatToText(Buffer: PAnsiChar; Value: Extended; format: TFloatFormat; Precision, Digits: Integer): Longint;

/// Return a string representation of a float, with a given format.
function FloatToText(Buffer: PWideChar; Value: Extended; format: TFloatFormat; Precision, Digits: Integer): Longint;

/// Convert a float value to a string using a given format. FloatToStrF converts the floating point number value to a string representation, according to the settings of the parameters Format, Precision and Digits.
function FloatToStrF(Value: Extended; format: TFloatFormat; Precision, Digits: Integer; Const FormatSettings: TFormatSettings): String;

/// Convert a float value to a string using a given format. FloatToStrF converts the floating point number value to a string representation, according to the settings of the parameters Format, Precision and Digits.
function FloatToStrF(Value: Extended; format: TFloatFormat; Precision, Digits: Integer): String;

/// Convert a float value to a string using a given format. FloatToStrF converts the floating point number value to a string representation, according to the settings of the parameters Format, Precision and Digits.
function FloatToStrF(Value: Currency; format: TFloatFormat; Precision, Digits: Integer; Const FormatSettings: TFormatSettings): String;

/// Convert a float value to a string using a given format. FloatToStrF converts the floating point number value to a string representation, according to the settings of the parameters Format, Precision and Digits.
function FloatToStrF(Value: Currency; format: TFloatFormat; Precision, Digits: Integer): String;

/// Convert a float value to a string using a given format. FloatToStrF converts the floating point number value to a string representation, according to the settings of the parameters Format, Precision and Digits.
function FloatToStrF(Value: Double; format: TFloatFormat; Precision, Digits: Integer; Const FormatSettings: TFormatSettings): String;

/// Convert a float value to a string using a given format. FloatToStrF converts the floating point number value to a string representation, according to the settings of the parameters Format, Precision and Digits.
function FloatToStrF(Value: Double; format: TFloatFormat; Precision, Digits: Integer): String;

/// Convert a float value to a string using a given format. FloatToStrF converts the floating point number value to a string representation, according to the settings of the parameters Format, Precision and Digits.
function FloatToStrF(Value: Single; format: TFloatFormat; Precision, Digits: Integer; Const FormatSettings: TFormatSettings): String;

/// Convert a float value to a string using a given format. FloatToStrF converts the floating point number value to a string representation, according to the settings of the parameters Format, Precision and Digits.
function FloatToStrF(Value: Single; format: TFloatFormat; Precision, Digits: Integer): String;

/// Convert a float value to a string using a given format. FloatToStrF converts the floating point number value to a string representation, according to the settings of the parameters Format, Precision and Digits.
function FloatToStrF(Value: Comp; format: TFloatFormat; Precision, Digits: Integer; Const FormatSettings: TFormatSettings): String;

/// Convert a float value to a string using a given format. FloatToStrF converts the floating point number value to a string representation, according to the settings of the parameters Format, Precision and Digits.
function FloatToStrF(Value: Comp; format: TFloatFormat; Precision, Digits: Integer): String;

/// Convert a float value to a string using a given format. FloatToStrF converts the floating point number value to a string representation, according to the settings of the parameters Format, Precision and Digits.
function FloatToStrF(Value: Int64; format: TFloatFormat; Precision, Digits: Integer; Const FormatSettings: TFormatSettings): String;

/// Convert a float value to a string using a given format. FloatToStrF converts the floating point number value to a string representation, according to the settings of the parameters Format, Precision and Digits.
function FloatToStrF(Value: Int64; format: TFloatFormat; Precision, Digits: Integer): String;

/// Format a currency to a string. CurrToStrF formats the currency Value according to the value in Format, using the number of digits specified in Digits, and a precision of 19. This function simply calls .
function CurrToStrF(Value: Currency; Format: TFloatFormat; Digits: Integer; Const FormatSettings: TFormatSettings): string;

/// Format a currency to a string. CurrToStrF formats the currency Value according to the value in Format, using the number of digits specified in Digits, and a precision of 19. This function simply calls .
function CurrToStrF(Value: Currency; Format: TFloatFormat; Digits: Integer): string;

/// Convert a float to a TDateTime value.
function FloatToDateTime(Const Value : Extended): TDateTime;

/// Try to convert a float value to a currency value and report on success.
function TryFloatToCurr(const Value: Extended; var AResult: Currency): Boolean;

/// Convert a float to a Currency value.
function FloatToCurr(const Value: Extended): Currency;

/// Convert a currency value to a string. CurrToStr will convert a currency value to a string with a maximum of 15 digits, and precision 2. Calling CurrToStr is equivalent to calling :
function CurrToStr(Value: Currency): string;

/// Convert a currency value to a string. CurrToStr will convert a currency value to a string with a maximum of 15 digits, and precision 2. Calling CurrToStr is equivalent to calling :
function CurrToStr(Value: Currency; Const FormatSettings: TFormatSettings): string;

/// Convert a string to a currency value.
function StrToCurr(const S: string): Currency;

/// Convert a string to a currency value.
function StrToCurr(const S: string; Const FormatSettings: TFormatSettings): Currency;

/// Try to convert a string to a currency. TryStrToCurr converts the string S to a currency value and returns the value in Value. The function returns True if it was successful, False if not. This is contrary to , which raises an exception when the conversion fails.
function TryStrToCurr(Const S : String; Out Value: Currency): Boolean;

/// Try to convert a string to a currency. TryStrToCurr converts the string S to a currency value and returns the value in Value. The function returns True if it was successful, False if not. This is contrary to , which raises an exception when the conversion fails.
function TryStrToCurr(const S: string;Out Value : Currency; Const FormatSettings: TFormatSettings): Boolean;

/// Convert a string to a currency value, using a default value.
function StrToCurrDef(const S: string; Default : Currency): Currency;

/// Convert a string to a currency value, using a default value.
function StrToCurrDef(const S: string; Default : Currency; Const FormatSettings: TFormatSettings): Currency;

/// Extract string without quotes.
function AnsiDequotedStr(const S: string; AQuote: Char): string;

/// Convert a string to a boolean value.
function StrToBool(const S: string): Boolean;

/// Convert a string to a boolean value.
function StrToBool(const S: string; const FormatSettings: TFormatSettings): Boolean;

/// Convert a boolean value to a string.
function BoolToStr(B: Boolean;UseBoolStrs:Boolean=False): string;

/// Convert a boolean value to a string.
function BoolToStr(B: boolean; const TrueS, FalseS: string): string;

/// Convert string to boolean value, returning default in case of error.
function StrToBoolDef(const S: string; Default: Boolean): Boolean;

/// Convert string to boolean value, returning default in case of error.
function StrToBoolDef(const S: string; Default: Boolean; const FormatSettings: TFormatSettings): Boolean;

/// Try to convert a string to a boolean value. TryStrToBool tries to convert the string S to a boolean value, and returns this value in Value. In this case, the function returns True. If S does not contain a valid boolean string, the function returns False, and the contents of Value is undetermined.
function TryStrToBool(const S: string; out Value: Boolean): Boolean;

/// Try to convert a string to a boolean value. TryStrToBool tries to convert the string S to a boolean value, and returns this value in Value. In this case, the function returns True. If S does not contain a valid boolean string, the function returns False, and the contents of Value is undetermined.
function TryStrToBool(const S: string; out Value: Boolean; const FormatSettings: TFormatSettings): Boolean;

/// Convert a float value to a string using a given mask. FloatToTextFmt returns a textual representation of Value in the memory location pointed to by Buffer. it uses the formatting specification in Format to do this. The return value is the number of characters that were written in the buffer.
function FloatToTextFmt(Buffer: PChar; Value: Extended; format: PChar): Integer;

/// Convert a float value to a string using a given mask. FloatToTextFmt returns a textual representation of Value in the memory location pointed to by Buffer. it uses the formatting specification in Format to do this. The return value is the number of characters that were written in the buffer.
function FloatToTextFmt(Buffer: PChar; Value: Extended; format: PChar; const FormatSettings : TFormatSettings): Integer;

/// Convert a float value to a TFloatRec value.
procedure FloatToDecimal(Out Result: TFloatRec; const Value; ValueType: TFloatValue; Precision, Decimals : integer);

/// Convert a float value to a TFloatRec value.
procedure FloatToDecimal(Out Result: TFloatRec; Value: Extended; Precision, Decimals : integer);

/// Format a float according to a certain mask.
function FormatFloat(Const Format : String; Value : Extended; Const FormatSettings: TFormatSettings): String;

/// Format a float according to a certain mask.
function FormatFloat(Const format: String; Value: Extended): String;

/// Format a currency. FormatCurr formats the currency Value according to the formatting rule in the Format parameter, and returns the resulting string.
function FormatCurr(const Format: string; Value: Currency; Const FormatSettings: TFormatSettings): string;

/// Format a currency. FormatCurr formats the currency Value according to the formatting rule in the Format parameter, and returns the resulting string.
function FormatCurr(const Format: string; Value: Currency): string;

/// Return a number of characters starting at the left of a string.
function LeftStr(const S: string; Count: integer): string;

/// Return a number of characters from a string, starting at the end. RightStr returns the Count rightmost characters of S. It is equivalent to a call to Copy(S,Length(S)+1-Count,Count).
function RightStr(const S: string; Count: integer): string;

/// Convert a BCD coded integer to a normal integer.
function BCDToInt(Value: integer): integer;

/// Return the last occurrence of a set of delimiters in a string.
function LastDelimiter(const Delimiters, S: string): SizeInt;

/// Replace occurrences of one substring with another in a string.
function StringReplace(const S, OldPattern, NewPattern: Ansistring; Flags: TReplaceFlags): Ansistring;

/// Replace occurrences of one substring with another in a string.
function StringReplace(const S, OldPattern, NewPattern: Ansistring; Flags: TReplaceFlags; Out aCount : SizeInt): Ansistring;

/// Replace occurrences of one substring with another in a string.
function StringReplace(const S, OldPattern, NewPattern: Ansistring; Flags: TReplaceFlags; Out aCount : Integer): Ansistring;

/// Check whether a given string is a delimiter character.
function IsDelimiter(const Delimiters, S: string; Index: SizeInt): Boolean;

/// Convert a length in bytes to a length in characters.
function ByteToCharLen(const S: string; MaxLen: SizeInt): SizeInt;

/// Convert a character index in Bytes to an Index in characters.
function ByteToCharIndex(const S: string; Index: SizeInt): SizeInt;

/// Convert a length in characters to a length in bytes.
function CharToByteLen(const S: string; MaxLen: SizeInt): SizeInt;

/// Return the type of byte in an ansistring for a multi-byte character set.
function ByteType(const S: string; Index: SizeUInt): TMbcsByteType;

/// Return the type of byte in a null-terminated string for a multi-byte character set.
function StrByteType(Str: PAnsiChar; Index: SizeUInt): TMbcsByteType;

/// Return the length of a null-terminated string in characters.
function StrCharLength(const Str: PAnsiChar): SizeInt;

/// Returns a pointer to the location of the next empty character in a null-terminated string.
function StrNextChar(const Str: PAnsiChar): PAnsiChar;

/// Check whether a certain switch is present on the command-line.
function FindCmdLineSwitch(const Switch: string; var Value: string; IgnoreCase: Boolean = True; const SwitchTypes: TCmdLineSwitchTypes = [clstValueNextParam, clstValueAppended]): Boolean;

/// Check whether a certain switch is present on the command-line.
function FindCmdLineSwitch(const Switch: string; const Chars: TSysCharSet;IgnoreCase: Boolean): Boolean;

/// Check whether a certain switch is present on the command-line.
function FindCmdLineSwitch(const Switch: string; IgnoreCase: Boolean): Boolean;

/// Check whether a certain switch is present on the command-line.
function FindCmdLineSwitch(const Switch: string): Boolean;

/// Word-wrap a text. WrapText does a wordwrap at column MaxCol of the string in Line. It breaks the string only at characters which are in BreakChars (default whitespace and hyphen) and inserts then the string BreakStr (default the lineending character for the current OS).
function WrapText(const Line, BreakStr: string; const BreakChars: TSysCharSet; MaxCol: Integer): string;

/// Word-wrap a text. WrapText does a wordwrap at column MaxCol of the string in Line. It breaks the string only at characters which are in BreakChars (default whitespace and hyphen) and inserts then the string BreakStr (default the lineending character for the current OS).
function WrapText(const Line: string; MaxCol: Integer): string;

/// Scan a string for substrings and return the content of these substrings as typed values.
function sscanf(const s: string; const fmt : string;const Pointers : array of Pointer): SizeInt;

/// Return an uppercase version of a string.
function UpperCase(const s: ansistring): ansistring;

/// Return a lowercase version of a string. LowerCase returns the lowercase equivalent of S. Ansi characters are not taken into account, only ASCII codes below 127 are converted. It is completely equivalent to the lowercase function of the system unit, and is provided for compatibility only.
function LowerCase(const s: ansistring): ansistring;

/// Try to convert a string to DWord (cardinal). TryStrToDWord will try to convert the string S to a DWord value. It returns True if the conversion was successful, and in that case returns the value in D.
function TryStrToDWord(const s: string; Out D : DWord): boolean;

/// Try to convert a string to a QWord value, and report on success.
function TryStrToQWord(const s: string; Out Q : QWord): boolean;

/// Try to convert a string to an unsigned 64-bit integer, and report on success.
function TryStrToUInt64(const s: string; Out u : UInt64): boolean;

/// Format a string with given arguments. Format replaces all placeholders inFmt with the arguments passed in Args and returns the resulting string. A placeholder looks as follows:
function Format(Const Fmt : Ansistring; const Args: array of const; const FormatSettings: TFormatSettings): Ansistring;

/// Convert a string to a floating-point value. StrToFloat converts the string S to a floating point value. S should contain a valid string representation of a floating point value (either in decimal or scientific notation). The thousandseparator character may however not be used.
function StrToFloat(Const S : String): Extended;

/// Convert a float to a Currency value.
function FloatToCurr(Const Value : Extended): Currency;

/// Try to convert a string to a currency. TryStrToCurr converts the string S to a currency value and returns the value in Value. The function returns True if it was successful, False if not. This is contrary to , which raises an exception when the conversion fails.
function TryStrToCurr(const S: string;Out Value : Currency): Boolean;

/// Format a float according to a certain mask.
function FormatFloat(Const Format : String; Value : Extended): String;

/// Convert a boolean value to a string.
function BoolToStr(B: Boolean;const TrueS,FalseS:string): string;

/// Check whether a certain switch is present on the command-line.
function FindCmdLineSwitch(const Switch: string; const Chars: TSysCharSet; IgnoreCase: Boolean): Boolean;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(const S: unicodestring; mode: TTrimMode): unicodestring;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(const S: unicodestring): unicodestring;

/// Trim whitespace from the beginning of a string. Trim strips blank characters (spaces and control characters) at the beginning of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimLeft(const S: unicodestring): unicodestring;

/// Trim whitespace from the end of a string. Trim strips blank characters (spaces and control characters) at the end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimRight(const S: unicodestring): unicodestring;

/// Return an uppercase version of a string.
function UpperCase(Const S : UnicodeString): UnicodeString;

/// Return a lowercase version of a string. LowerCase returns the lowercase equivalent of S. Ansi characters are not taken into account, only ASCII codes below 127 are converted. It is completely equivalent to the lowercase function of the system unit, and is provided for compatibility only.
function Lowercase(Const S : UnicodeString): UnicodeString;

/// Return uppercase version of a string.
function UnicodeUpperCase(const s : UnicodeString): UnicodeString;

/// Return lowercase version of a string.
function UnicodeLowerCase(const s : UnicodeString): UnicodeString;

/// Compare 2 Unicode strings. UnicodeCompareStr compares 2 Unicode strings S1 and S2 in a case sensitive manner. The result of the function is
function UnicodeCompareStr(const s1, s2 : UnicodeString): PtrInt;

/// Check whether 2 strings are equal.
function UnicodeSameStr(const s1, s2 : UnicodeString): Boolean;

/// Compare 2 strings case insensitively. UnicodeCompareText compares 2 Unicode strings S1 and S2, ignoring case. The result of the function is
function UnicodeCompareText(const s1, s2 : UnicodeString): PtrInt;

/// Check whether 2 strings are the same, ignoring case.
function UnicodeSameText(const s1, s2 : UnicodeString): Boolean;

/// Format Unicode string.
function UnicodeFormat(Const Fmt : UnicodeString; const Args : Array of const): UnicodeString;

/// Format a string with given arguments. Format replaces all placeholders inFmt with the arguments passed in Args and returns the resulting string. A placeholder looks as follows:
function Format(Const Fmt : UnicodeString; const Args : Array of const; Const FormatSettings: TFormatSettings): UnicodeString;

/// Format a string with given arguments. Format replaces all placeholders inFmt with the arguments passed in Args and returns the resulting string. A placeholder looks as follows:
function Format(Const Fmt : UnicodeString; const Args : Array of const): UnicodeString;

/// Format a Unicode string with given arguments and store the result in a unicodebuffer.
function UnicodeFormatBuf(Var Buffer; BufLen : Cardinal; Const Fmt ; fmtLen : Cardinal; Const Args : Array of const; Const FormatSettings: TFormatSettings): Cardinal;

/// Format a Unicode string with given arguments and store the result in a unicodebuffer.
function UnicodeFormatBuf(Var Buffer; BufLen : Cardinal; Const Fmt; fmtLen : Cardinal; Const Args : Array of const): Cardinal;

/// Format a string with given arguments, procedural version.
procedure UnicodeFmtStr(Var Res: UnicodeString; Const Fmt : UnicodeString; Const args: Array of const; Const FormatSettings: TFormatSettings);

/// Format a string with given arguments, procedural version.
procedure UnicodeFmtStr(Var Res: UnicodeString; Const Fmt : UnicodeString; Const args: Array of const);

/// Move a null-terminated string to new location.
function StrMove(dest,source : PWideChar;l : SizeInt): PWideChar;

/// Copy a limited number of characters from an ansistring to a null-terminated string.
function StrPLCopy(Dest: PWideChar; const Source: UnicodeString; MaxLen: SizeUInt): PWideChar;

/// Copy an ansistring to a null-terminated string. StrPCopy Converts the Ansistring in Source to a Null-terminated string, and copies it to Dest. Dest needs enough room to contain the string Source, i.e. Length(Source)+1 bytes.
function StrPCopy(Dest: PWideChar; const Source: UnicodeString): PWideChar;

/// Find first occurrence of a character in a null-terminated string.
function StrScan(P: PWideChar; C: WideChar): PWideChar;

/// Convert a null-terminated string to an ansistring. Converts a null terminated string in Str to an Ansitring, and returns this string. This string is NOT truncated at 255 characters as is the system unit's version.
function StrPas(Str: PWideChar): UnicodeString;

/// Copy a null-terminated string, return a pointer to the end.
function strecopy(dest,source : pwidechar): pwidechar;

/// Return a pointer to the end of a null-terminated string.
function strend(p : pwidechar): pwidechar;

/// Concatenate 2 null-terminated strings.
function strcat(dest,source : pwidechar): pwidechar;

/// Compare 2 null-terminated strings, case sensitive. Compares the null-terminated strings S1 and S2. The result is
function strcomp(str1,str2 : pwidechar): SizeInt;

/// Compare limited number of characters of 2 null-terminated strings. Compares maximum L characters of the null-terminated strings S1 and S2. The result is
function strlcomp(str1,str2 : pwidechar;l : SizeInt): SizeInt;

/// Compare 2 null-terminated strings, case insensitive. Compares the null-terminated strings S1 and S2, ignoring case. The result is
function stricomp(str1,str2 : pwidechar): SizeInt;

/// Concatenate 2 null-terminated strings, with length boundary.
function strlcat(dest,source : pwidechar;l : SizeInt): pwidechar;

/// Find last occurrence of a character in a null-terminated string. Returns a pointer to the last occurrence of the character C in the null-terminated string P. If C does not occur, returns Nil.
function strrscan(p : pwidechar;c : widechar): pwidechar;

/// Convert null-terminated string to all-lowercase.
function strlower(p : pwidechar): pwidechar;

/// Convert null-terminated string to all-uppercase. Converts P to an all-uppercase string. Returns P.
function strupper(p : pwidechar): pwidechar;

/// Compare limited number of characters in 2 null-terminated strings, ignoring case. Compares maximum L characters of the null-terminated strings S1 and S2, ignoring case. The result is
function strlicomp(str1,str2 : pwidechar;l : SizeInt): SizeInt;

/// Find position of one null-terminated substring in another.
function strpos(str1,str2 : pwidechar): pwidechar;

/// Allocate room for new null-terminated string.
function strnew(p : pwidechar): pwidechar;

/// Allocate a null-terminated widestring on the heap. WideStrAlloc reserves memory on the heap for a widestring with length Len, (terminating #0#0 included), and returns a pointer to it.
function WideStrAlloc(Size: cardinal): PWideChar;

/// Return the size of a null-terminated string allocated on the heap.
function StrBufSize(str: pwidechar): cardinal;

/// Dispose of a null-terminated string on the heap. StrDispose frees any memory allocated for Str. This function will only function correctly if Str has been allocated on the heap, for example using StrAlloc or StrNew from the SysUtils unit.
procedure StrDispose(str: pwidechar);

/// Return the bytes of a string in a TBytes array.
function BytesOf(const Val: UnicodeString): TBytes;

/// Return the bytes of a string in a TBytes array.
function BytesOf(const Val: WideChar): TBytes;

/// Create a Unicode string from an array of bytes. StringOf converts an array of bytes (Bytes) to a Unicode string. It interprets the bytes as a single-byte string, using the default codepage.
function StringOf(const Bytes: TBytes): UnicodeString;

/// Returns the contents of a widestring as an array of bytes.
function WideBytesOf(const Value: UnicodeString): TBytes;

/// Create Unicode string from array of bytes. WideStringOf converts an array of bytes (Bytes) to a Unicode string. It considers each pair of bytes in the array as a single wide char. The array should have an even length. If the length is uneven, the last byte will be ignored.
function WideStringOf(const Value: TBytes): UnicodeString;

/// Length (in bytes) of a unicodestring.
function ByteLength(const S: UnicodeString): SizeInt;

/// Replace one occurrence of a string with another.
function UnicodeStringReplace(const S, OldPattern, NewPattern: Unicodestring; Flags: TReplaceFlags): Unicodestring;

/// Replace occurrences of one substring with another in a string.
function StringReplace(const S : UnicodeString; OldPattern, NewPattern: WideChar; Flags: TReplaceFlags): Unicodestring;

/// Replace one occurrence of a string with another.
function UnicodeStringReplace(const S, OldPattern, NewPattern: UnicodeString; Flags: TReplaceFlags; Out aCount : SizeInt): UnicodeString;

/// Replace one occurrence of a string with another.
function UnicodeStringReplace(const S, OldPattern, NewPattern: UnicodeString; Flags: TReplaceFlags; Out aCount : Integer): UnicodeString;

/// Replace occurrences of one substring with another in a string.
function StringReplace(const S, OldPattern, NewPattern: UnicodeString; Flags: TReplaceFlags): UnicodeString;

/// Replace occurrences of one substring with another in a string.
function StringReplace(const S, OldPattern, NewPattern: UnicodeString; Flags: TReplaceFlags; Out aCount : Integer): UnicodeString;

/// Replace occurrences of one substring with another in a string.
function StringReplace(const S, OldPattern, NewPattern: UnicodeString; Flags: TReplaceFlags; Out aCount : SizeInt): UnicodeString;

/// Return an uppercase version of a string.
function UpperCase(const s: UnicodeString): UnicodeString;

/// Return a lowercase version of a string. LowerCase returns the lowercase equivalent of S. Ansi characters are not taken into account, only ASCII codes below 127 are converted. It is completely equivalent to the lowercase function of the system unit, and is provided for compatibility only.
function LowerCase(const s: UnicodeString): UnicodeString;

/// Format a Unicode string with given arguments and store the result in a unicodebuffer.
function UnicodeFormatBuf(Var Buffer; BufLen : Cardinal; Const Fmt; fmtLen : Cardinal; Const Args : Array of const; Const FormatSettings: TFormatSettings): Cardinal;

/// Read/Write synchronizing object. TSimpleRWSync implements a simple read/write locking mechanism. It controls access to an object: only a single thread is allowed access to an object for either read or write operations.
procedure TSimpleRWSync();

/// Standard implementation of a IReadWriteSync interface.
procedure TMultiReadExclusiveWriteSynchronizer();

/// Get tick count (32-bit, deprecated).
function GetTickCount(): LongWord;

/// Get tick count (64-bit).
function GetTickCount64(): QWord;

/// Current Exception object.
function ExceptObject(): TObject;

/// Current exception address.
function ExceptAddr(): CodePointer;

/// Number of frames included in an exception backtrace.
function ExceptFrameCount(): Longint;

/// Return the current exception stack frames.
function ExceptFrames(): PCodePointer;

/// Return a message describing the exception. ExceptionErrorMessage creates a string that describes the exception object ExceptObject at address ExceptAddr. It can be used to display exception messages. The string will be stored in the memory pointed to by Buffer, and will at most have Size characters.
function ExceptionErrorMessage(ExceptObject: TObject; ExceptAddr: Pointer; Buffer: PAnsiChar; Size: Integer): Integer;

/// Show the current exception to the user.
procedure ShowException(ExceptObject: TObject; ExceptAddr: Pointer);

/// Abort program execution.
procedure Abort();

/// Raise an EOutOfMemory exception.
procedure OutOfMemoryError();

/// Sound the system bell.
procedure Beep();

/// Format a system error message.
function SysErrorMessage(ErrorCode: Integer): String;

/// Create a new GUID. CreateGUID can be called to create a new GUID (Globally Unique Identifier) value. The function returns the new GUID value in GUID and returns zero in case the GUID was created successfully. If no GUID was created, a nonzero error code is returned.
function CreateGUID(out GUID : TGUID): Integer;

/// Add a procedure to the exit chain.
procedure AddTerminateProc(TermProc: TTerminateProc);

/// Call the exit chain procedures.
function CallTerminateProcs(): Boolean;

/// Free object if needed, and set object reference to Nil.
procedure FreeAndNil(var obj);

/// Free object if needed, and set object reference to Nil.
procedure FreeAndNil(constref obj : TObject);

/// Free the heap memory pointed to by a pointer and set pointer to nil.
procedure FreeMemAndNil(var p);

/// Return the name of the current module. GetModuleName returns the name of the current module. On windows, this is the name of the executable when executed in an executable, or the name of the library when executed in a library.
function GetModuleName(Module: HMODULE): string;

/// Free object if needed, and set object reference to Nil.
procedure FreeAndNil(constref obj: TObject);

/// Base class of all exceptions.
procedure Exception();

/// Heap memory error.
procedure EHeapMemoryError();

/// Is the character code the lead character of a multi-byte character.
function IsLeadChar(Ch: WideChar): Boolean;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(const S: widestring; mode: TTrimMode): widestring;

/// Trim whitespace from the ends of a string. Trim strips blank characters (spaces and control characters) at the beginning and end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function Trim(const S: widestring): widestring;

/// Trim whitespace from the beginning of a string. Trim strips blank characters (spaces and control characters) at the beginning of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimLeft(const S: widestring): widestring;

/// Trim whitespace from the end of a string. Trim strips blank characters (spaces and control characters) at the end of S and returns the resulting string. All characters with ordinal values less than or equal to 32 (a space) are stripped.
function TrimRight(const S: widestring): widestring;

/// Change a widestring to all-uppercase. WideUpperCase converts the string S to uppercase characters and returns the resulting string. It takes into account the operating system language settings when doing this, so special characters are converted correctly as well.
function WideUpperCase(const s : WideString): WideString;

/// Change a widestring to all-lowercase. WideLowerCase converts the string S to lowercase characters and returns the resulting string. It takes into account the operating system language settings when doing this, so special characters are converted correctly as well.
function WideLowerCase(const s : WideString): WideString;

/// Compare two widestrings (case sensitive). WideCompareStr compares two widestrings and returns the following result:
function WideCompareStr(const s1, s2 : WideString): PtrInt;

/// Check whether two widestrings are the same (case sensitive).
function WideSameStr(const s1, s2 : WideString): Boolean;

/// Compare two widestrings (ignoring case). WideCompareStr compares two widestrings and returns the following result:
function WideCompareText(const s1, s2 : WideString): PtrInt;

/// Check whether two widestrings are the same (ignoring case).
function WideSameText(const s1, s2 : WideString): Boolean;

/// Format a wide string. WideFormat does the same as but accepts as a formatting string a WideString. The resulting string is also a WideString.
function WideFormat(Const Fmt : WideString; const Args : Array of const): WideString;

/// Format widestring in a buffer.
function WideFormatBuf(Var Buffer; BufLen : Cardinal; Const Fmt; fmtLen : Cardinal; Const Args : Array of const; Const FormatSettings: TFormatSettings): Cardinal;

/// Format widestring in a buffer.
function WideFormatBuf(Var Buffer; BufLen : Cardinal; Const Fmt; fmtLen : Cardinal; Const Args : Array of const): Cardinal;

/// Widestring format.
procedure WideFmtStr(Var Res: WideString; Const Fmt : WideString; Const args: Array of const; Const FormatSettings: TFormatSettings);

/// Widestring format.
procedure WideFmtStr(Var Res: WideString; Const Fmt : WideString; Const args: Array of const);

/// Copy a null-terminated string.
function StrCopy(Dest, Source: PWideChar): PWideChar;

/// Copy a null-terminated string, limited in length.
function StrLCopy(Dest,Source: PWideChar; MaxLen: SizeInt): PWideChar;

/// Check whether a char is in a set of characters. CharInSet returns True if Ch matches one of the characters in CSet, it returns False otherwise. It is equivalent to
function CharInSet(Ch:WideChar;Const CSet : TSysCharSet): Boolean;

/// Replace occurrences of one substring with another in a widestring.
function WideStringReplace(const S, OldPattern, NewPattern: Widestring; Flags: TReplaceFlags): Widestring;

/// Replace occurrences of one substring with another in a widestring.
function WideStringReplace(const S, OldPattern, NewPattern: WideString; Flags: TReplaceFlags; Out aCount : SizeInt): WideString;

/// Replace occurrences of one substring with another in a widestring.
function WideStringReplace(const S, OldPattern, NewPattern: WideString; Flags: TReplaceFlags; Out aCount : Integer): WideString;

/// Length of a null-terminated string.
function StrLen(p: pwidechar): sizeint;
