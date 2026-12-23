/// Displays a message box. Text specifies the message to display. Typ specifies which icon to display in the message box. Buttons specifies which buttons to include in the message box. Returns an ID* constant indicating the button the user clicked, or 0 if the function fails (which shouldn't happen unless an invalid parameter is specified or system resources are exhausted).
function MsgBox(const Text: String; const Typ: TMsgBoxType; const Buttons: Integer): Integer;

/// Displays a suppressible message box. If message boxes are being suppressed (see Setup Command-Line Parameters ), Default is returned. Otherwise, SuppressibleMsgBox acts the same as the regular MsgBox .
function SuppressibleMsgBox(const Text: String; const Typ: TMsgBoxType; const Buttons, Default: Integer): Integer;

/// Displays a message box using a task dialog: Instruction specifies the instruction to display. Text specifies the message to display. Typ specifies which icon to display in the task dialog. If set to mbConfirmation , no icon will be displayed. Buttons specifies which buttons to include in the task dialog. ButtonLabels specifies which custom button labels to use. If set to an empty array, the system's default button labels will be used. If a label consists of two strings separated by a newline ( #10 ), then the first string specifies the button label and the second string specifies the button note. Don't use #13#10 as the separator, because the #13 adds an empty line to the button label. If Buttons is set to MB_OKCANCEL , MB_YESNOCANCEL , or MB_RETRYCANCEL , specifying a label for the Cancel button as the last element in the array is optional. ShieldButton specifies which button to display a shield icon on. If set to 0, no shield icon will be displayed. Returns an ID* constant indicating the button the user clicked. If the function fails, it returns 0 or raises an exception (which shouldn't happen unless an invalid parameter is specified or system resources are exhausted).
function TaskDialogMsgBox(const Instruction, Text: String; const Typ: TMsgBoxType; const Buttons: Cardinal; const ButtonLabels: TArrayOfString; const ShieldButton: Integer): Integer;

/// Displays a suppressible message box using a task dialog. If message boxes are being suppressed (see Setup Command-Line Parameters ), Default is returned. Otherwise, SuppressibleTaskDialogMsgBox acts the same as the regular TaskDialogMsgBox .
function SuppressibleTaskDialogMsgBox(const Instruction, Text: String; const Typ: TMsgBoxType; const Buttons: Cardinal; const ButtonLabels: TArrayOfString; const ShieldButton: Integer; const Default: Integer): Integer;

/// Displays a dialog box that enables the user to select an existing file. Returns True if the user selected a file, False if the user cancelled the dialog box. The name of the selected file is returned in the FileName string. An exception will be raised if an error occurs.
function GetOpenFileName(const Prompt: String; var FileName: String; const InitialDirectory, Filter, DefaultExtension: String): Boolean;

/// Displays a dialog box that enables the user to select one or more existing file(s). Returns True if the user selected a file, False if the user cancelled the dialog box. The name of the selected file(s) is returned in the FileNameList list. An exception will be raised if an error occurs.
function GetOpenFileNameMulti(const Prompt: String; const FileNameList: TStrings; const InitialDirectory, Filter, DefaultExtension: String): Boolean;

/// Displays a dialog box that enables the user to select a new file. Returns True if the user selected a file, False if the user cancelled the dialog box. The name of the selected file is returned in the FileName string. An exception will be raised if an error occurs.
function GetSaveFileName(const Prompt: String; var FileName: String; const InitialDirectory, Filter, DefaultExtension: String): Boolean;

/// Displays a dialog box that enables the user to select a directory. The current value of Directory is used as the initially selected directory. Returns True if the user selected a directory and clicked OK, False otherwise. The selected directory is returned in the Directory string. Parameter Reserved is ignored, but must be specified anyway.
function BrowseForFolder(const Prompt: String; var Directory: String; const Reserved: Boolean): Boolean;

/// Displays the "Exit Setup?" message box, and returns True if the user selects Yes. Does not terminate Setup or Uninstall.
function ExitSetupMsgBox(): Boolean;

/// Displays the "Setup Needs the Next Disk" message box, and returns True if the user enters a path containing the file specified by AFilename and selects OK. The selected path is returned in the Path string. The current value of Path is used as the initially selected path and DiskNumber is used only as information to the user.
function SelectDisk(const DiskNumber: Integer; const AFilename: String; var Path: String): Boolean;
