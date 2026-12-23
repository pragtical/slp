/// Returns True if the specified directory name exists. The specified name may include a trailing backslash.
function DirExists(const Name: String): Boolean;

/// Returns True if the specified file exists.
function FileExists(const Name: String): Boolean;

/// Returns True if the specified directory or file name exists. The specified name may include a trailing backslash.
function FileOrDirExists(const Name: String): Boolean;

/// Sets Size to the size of the specified file in bytes. Returns True if the file size was set successfully and False otherwise. Only supports file sizes smaller than 2 GB. To get all 64 bits of the file size, use FileSize64 instead.
function FileSize(const Name: String; var Size: Integer): Boolean;

/// Sets Size to the size of the specified file in bytes. Returns True if the file size was set successfully and False otherwise.
function FileSize64(const Name: String; var Size: Int64): Boolean;

/// Returns the number of free and total bytes or megabytes on a drive. Path specifies a directory on the drive or UNC share to check; it can be either the root (e.g. C:\ ) or an existing subdirectory. The setting of the InMegabytes parameter determines whether it returns figures in bytes or in megabytes (2^20), rounded down. Returns True if successful, False otherwise.
function GetSpaceOnDisk(const Path: String; const InMegabytes: Boolean; var Free, Total: Cardinal): Boolean;

/// Returns the number of free and total bytes on a drive. Path specifies a directory on the drive or UNC share to check; it can be either the root (e.g. C:\ ) or an existing subdirectory. Returns True if successful, False otherwise.
function GetSpaceOnDisk64(const Path: String; var Free, Total: Int64): Boolean;

/// Searches through the directories passed in DirList for a file named Name . DirList should be directory names separated by semicolons. If FileSearch locates a file matching Name , it returns a string containing a fully-qualified path name for that file. If no matching file exists, FileSearch returns an empty string.
function FileSearch(const Name, DirList: String): String;

/// Retrieves information about the first file matching the wildcard specified by FileName . Returns True if successful. TFindRec is defined as: TFindRec = record Name: String; // name of the found file (no path) Attributes: LongWord; // file attributes SizeHigh: LongWord; // size of the file, upper 32 bits SizeLow: LongWord; // size of the file, lower 32 bits CreationTime: TFileTime; // time file was created LastAccessTime: TFileTime; // time file was last accessed LastWriteTime: TFileTime; // time file was last modified AlternateName: String; // file's short name (empty if none) FindHandle: THandle; // used internally end ; TFileTime is defined as: TFileTime = record dwLowDateTime: DWORD; dwHighDateTime: DWORD; end ; Valid file attributes are: FILE_ATTRIBUTE_READONLY FILE_ATTRIBUTE_HIDDEN FILE_ATTRIBUTE_SYSTEM FILE_ATTRIBUTE_DIRECTORY FILE_ATTRIBUTE_ARCHIVE FILE_ATTRIBUTE_DEVICE FILE_ATTRIBUTE_NORMAL FILE_ATTRIBUTE_TEMPORARY FILE_ATTRIBUTE_SPARSE_FILE FILE_ATTRIBUTE_REPARSE_POINT FILE_ATTRIBUTE_COMPRESSED FILE_ATTRIBUTE_OFFLINE FILE_ATTRIBUTE_NOT_CONTENT_INDEXED FILE_ATTRIBUTE_ENCRYPTED
function FindFirst(const FileName: String; var FindRec: TFindRec): Boolean;

/// Retrieves information about the next matching file after a call to FindFirst . Returns True if successful. For an example, see the documentation for FindFirst .
function FindNext(var FindRec: TFindRec): Boolean;

/// Ends a find sequence, and frees the resources associated with it. You should always call this when FindFirst returns True .
procedure FindClose(var FindRec: TFindRec);

/// Returns a string containing the name of the current directory.
function GetCurrentDir(): String;

/// Sets the current directory. The return value is True if the current directory was successfully changed, or False if an error occurred.
function SetCurrentDir(const Dir: String): Boolean;

/// Returns fully qualified path of the Windows directory. Only includes a trailing backslash if the Windows directory is the root directory.
function GetWinDir(): String;

/// Returns fully qualified path of the Windows System directory. Only includes a trailing backslash if the Windows System directory is the root directory.
function GetSystemDir(): String;

/// 64-bit Windows only: returns fully qualified path of the SysWOW64 directory. This is the actual directory in which 32-bit system files reside. An empty string is returned if this function is called on 32-bit Windows, or if for some reason it fails to retrieve the path on 64-bit Windows (unlikely).
function GetSysWow64Dir(): String;

/// Returns the special Sysnative alias, without trailing backslash. An empty string is returned if there is no Sysnative alias. The Sysnative alias is not accessible to 64-bit installers or any other 64-bit applications, so use its value only to, for example, pass it to a 32-bit application.
function GetSysNativeDir(): String;

/// Returns fully qualified path of the temporary directory, with trailing backslash. Uses the Win32 function GetTempPath2 if available, and GetTempPath otherwise.
function GetTempDir(): String;

/// Gets the path of the specified shell folder. Folder specifies the value of a CSIDL constant (a complete list of which can be found in ShlObj.h ). If Create is True , the folder will be created if it does not exist. On failure, an empty string is returned.
function GetShellFolderByCSIDL(const Folder: Integer; const Create: Boolean): String;

/// Returns the short version of the specified long filename. If the short version of the long filename is not found, the long filename is returned.
function GetShortName(const LongName: String): String;

/// Generates a unique filename for a file in the specified path with the specified extension.
function GenerateUniqueName(Path: String; const Extension: String): String;

/// Returns True if the specified file is protected by Windows File Protection (and therefore can't be replaced).
function IsProtectedSystemFile(const Filename: String): Boolean;

/// Calls ApplyPathRedirRules function with the current process as the target process.
function ApplyPathRedirRulesForCurrentProcess(const Path64Bit: Boolean; const Path: String): String;

/// Applies system path redirection to the specified path and returns the rewritten path. Path64Bit specifies the current bitness of Path — True for 64-bit, or False for 32-bit. TargetProcess specifies the bitness of the process where the rewritten path will ultimately be accessed. In the System Path Redirection topic's table, these are the "entry bitness" and "target process bitness", respectively. Before rewriting, the path is expanded using ExpandFileName and converted to an extended-length path (also known as a super path). Path expansion and conversion to extended-length path always occurs, even if nothing is rewritten.
function ApplyPathRedirRules(const Path64Bit: Boolean; const Path: String; const TargetProcess: TPathRedirTargetProcess): String;

/// Function removed in 7.0.
function EnableFsRedirection(const Enable: Boolean): Boolean;
