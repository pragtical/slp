<#
.SYNOPSIS
Disables the PowerShellCore event provider logs.

`Disable-PSTrace [-AnalyticOnly] [<CommonParameters>]`
.PARAMETER AnalyticOnly
When this parameter is used, the cmdlet disables the Analytic event log of the PowerShellCore provider. The Operational event log is not changed.
#>
function Disable-PSTrace { param([switch]$AnalyticOnly) }

<#
.SYNOPSIS
Stop the logging session started by Enable-PSWSManCombinedTrace.

`Disable-PSWSManCombinedTrace [<CommonParameters>]`
#>
function Disable-PSWSManCombinedTrace { param() }

<#
.SYNOPSIS
Stop the WSMan logging session started by Enable-WSManTrace.

`Disable-WSManTrace [<CommonParameters>]`
#>
function Disable-WSManTrace { param() }

<#
.SYNOPSIS
Enables the PowerShellCore event provider logs.

`Enable-PSTrace [-Force] [-AnalyticOnly] [<CommonParameters>]`
.PARAMETER Force
Used to force the change without prompting.
.PARAMETER AnalyticOnly
When this parameter is used, the cmdlet enables the Analytic event log of the PowerShellCore provider. The Operational event log is not changed.
#>
function Enable-PSTrace { param([switch]$Force, [switch]$AnalyticOnly) }

<#
.SYNOPSIS
Start a logging session with the WSMan and PowerShell providers enabled.

`Enable-PSWSManCombinedTrace [-DoNotOverwriteExistingTrace] [<CommonParameters>]`
.PARAMETER DoNotOverwriteExistingTrace
By default, the events are written to $PSHOME\Traces\PSTrace.etl. When this parameter is used, the cmdlet creates a unique filename: $PSHOME\Traces\PSTrace_{guid}.etl
#>
function Enable-PSWSManCombinedTrace { param([switch]$DoNotOverwriteExistingTrace) }

<#
.SYNOPSIS
Start a logging session with the WSMan providers enabled.

`Enable-WSManTrace [<CommonParameters>]`
#>
function Enable-WSManTrace { param() }

<#
.SYNOPSIS
Retrieves the properties of a Windows event log.

`Get-LogProperties [-Name] <Object> [<CommonParameters>]`
.PARAMETER Name
The name of the event provider.
#>
function Get-LogProperties { param([Object]$Name) }

<#
.SYNOPSIS
Changes the properties of a Windows event log.

`Set-LogProperties [-LogDetails] <LogDetails> [-Force] [<CommonParameters>]`
.PARAMETER LogDetails
The updated configuration settings to be assigned to the event log.
.PARAMETER Force
Used to force the change without prompting.
#>
function Set-LogProperties { param([LogDetails]$LogDetails, [switch]$Force) }

<#
.SYNOPSIS
Start an Event Trace logging session.

`Start-Trace [-SessionName] <String> [[-OutputFilePath] <String>] [[-ProviderFilePath] <String>] [-ETS] [-Format <String>] [-MinBuffers <Int32>] [-MaxBuffers <Int32>] [-BufferSizeInKB <Int32>] [-MaxLogFileSizeInMB <Int32>] [<CommonParameters>]`
.PARAMETER SessionName
The name of the Event Trace session. To stop a trace session you must know the session name.
.PARAMETER OutputFilePath
Path of the output log file or the DSN and log set name in a SQL database. The default path is $Env:SystemDrive\PerfLogs\Admin.
.PARAMETER ProviderFilePath
File listing multiple Event Trace providers to enable.
.PARAMETER ETS
Send commands to Event Trace Sessions directly without saving or scheduling.
.PARAMETER Format
Specifies the log format for the data collector. For SQL database format, you must use the OutputFilePath option in the command line with the dsn!log value. The default is binary (bin). The possible values are:
.PARAMETER MinBuffers
Sets the minimum number of Event Trace Session buffers.
.PARAMETER MaxBuffers
Sets the maximum number of Event Trace Session buffers.
.PARAMETER BufferSizeInKB
Event Trace Session buffer size in kilobytes (KB).
.PARAMETER MaxLogFileSizeInMB
Sets the maximum log file size in megabytes (MB) or number of records for SQL logs.
#>
function Start-Trace { param([String]$SessionName, [String]$OutputFilePath, [String]$ProviderFilePath, [switch]$ETS, [String]$Format, [Int32]$MinBuffers, [Int32]$MaxBuffers, [Int32]$BufferSizeInKB, [Int32]$MaxLogFileSizeInMB) }

<#
.SYNOPSIS
Stop an Event Trace logging session.

`Stop-Trace [-SessionName] <Object> [-ETS] [<CommonParameters>]`
.PARAMETER SessionName
The name of the Event Trace session to be stopped.
.PARAMETER ETS
Send commands to Event Trace Sessions directly without saving or scheduling.
#>
function Stop-Trace { param([Object]$SessionName, [switch]$ETS) }
