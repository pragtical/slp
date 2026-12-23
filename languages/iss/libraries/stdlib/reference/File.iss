/// Executes the specified executable or batch file, using the same credentials as Setup/Uninstall. The Wait parameter specifies whether the function should return immediately or wait until the launched process has terminated or is idle. Returns True if the specified file was executed successfully, False otherwise. If True is returned and Wait is ewWaitUntilTerminated then ResultCode returns the exit code of the process. If False is returned then ResultCode specifies the error that occurred. Use SysErrorMessage (ResultCode) to get a description of the error.
function Exec(const Filename, Params, WorkingDir: String; const ShowCmd: Integer; const Wait: TExecWait; var ResultCode: Integer): Boolean;

/// Executes the specified executable or batch file, using the (normally non-elevated) credentials of the user that started Setup initially. See Exec and the [Run] section flag runasoriginaluser for more information.
function ExecAsOriginalUser(const Filename, Params, WorkingDir: String; const ShowCmd: Integer; const Wait: TExecWait; var ResultCode: Integer): Boolean;

/// Opens the specified file or performs another action specified by Verb , using the same credentials as Setup/Uninstall. The filename can be an executable file, a document file, a folder, or a URL. Verb may be an empty string, in which case the default verb for the file type is used (usually 'open' ). The Wait parameter specifies whether the function should return immediately or wait until the launched process has terminated or is idle. Returns True if the specified file was opened successfully, False otherwise. If False is returned then ErrorCode specifies the error that occurred. Use SysErrorMessage (ErrorCode) to get a description of the error.
function ShellExec(const Verb, Filename, Params, WorkingDir: String; const ShowCmd: Integer; const Wait: TExecWait; var ErrorCode: Integer): Boolean;

/// Opens the specified file or performs another action specified by Verb , using the (normally non-elevated) credentials of the user that started Setup initially. See ShellExec and the [Run] section flag runasoriginaluser for more information.
function ShellExecAsOriginalUser(const Verb, Filename, Params, WorkingDir: String; const ShowCmd: Integer; const Wait: TExecWait; var ErrorCode: Integer): Boolean;

/// Use this function instead of Exec to launch an executable located in the 64-bit System directory from a 32-bit installer. This function avoids the problem that Exec in a 32-bit installer can only launch such an executable using the Sysnative alias, while that alias is not available to 64-bit applications. To achieve this, the function temporarily disables WOW64 file system redirection.
function ExecWithNativeSysDir(const Filename, Params, WorkingDir: String; const ShowCmd: Integer; const Wait: TExecWait; var ResultCode: Integer): Boolean;

/// Extracts the specified file from the [Files] section to a temporary directory. To find the location of the temporary directory, use ExpandConstant ('{tmp}') . The extracted files are automatically deleted when Setup exits. An exception will be raised if the file wasn't extracted successfully, if the file wasn't found, or if the file was found but couldn't be processed because of its MinVersion and/or OnlyBelowVersion parameters.
procedure ExtractTemporaryFile(const FileName: String);

/// Extracts the files matching the wildcard specified by Pattern from the [Files] section to a temporary directory. Returns the number of extracted files. To find the location of the temporary directory, use ExpandConstant ('{tmp}') . The extracted files are automatically deleted when Setup exits. An exception will be raised if any matched file cannot be extracted, no files were found, or if files were found but none could be processed because of their MinVersion and/or OnlyBelowVersion parameters.
function ExtractTemporaryFiles(const Pattern: String): Integer;

/// Downloads the file from the specified URL to a temporary directory using the specified name. To find the location of the temporary directory, use ExpandConstant ('{tmp}') . If RequiredSHA256OfFile is set it will compare this to the SHA-256 of the downloaded file and raise an exception if the hashes don't match. An exception will be raised if there was an error. Otherwise, returns the number of bytes downloaded. Returns 0 if RequiredSHA256OfFile is set and the file was already downloaded. Supports HTTPS (but not expired or self-signed certificates) and HTTP. Redirects are automatically followed and proxy settings are automatically used. Safe to use from services. For basic authentication use SetDownloadCredentials . Set OnDownloadProgress to a function to be informed of progress, or nil otherwise.
function DownloadTemporaryFile(const Url, BaseName, RequiredSHA256OfFile: String; const OnDownloadProgress: TOnDownloadProgress): Int64;

/// Like DownloadTemporaryFile , but downloads an .issig signature file first from the specified second URL and uses it to verify the main file downloaded from the first URL. If the second URL is an empty string, Setup will instead append .issig (without quotes) to the path portion of the first URL. It will then use the result as the URL to download the .issig signature file from. Verification uses the specified allowed keys, looked up using [ISSigKeys] section parameter RuntimeID . To allow all keys set AllowedKeysRuntimeIDs to nil . An exception will be raised if there was an error. Otherwise, returns the number of bytes downloaded for the main file from the first URL. Returns 0 if the main file was already downloaded and still verified.
function DownloadTemporaryFileWithISSigVerify(const Url, ISSigUrl, BaseName: String; const AllowedKeysRuntimeIDs: TStringList; const OnDownloadProgress: TOnDownloadProgress): Int64;

/// Sets the basic authentication username and password for all following downloads done by DownloadTemporaryFile , DownloadTemporaryFileWithISSigVerify , DownloadTemporaryFileSize , and DownloadTemporaryFileDate . Specify an empty username or password to unset the username or password.
procedure SetDownloadCredentials(const User, Pass: String);

/// Returns the size of the file from the specified URL, without downloading the file. If the server does not provide the size, -1 will be returned. An exception will be raised if there was an error. See DownloadTemporaryFile for other considerations.
function DownloadTemporaryFileSize(const Url: String): Int64;

/// Returns the last modified date of the file from the specified URL, without downloading the file. If the server does not provide the last modified file date, '' will be returned. An exception will be raised if there was an error. See DownloadTemporaryFile for other considerations.
function DownloadTemporaryFileDate(const Url: String): String;

/// Extracts the specified archive to the specified directory, with or without preserving full path names. An exception will be raised if there was an error. The supported archive formats, beyond .7z , and the support for password-protected and multi-volume archives, depend on the ArchiveExtraction [Setup] section directive. To allow the extraction of archives with custom extensions, such as self-extracting archives, call MapArchiveExtensions . Set OnExtractionProgress to a function to be informed of progress, or nil otherwise.
procedure ExtractArchive(const ArchiveFileName, DestDir, Password: String; const FullPaths: Boolean; const OnExtractionProgress: TOnExtractionProgress);

/// Allows files with a specified destination extension, such as .exe , to be treated as if they have a different source extension, such as .7z , for extraction purposes. An exception will be raised if there was an error.
procedure MapArchiveExtensions(const DestExt, SourceExt: String);

/// Returns the MD5 sum of the specified file, as a string. An exception will be raised upon failure.
function GetMD5OfFile(const Filename: String): String;

/// Returns the SHA-1 hash of the specified file, as a string. An exception will be raised upon failure.
function GetSHA1OfFile(const Filename: String): String;

/// Returns the SHA-256 hash of the specified file, as a string. An exception will be raised upon failure.
function GetSHA256OfFile(const Filename: String): String;

/// Verifies the signature of the specified file using the specified allowed keys, looked up using [ISSigKeys] section parameter RuntimeID . To allow all keys set AllowedKeysRuntimeIDs to nil . An exception will be raised upon failure. If VerifyFilename is set to False the verification allows signatures for a different filename. It is recommended that you only set it to False if you don't know the name the file had when the signature was created. The size and hash of the file must always match. Returns a stream for the still open file if KeepOpen is set to True , nil otherwise. The returned stream is at position 0. It is recommended that you always set it to True if you plan to use the file for anything after verification. Otherwise, you risk creating a Time-Of-Check to Time-Of-Use (TOCTOU) problem.
function ISSigVerify(const AllowedKeysRuntimeIDs: TStringList; const Filename: String; const VerifyFilename: Boolean; const KeepOpen: Boolean): TFileStream;

/// Attempts to change the name of the file or directory specified by OldName to NewName . If the operation succeeds, RenameFile returns True . If it cannot rename the file (for example, if a file called NewName already exists), it returns False .
function RenameFile(const OldName, NewName: String): Boolean;

/// Copies ExistingFile to NewFile , preserving time stamp and file attributes. If FailIfExists is True it will fail if NewFile already exists, otherwise it will overwrite it. Returns True if successful, False otherwise. Files copied using CopyFile are not automatically uninstalled. Consider using a [Files] entry with the external flag set instead.
function CopyFile(const ExistingFile, NewFile: String; const FailIfExists: Boolean): Boolean;

/// Erases the file named by FileName from the disk. If the file cannot be deleted or does not exist, the function returns False .
function DeleteFile(const FileName: String): Boolean;

/// Attempts to delete Filename up to Tries times, retrying if the file is in use. It delays 250 msec between tries.
procedure DelayDeleteFile(const Filename: String; const Tries: Integer);

/// Changes the NTFS compression state of a file or directory. Returns True if successful, False otherwise.
function SetNTFSCompression(const FileOrDir: String; Compress: Boolean): Boolean;

/// Loads the specified binary or non Unicode text file into the specified string. Returns True if successful, False otherwise.
function LoadStringFromFile(const FileName: String; var S: AnsiString): Boolean;

/// Loads the specified binary or non Unicode text file into the specified string, even if the file is already opened for writing by another program. Returns True if successful, False otherwise.
function LoadStringFromLockedFile(const FileName: String; var S: AnsiString): Boolean;

/// Loads the specified text file into the specified string array. UTF-8 encoded files with or without a BOM are also supported. Returns True if successful, False otherwise.
function LoadStringsFromFile(const FileName: String; var S: TArrayOfString): Boolean;

/// Loads the specified text file into the specified string array, even if the file is already opened for writing by another program. UTF-8 encoded files with or without a BOM are also supported. Returns True if successful, False otherwise.
function LoadStringsFromLockedFile(const FileName: String; var S: TArrayOfString): Boolean;

/// Saves the specified string to the specified file. If Append is True and the specified file already exists, it will be appended to instead of overwritten. Returns True if successful, False otherwise.
function SaveStringToFile(const FileName: String; const S: AnsiString; const Append: Boolean): Boolean;

/// Saves the specified string array to the specified file with ASCII encoding. If Append is True and the specified file already exists, it will be appended to instead of overwritten. Returns True if successful, False otherwise.
function SaveStringsToFile(const FileName: String; const S: TArrayOfString; const Append: Boolean): Boolean;

/// Saves the specified string array to the specified file with UTF-8 encoding with a BOM. If Append is True and the specified file already exists, it will be appended to instead of overwritten. Returns True if successful, False otherwise.
function SaveStringsToUTF8File(const FileName: String; const S: TArrayOfString; const Append: Boolean): Boolean;

/// Saves the specified string array to the specified file with UTF-8 encoding without a BOM. If Append is True and the specified file already exists, it will be appended to instead of overwritten. Returns True if successful, False otherwise.
function SaveStringsToUTF8FileWithoutBOM(const FileName: String; const S: TArrayOfString; const Append: Boolean): Boolean;

/// Creates a new directory. The return value is True if a new directory was successfully created, or False if an error occurred.
function CreateDir(const Dir: String): Boolean;

/// Creates all the directories along the specified directory path all at once. If the first directories in the path do exist, but the latter ones don't, ForceDirectories creates just the ones that don't exist. Returns True if successful, False otherwise.
function ForceDirectories(Dir: String): Boolean;

/// Deletes an existing empty directory. The return value is True if the empty directory was successfully deleted, or False if an error occurred.
function RemoveDir(const Dir: String): Boolean;

/// Deletes the specified directory if IsDir is set to True , or files/directories matching a wildcard if IsDir is set to False . Returns True if it was able to successfully remove everything. If DeleteFiles is set to True , files inside the specified directory will be deleted if IsDir is True , or files matching the specified wildcard (including those with hidden, system, and read-only attributes) will be deleted if IsDir is False . If DeleteFiles and DeleteSubdirsAlso are both set to True , subdirectories (and their contents) will be deleted in addition to files.
function DelTree(const Path: String; const IsDir, DeleteFiles, DeleteSubdirsAlso: Boolean): Boolean;

/// Creates a shortcut to a file or folder. Returns the resulting filename of the link, which may differ from Filename if it ended up creating a .pif file instead of a .lnk file. On failure, an exception will be raised. Parameters: Filename Filename of the shortcut file to be created. This should be the full path and must end with .lnk . Description Description of the link. This will be displayed on a supporting OS when the user hovers the mouse over the file or shows the properties. ShortcutTo Target file for the shortcut. This must be the full path to the file. Double quotation marks to surround the path will be added automatically. Parameters Parameters to pass to the target file of the shortcut. Parameters which may include spaces should have double quote marks surrounding them. e.g. ExpandConstant ('"{app}\foo"') WorkingDir Working directory for the target file. This should be set to an absolute directory. IconFilename Path to file to supply the icon. If this is left as the empty string then the system default icon for the target file will be used. IconIndex Zero-based index of the icon. ShowCmd One of the SW_* constants
function CreateShellLink(const Filename, Description, ShortcutTo, Parameters, WorkingDir, IconFilename: String; const IconIndex, ShowCmd: Integer): String;

/// Attempts to unpin the shortcut with the specified filename. Returns True if the shortcut was successfully removed from the list of pinned items and/or the taskbar, or if the shortcut was not pinned at all.
function UnpinShellLink(const Filename: String): Boolean;

/// Registers the DLL/OCX with the specified filename. Raises an exception if not successful. Is64Bit specifies whether the DLL/OCX is 64-bit ( True ) or 32-bit ( False ). Parameter Reserved is ignored, but must be specified anyway.
procedure RegisterServer(const Is64Bit: Boolean; const Filename: String; const Reserved: Boolean);

/// Unregisters the DLL/OCX with the specified filename. Returns True if successful, False otherwise. See RegisterServer for usage details.
function UnregisterServer(const Is64Bit: Boolean; const Filename: String; const Reserved: Boolean): Boolean;

/// Registers the type library with the specified filename. Raises an exception if not successful. Is64Bit specifies whether the type library should be registered in the 64-bit registry view ( True ) or 32-bit registry view ( False ). In Inno Setup ≥7.0, this must match the Setup/Uninstall bitness , so IsCurrentProcess64Bit should be passed.
procedure RegisterTypeLibrary(const Is64Bit: Boolean; const Filename: String);

/// Unregisters the type library with the specified filename. Returns True if successful, False otherwise. See RegisterTypeLibrary for usage details.
function UnregisterTypeLibrary(const Is64Bit: Boolean; const Filename: String): Boolean;

/// Increments or initializes the reference count for the specified file in the following registry key: HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SharedDLLs 64-bit versions of Windows have two separate SharedDLLs keys, one for 64-bit files and one for 32-bit files. If Is64Bit is True , the 64-bit SharedDLLs key will be updated, otherwise the 32-bit SharedDLLs key will be updated. The setting of this parameter should correspond to the bitness of the file; for example, if it is a 32-bit DLL located in the 32-bit System directory, you should specify False . You may also specify Is64BitInstallMode in which case it will use the current install mode to determine which key to open. Pass True in the AlreadyExisted parameter if the file already exists; in this case the initial reference count for the file will be 2 if the value for the file doesn't already exist in the registry. (This behavior is in line with Microsoft's requirements.) An exception will be raised if the registry key cannot be opened for write access.
procedure IncrementSharedCount(const Is64Bit: Boolean; const Filename: String; const AlreadyExisted: Boolean);

/// Decrements the reference count for the specified file in the following registry key: HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\SharedDLLs 64-bit versions of Windows have two separate SharedDLLs keys, one for 64-bit files and one for 32-bit files. If Is64Bit is True , the 64-bit SharedDLLs key will be updated, otherwise the 32-bit SharedDLLs key will be updated. The setting of this parameter should correspond to the bitness of the file; for example, if it is a 32-bit DLL located in the 32-bit System directory, you should specify False . You may also specify Is64BitInstallMode in which case it will use the current install mode to determine which key to open. Returns True if the count reached zero (meaning it's OK to delete the file). Returns False if the new count is greater than zero, or if the value for the file doesn't exist or is in an unrecognizable format. An exception will be raised if the registry key cannot be opened for write access.
function DecrementSharedCount(const Is64Bit: Boolean; const Filename: String): Boolean;

/// Renames TempFile to DestFile the next time Windows is started. If DestFile already existed, it will be overwritten. If DestFile is '' then TempFile will be deleted. An exception will be raised upon failure.
procedure RestartReplace(const TempFile, DestFile: String);

/// Unregisters the font with the specified face and filename.
procedure UnregisterFont(const FontName, FontFilename: String; const PerUserFont: Boolean);

/// Changes the "Close on exit" setting of a .pif file. Returns True if it was able to make the change.
function ModifyPifFile(const Filename: String; const CloseOnExit: Boolean): Boolean;
