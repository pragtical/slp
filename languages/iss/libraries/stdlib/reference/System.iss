/// Returns True if Setup/Uninstall is running with administrative privileges.
function IsAdmin(): Boolean;

/// Returns True if Setup is running in administrative install mode or if Uninstall is running with administrative privileges.
function IsAdminInstallMode(): Boolean;

/// Returns True if the system is running in dark mode.
function IsWinDark(): Boolean;

/// Returns True if Setup or Uninstall runs with a dark style .
function IsDarkInstallMode(): Boolean;

/// Returns True if the user's system is set to a high-contrast theme.
function HighContrastActive(): Boolean;

/// Returns the version number of Windows packed into a single integer. The upper 8 bits specify the major version; the following 8 bits specify the minor version; the lower 16 bits specify the build number. For example, this function will return $0A002800 on Windows 10 Version 1507, which is version 10.0.10240. To retrieve just the major version number, use: GetWindowsVersion shr 24 . To retrieve just the minor version number, use: (GetWindowsVersion shr 16) and $FF . To retrieve just the build number, use: GetWindowsVersion and $FFFF .
function GetWindowsVersion(): Cardinal;

/// Returns extended information about the version of Windows in a record. TWindowsVersion is defined as: TWindowsVersion = record Major: Cardinal; // Major version number Minor: Cardinal; // Minor version number Build: Cardinal; // Build number ServicePackMajor: Cardinal; // Major version number of service pack ServicePackMinor: Cardinal; // Minor version number of service pack NTPlatform: Boolean; // True if an NT-based platform ProductType: Byte; // Product type (see below) SuiteMask: Word; // Product suites installed (see below) end ; The ProductType field can be one of the following values: VER_NT_WORKSTATION VER_NT_DOMAIN_CONTROLLER VER_NT_SERVER It can also be zero if the product type could not be determined (unlikely). VER_NT_WORKSTATION indicates a non-server edition of Windows (e.g. Workstation, Professional, or Home). The SuiteMask field can be a combination of the following values: VER_SUITE_BACKOFFICE VER_SUITE_BLADE VER_SUITE_DATACENTER VER_SUITE_ENTERPRISE VER_SUITE_EMBEDDEDNT VER_SUITE_PERSONAL VER_SUITE_SINGLEUSERTS VER_SUITE_SMALLBUSINESS VER_SUITE_SMALLBUSINESS_RESTRICTED VER_SUITE_TERMINAL VER_SUITE_PERSONAL , for example, is set on Home edition of Windows XP, and VER_SUITE_BLADE is set on the Web edition of Windows Server 2003.
procedure GetWindowsVersionEx(var Version: TWindowsVersion);

/// Returns the version number of Windows in string form. On Windows 2000, for example, this function will return '5.00.2195' .
function GetWindowsVersionString(): String;

/// Returns True if the system is running a 64-bit version of Windows. If False is returned, you cannot use any of Inno Setup's 64-bit-only features. Another way to describe this function is: Returns True if the system matches architecture identifier win64 . Do not use this function to detect 64-bit install mode , use Is64BitInstallMode instead.
function IsWin64(): Boolean;

/// Returns True if Setup or Uninstall is running in 64-bit install mode , or False if it is running in 32-bit install mode .
function Is64BitInstallMode(): Boolean;

/// Returns the architecture of the system's Windows installation. TSetupProcessorArchitecture is an enumerated type, defined as: TSetupProcessorArchitecture = (paUnknown, paX86, paX64, paArm32, paArm64);
function ProcessorArchitecture(): TSetupProcessorArchitecture;

/// Returns True if the system matches architecture identifier arm32compatible .
function IsArm32Compatible(): Boolean;

/// Returns True if the system matches architecture identifier arm64 .
function IsArm64(): Boolean;

/// Returns True if the system matches architecture identifier x64compatible .
function IsX64Compatible(): Boolean;

/// Returns True if the system matches architecture identifier x64os . Before Inno Setup 6.3, IsX64OS was named IsX64 . The compiler still accepts IsX64 as an alias for IsX64OS , but will emit a deprecation warning when used.
function IsX64OS(): Boolean;

/// Returns True if the system matches architecture identifier x86compatible .
function IsX86Compatible(): Boolean;

/// Returns True if the system matches architecture identifier x86os . Before Inno Setup 6.3, IsX86OS was named IsX86 . The compiler still accepts IsX86 as an alias for IsX86OS .
function IsX86OS(): Boolean;

/// Returns True if Setup is built as a 64-bit x64 application, as specified by SetupArchitecture .
function IsCurrentProcess64Bit(): Boolean;

/// This function is deprecated. Returns True if an entry with the specified MinVersion and OnlyBelowVersion parameters should be installed. If an invalid version string is passed, an exception will be raised. This function is provided for backward compatibility only, and may be removed in a future release. New scripts should use GetWindowsVersion or GetWindowsVersionEx instead.
function InstallOnThisVersion(const MinVersion, OnlyBelowVersion: String): Boolean;

/// Returns True if the .NET Framework with the specified MinVersion and MinServicePack parameters is installed. TDotNetVersion is defined as: TDotNetVersion = (net11, net20, net30, net35, net4Client, net4Full, net45, net451, net452, net46, net461, net462, net47, net471, net472, net48, net481);
function IsDotNetInstalled(const MinVersion: TDotNetVersion; const MinServicePack: Cardinal): Boolean;

/// Returns True if a .NET (formerly .NET Core) shared runtime with the specified name, for example Microsoft.NETCore.App , Microsoft.AspNetCore.App , or Microsoft.WindowsDesktop.App , is installed for the specified architecture with the same major version as PackedMinVersion and a version greater than or equal to PackedMinVersion . A newer major version doesn't count because applications don't roll forward to it by default. PackedMinVersion is a packed version, as returned by PackVersionComponents . Architecture must be paX86 , paX64 , or paArm64 . If it isn't, or if the user's system doesn't support the specified architecture, the function returns False . Prerelease runtimes and version directories without the runtime's .deps.json file are ignored. Only the global installation is checked, so private installations and environment variables such as DOTNET_ROOT are ignored. An exception will be raised if an error occurs.
function IsDotNetRuntimeInstalled(const Runtime: String; const PackedMinVersion: Int64; const Architecture: TSetupProcessorArchitecture): Boolean;

/// Returns True if a MSI product with the specified UpgradeCode and PackedMinVersion is installed. If there are multiple products installed with the specified UpgradeCode only the version of the first product returned by the system is checked. An exception will be raised if an error occurs.
function IsMsiProductInstalled(const UpgradeCode: String; const PackedMinVersion: Int64): Boolean;

/// Gets the value of the specified environment variable.
function GetEnv(const EnvVar: String): String;

/// Retrieves the name of the user currently logged onto the system.
function GetUserNameString(): String;

/// Retrieves the name of the computer the Setup or Uninstall program is running on (as returned by the Windows GetComputerName function).
function GetComputerNameString(): String;

/// Returns the language identifier ( LANGID ) of the current user's UI language, which is either the language of Windows itself, or in the case of a MUI edition of Windows, the user interface language chosen in Control Panel's Regional Options. Returns 0 if the function fails (unlikely).
function GetUILanguage(): Integer;

/// Returns True if a font with the specified face name is installed on the system.
function FontExists(const FaceName: String): Boolean;

/// Retrieves a handle to the top-level window whose class name matches the specified string. This function does not search child windows, and does not perform a case-sensitive search. Returns 0 if no window is found.
function FindWindowByClassName(const ClassName: String): HWND;

/// Retrieves a handle to the top-level window whose window name matches the specified string. This function does not search child windows, and does not perform a case-sensitive search. Returns 0 if no window is found.
function FindWindowByWindowName(const WindowName: String): HWND;

/// Sends the specified message to the specified window. Does not return until the window procedure has processed the message.
function SendMessage(const Wnd: HWND; const Msg: Cardinal; const WParam: WPARAM; const LParam: LPARAM): LRESULT;

/// Posts the specified message to the specified window, returning immediately. Returns True if successful.
function PostMessage(const Wnd: HWND; const Msg: Cardinal; const WParam: WPARAM; const LParam: LPARAM): Boolean;

/// Sends the specified message to the specified window without waiting for the message to be processed by the destination window procedure. Returns True if successful.
function SendNotifyMessage(const Wnd: HWND; const Msg: Cardinal; const WParam: WPARAM; const LParam: LPARAM): Boolean;

/// The RegisterWindowMessage function defines a new window message that is guaranteed to be unique throughout the system. The returned message value can be used when calling the SendBroadcastMessage or PostBroadcastMessage function.
function RegisterWindowMessage(const Name: String): Cardinal;

/// Sends the specified message to top-level windows in the system. Does not return until all window procedures have processed the message. The specified message must be unique. Use RegisterWindowMessage to get such a message.
function SendBroadcastMessage(const Msg: Cardinal; const WParam: WPARAM; const LParam: LPARAM): LRESULT;

/// Posts the specified message to top-level windows in the system, returning immediately. The specified message must be unique. Use RegisterWindowMessage to get such a message.
function PostBroadcastMessage(const Msg: Cardinal; const WParam: WPARAM; const LParam: LPARAM): Boolean;

/// Call `SendBroadcastNotifyMessage` from Pascal Script in the `[Code]` section.
function SendBroadcastNotifyMessage(const Msg: Cardinal; const WParam: WPARAM; const LParam: LPARAM): Boolean;

/// Creates a mutex with the specified name.
procedure CreateMutex(const Name: String);

/// Returns True if any of the mutexes in the comma-separated Mutexes string exist.
function CheckForMutexes(Mutexes: String): Boolean;

/// Calculates a checksum of the current PendingFileRenameOperations registry value. The caller can use this checksum to determine if PendingFileRenameOperations was changed (perhaps by another program).
function MakePendingFileRenameOperationsChecksum(): String;

/// Allows you to perform direct callbacks from DLL functions (like Windows API functions) to functions in your script.
function CreateCallback(Method: AnyMethod): NativeInt;

/// Unloads the specified DLL that was loaded by the [Code] section using an external keyword. This can be useful if you need to delete the DLL. The case of the filename and any path name must exactly match that of the function import. You will need to expand any constants in the filename yourself before passing it to UnloadDLL . If the function import used a files: prefix, prepend the value of the {tmp} constant to the filename (e.g. ExpandConstant ('{tmp}\filename.dll') ).
procedure UnloadDLL(Filename: String);

/// Returns the value the last error code had right after the most recent DLL function call you made. Useful after calling Windows API functions (if the function sets the last error code).
function DLLGetLastError(): LongInt;
