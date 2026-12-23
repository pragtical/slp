/// Returns all command-line parameters passed to Setup or Uninstall as a single string, including undocumented internal parameters used by Setup and Uninstall.
function GetCmdTail(): String;

/// Returns the number of command-line parameters passed to Setup or Uninstall, excluding undocumented internal parameters used by Setup and Uninstall.
function ParamCount(): Integer;

/// Returns the Index -th command-line parameter passed to Setup or Uninstall, excluding undocumented internal parameters used by Setup and Uninstall. Parameter number zero is the full file name with which Setup or Uninstall was started. If Index is invalid, ParamStr returns an empty string.
function ParamStr(Index: Integer): String;

/// Returns the name of the active language.
function ActiveLanguage(): String;

/// Returns the value of the [CustomMessages] entry with the specified name. If an entry with the specified name does not exist, an exception will be raised.
function CustomMessage(const MsgName: String): String;

/// Formats the string S using the specified string arguments. A %1 in the format string will be replaced with the first value in the Args array; a %2 will be replaced with the second value; and so on. %% will be replaced with % .
function FmtMessage(const S: String; const Args: array of String): String;

/// Returns the value of the specified message. TSetupMessageID is defined as: msg + the message name. Example: SetupMessage(msgSetupAppTitle)
function SetupMessage(const ID: TSetupMessageID): String;

/// Returns the current contents of the edit control on the Select Destination Location page of the wizard. Unlike ExpandConstant ('{app}') , this function will not fail if called after the wizard is shown but prior to the user selecting a directory. Rather, it will return the default directory name.
function WizardDirValue(): String;

/// Returns the current contents of the edit control on the Select Start Menu Folder page of the wizard. Unlike ExpandConstant ('{group}') , this function will not fail if called after the wizard is shown but prior to the user selecting a folder. Rather, it will return the default folder name.
function WizardGroupValue(): String;

/// Returns the current setting of the Don't create a Start menu folder checkbox on the Select Start Menu Folder page of the wizard.
function WizardNoIcons(): Boolean;

/// Returns the name or description of the setup type selected by the user.
function WizardSetupType(const Description: Boolean): String;

/// Returns a comma-separated list of names or descriptions of the components selected by the user.
function WizardSelectedComponents(const Descriptions: Boolean): String;

/// Returns True if the specified component is selected. Multiple components may be specified in the same manner as in a Components parameter .
function WizardIsComponentSelected(const Components: String): Boolean;

/// Returns a comma-separated list of names or descriptions of the tasks selected by the user.
function WizardSelectedTasks(const Descriptions: Boolean): String;

/// Returns True if the specified task is selected. Multiple tasks may be specified in the same manner as in a Tasks parameter .
function WizardIsTaskSelected(const Tasks: String): Boolean;

/// Returns True if Setup is running silently, False otherwise.
function WizardSilent(): Boolean;

/// Returns True if Uninstall is running as opposed to Setup, False otherwise.
function IsUninstaller(): Boolean;

/// Returns True if Uninstall is running silently, False otherwise.
function UninstallSilent(): Boolean;

/// Returns the destination file name of the [Files] entry that is currently being processed. The returned name may include constants. Do not attempt to call this function from outside a Check , BeforeInstall or AfterInstall event function belonging to a [Files] entry.
function CurrentFilename(): String;

/// Returns the source file name of the [Files] entry that is currently being processed. The returned name may include constants. Do not attempt to call this function from outside a Check , BeforeInstall or AfterInstall event function belonging to a [Files] entry with the external flag.
function CurrentSourceFilename(): String;

/// Changes all constants in S to their values. For example, ExpandConstant('{srcexe}') is changed to the filename of Setup. An exception will be raised if there was an error expanding the constants.
function ExpandConstant(const S: String): String;

/// Changes all constants in S to their values. Additionally, any constant equal to CustomConst will be changed to CustomValue . An exception will be raised if there was an error expanding the constants.
function ExpandConstantEx(const S: String; const CustomConst, CustomValue: String): String;

/// Gets a value that was previously stored using SetPreviousData .
function GetPreviousData(const ValueName, DefaultValueData: String): String;

/// Sets a value that can be restored later using GetPreviousData . Call SetPreviousData inside a RegisterPreviousData event function, once per setting.
function SetPreviousData(const PreviousDataKey: Integer; const ValueName, ValueData: String): Boolean;

/// Returns True if Setup or Uninstall is terminating, False otherwise.
function Terminated(): Boolean;

/// Returns True if Setup or Uninstall is being debugged by the Compiler IDE or another application, False otherwise.
function Debugging(): Boolean;

/// Registers an extra file which Setup should check for being in-use. Call RegisterExtraCloseApplicationsResource inside a RegisterExtraCloseApplicationsResources event function, once per file. Ignores CloseApplicationsFilter . Returns True if successful.
function RegisterExtraCloseApplicationsResource(const AFilename: String): Boolean;

/// Returns True if a Restart Manager session is active, False otherwise.
function RmSessionStarted(): Boolean;

/// Returns the WizardForm support object, or raises an internal error if the object has not yet been created.
function GetWizardForm(): TWizardForm;

/// Returns the UninstallProgressForm support object, or raises an internal error if the object has not yet been created.
function GetUninstallProgressForm(): TUninstallProgressForm;
