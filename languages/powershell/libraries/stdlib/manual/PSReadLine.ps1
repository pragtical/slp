<#
.SYNOPSIS
Gets the key bindings for the PSReadLine module.

`Get-PSReadLineKeyHandler [-Bound] [-Unbound] [<CommonParameters>]`
.PARAMETER Bound
Indicates that this cmdlet returns functions that are bound.
.PARAMETER Unbound
Indicates that this cmdlet returns functions that are unbound.
#>
function Get-PSReadLineKeyHandler { param([switch]$Bound, [switch]$Unbound) }

<#
.SYNOPSIS
Gets the key bindings for the PSReadLine module.

`Get-PSReadLineKeyHandler [-Chord] <String[]> [<CommonParameters>]`
.PARAMETER Chord
Return only functions bound to specific keys or sequences.
#>
function Get-PSReadLineKeyHandler { param([String[]]$Chord) }

<#
.SYNOPSIS
Gets values for the options that can be configured.

`Get-PSReadLineOption [<CommonParameters>]`
#>
function Get-PSReadLineOption { param() }

<#
.SYNOPSIS
Removes a key binding.

`Remove-PSReadLineKeyHandler [-Chord] <String[]> [-ViMode <ViMode>] [<CommonParameters>]`
.PARAMETER Chord
Specifies an array of keys or sequences of keys to be removed. A single binding is specified by using a single string. If the binding is a sequence of keys, separate the keys by a comma, as in the following example:
.PARAMETER ViMode
Specify which vi mode the binding applies to. Possible values are: Insert, Command.
#>
function Remove-PSReadLineKeyHandler { param([String[]]$Chord, [ViMode]$ViMode) }

<#
.SYNOPSIS
Binds keys to user-defined or PSReadLine key handler functions.

`Set-PSReadLineKeyHandler [-ScriptBlock] <ScriptBlock> [-BriefDescription <String>] [-Description <String>] [-Chord] <String[]> [-ViMode <ViMode>] [<CommonParameters>]`
.PARAMETER ScriptBlock
Specifies a scriptblock value to run when the chord is entered. PSReadLine passes one or two parameters to this scriptblock. The first parameter is a ConsoleKeyInfo object representing the key pressed. The second argument can be any object depending on the context.
.PARAMETER BriefDescription
A brief description of the key binding. This description is displayed by the Get-PSReadLineKeyHandler cmdlet.
.PARAMETER Description
Specifies a more detailed description of the key binding that's visible in the output of the Get-PSReadLineKeyHandler cmdlet.
.PARAMETER Chord
The key or sequence of keys to be bound to a function or scriptblock. Use a single string to specify a single binding. If the binding is a sequence of keys, separate the keys by a comma. For example: Ctrl+x,Ctrl+l
.PARAMETER ViMode
Specify which vi mode the binding applies to.
#>
function Set-PSReadLineKeyHandler { param([ScriptBlock]$ScriptBlock, [String]$BriefDescription, [String]$Description, [String[]]$Chord, [ViMode]$ViMode) }

<#
.SYNOPSIS
Binds keys to user-defined or PSReadLine key handler functions.

`Set-PSReadLineKeyHandler [-Chord] <String[]> [-ViMode <ViMode>] [-Function] <String> [<CommonParameters>]`
.PARAMETER Chord
The key or sequence of keys to be bound to a function or scriptblock. Use a single string to specify a single binding. If the binding is a sequence of keys, separate the keys by a comma. For example: Ctrl+x,Ctrl+l
.PARAMETER ViMode
Specify which vi mode the binding applies to.
.PARAMETER Function
Specifies the name of an existing key handler provided by PSReadLine. This parameter lets you change existing key bindings, or bind a handler that's currently unbound. Use Get-PSReadLineKeyHandler to get a list of function names. You can also use tab-completion with this parameter to see the available key handler functions.
#>
function Set-PSReadLineKeyHandler { param([String[]]$Chord, [ViMode]$ViMode, [String]$Function) }

<#
.SYNOPSIS
Customizes the behavior of command line editing in PSReadLine.

`Set-PSReadLineOption [-EditMode <EditMode>] [-ContinuationPrompt <string>] [-HistoryNoDuplicates] [-AddToHistoryHandler <Func[string,Object]>] [-CommandValidationHandler <Action[CommandAst]>] [-HistorySearchCursorMovesToEnd] [-MaximumHistoryCount <int>] [-MaximumKillRingCount <int>] [-ShowToolTips] [-ExtraPromptLineCount <int>] [-DingTone <int>] [-DingDuration <int>] [-BellStyle <BellStyle>] [-CompletionQueryItems <int>] [-WordDelimiters <string>] [-HistorySearchCaseSensitive] [-HistorySaveStyle <HistorySaveStyle>] [-HistorySavePath <string>] [-AnsiEscapeTimeout <int>] [-PromptText <string[]>] [-ViModeIndicator <ViModeStyle>] [-ViModeChangeHandler <scriptblock>] [-PredictionSource <PredictionSource>] [-PredictionViewStyle <PredictionViewStyle>] [-Colors <hashtable>] [-TerminateOrphanedConsoleApps] [<CommonParameters>]`
.PARAMETER EditMode
Specifies the command line editing mode. Using this parameter resets any key bindings set by Set-PSReadLineKeyHandler.
.PARAMETER ContinuationPrompt
Specifies the string displayed at the beginning of the subsequent lines when multi-line input is entered. The default is double greater-than signs (>>). An empty string is valid.
.PARAMETER HistoryNoDuplicates
This option controls the recall behavior. Duplicate commands are still added to the history file. When this option is set, only the most recent invocation appears when recalling commands. Repeated commands are added to history to preserve ordering during recall. However, you typically don't want to see the command multiple times when recalling or searching the history.
.PARAMETER AddToHistoryHandler
Specifies a ScriptBlock that controls how commands get added to PSReadLine history.
.PARAMETER CommandValidationHandler
Specifies a ScriptBlock that is called from ValidateAndAcceptLine. If an exception is thrown, validation fails and the error is reported.
.PARAMETER HistorySearchCursorMovesToEnd
Indicates that the cursor moves to the end of commands that you load from history by using a search. When this parameter is set to $false, the cursor remains at the position it was when you pressed the up or down arrows.
.PARAMETER MaximumHistoryCount
Specifies the maximum number of commands to save in PSReadLine history.
.PARAMETER MaximumKillRingCount
Specifies the maximum number of items stored in the kill ring.
.PARAMETER ShowToolTips
When displaying possible completions, tooltips are shown in the list of completions.
.PARAMETER ExtraPromptLineCount
Specifies the number of extra lines.
.PARAMETER DingTone
Specifies the tone in Hertz (Hz) of the beep when BellStyle is set to Audible
.PARAMETER DingDuration
Specifies the duration of the beep when BellStyle is set to Audible.
.PARAMETER BellStyle
Specifies how PSReadLine responds to various error and ambiguous conditions.
.PARAMETER CompletionQueryItems
Specifies the maximum number of completion items that are shown without prompting.
.PARAMETER WordDelimiters
Specifies the characters that delimit words for functions like ForwardWord or KillWord.
.PARAMETER HistorySearchCaseSensitive
Specifies that history searching is case-sensitive in functions like ReverseSearchHistory or HistorySearchBackward.
.PARAMETER HistorySaveStyle
Specifies how PSReadLine saves history.
.PARAMETER HistorySavePath
Specifies the path to the file where history is saved. Computers running Windows or non-Windows platforms store the file in different locations. The filename is stored in a variable $($Host.Name)_history.txt, for example ConsoleHost_history.txt.
.PARAMETER AnsiEscapeTimeout
This option is specific to Windows when input is redirected, for example, when running under tmux or screen.
.PARAMETER PromptText
This parameter sets the value of the PromptText property. The default value is "> ".
.PARAMETER ViModeIndicator
This option sets the visual indicator for the current Vi mode. Either insert mode or command mode.
.PARAMETER ViModeChangeHandler
When the ViModeIndicator is set to Script, the scriptblock provided will be invoked every time the mode changes. The scriptblock is provided one argument of type ViMode.
.PARAMETER PredictionSource
Specifies the source for PSReadLine to get predictive suggestions.
.PARAMETER PredictionViewStyle
Sets the style for the display of the predictive text. The default is InlineView.
.PARAMETER Colors
The Colors parameter specifies various colors used by PSReadLine.
.PARAMETER TerminateOrphanedConsoleApps
This parameter sets the TerminateOrphanedConsoleApps option to $true.
#>
function Set-PSReadLineOption { param([EditMode]$EditMode, [string]$ContinuationPrompt, [switch]$HistoryNoDuplicates, [switch]$AddToHistoryHandler, [Action[CommandAst]]$CommandValidationHandler, [switch]$HistorySearchCursorMovesToEnd, [int]$MaximumHistoryCount, [int]$MaximumKillRingCount, [switch]$ShowToolTips, [int]$ExtraPromptLineCount, [int]$DingTone, [int]$DingDuration, [BellStyle]$BellStyle, [int]$CompletionQueryItems, [string]$WordDelimiters, [switch]$HistorySearchCaseSensitive, [HistorySaveStyle]$HistorySaveStyle, [string]$HistorySavePath, [int]$AnsiEscapeTimeout, [string[]]$PromptText, [ViModeStyle]$ViModeIndicator, [scriptblock]$ViModeChangeHandler, [PredictionSource]$PredictionSource, [PredictionViewStyle]$PredictionViewStyle, [hashtable]$Colors, [switch]$TerminateOrphanedConsoleApps) }
