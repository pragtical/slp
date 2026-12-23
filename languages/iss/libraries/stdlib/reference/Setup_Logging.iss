/// Logs the specified string in Setup's or Uninstall's log file and/or in the Compiler IDE's "Debug Output" view.
procedure Log(const S: String);

/// Formats the string S using the series of arguments in the open array Args , and then logs it.
procedure LogFmt(const S: String; const Args: array of const);

/// Identical to Exec except: Program output from the stdout and stderr streams is captured. This is different from ExecAndLogOutput which merges the streams. Console programs are always hidden and the ShowCmd parameter only affects GUI programs, so always using SW_SHOWNORMAL instead of SW_HIDE is recommended. An exception will be raised if there was an error setting up output redirection (which should be very rare).
function ExecAndCaptureOutput(const Filename, Params, WorkingDir: String; const ShowCmd: Integer; const Wait: TExecWait; var ResultCode: Integer; var Output: TExecOutput): Boolean;

/// Identical to Exec except: Console programs are always hidden and the ShowCmd parameter only affects GUI programs, so always using SW_SHOWNORMAL instead of SW_HIDE is recommended. If OnLog is set to nil then the output of the executed executable or batch file is logged in Setup's or Uninstall's log file and/or in the Compiler IDE's "Debug Output" view. If OnLog is not set to nil then the output is sent to the specified function, line by line. An exception will be raised if there was an error setting up output redirection (which should be very rare).
function ExecAndLogOutput(const Filename, Params, WorkingDir: String; const ShowCmd: Integer; const Wait: TExecWait; var ResultCode: Integer; const OnLog: TOnLog): Boolean;

/// Use this function instead of ExecAndCaptureOutput to launch an executable located in the 64-bit System directory from a 32-bit installer. This function avoids the problem that ExecAndCaptureOutput in a 32-bit installer can only launch such an executable using the Sysnative alias, while that alias is not available to 64-bit applications. To achieve this, the function temporarily disables WOW64 file system redirection.
function ExecAndCaptureOutputWithNativeSysDir(const Filename, Params, WorkingDir: String; const ShowCmd: Integer; const Wait: TExecWait; var ResultCode: Integer; var Output: TExecOutput): Boolean;

/// Use this function instead of ExecAndLogOutput to launch an executable located in the 64-bit System directory from a 32-bit installer. This function avoids the problem that ExecAndLogOutput in a 32-bit installer can only launch such an executable using the Sysnative alias, while that alias is not available to 64-bit applications. To achieve this, the function temporarily disables WOW64 file system redirection.
function ExecAndLogOutputWithNativeSysDir(const Filename, Params, WorkingDir: String; const ShowCmd: Integer; const Wait: TExecWait; var ResultCode: Integer; const OnLog: TOnLog): Boolean;
