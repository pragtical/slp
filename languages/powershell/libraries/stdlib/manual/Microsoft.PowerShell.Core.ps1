<#
.SYNOPSIS
Appends entries to the session history.

`Add-History [[-InputObject] <PSObject[]>] [-PassThru] [<CommonParameters>]`
.PARAMETER InputObject
Specifies an array of entries to add to the history as HistoryInfo object to the session history. You can use this parameter to submit a HistoryInfo object, such as the ones that are returned by the Get-History, Import-Clixml, or Import-Csv cmdlets, to Add-History.
.PARAMETER PassThru
Indicates that this cmdlet returns a HistoryInfo object for each history entry. By default, this cmdlet does not generate any output.
#>
function Add-History { param([PSObject[]]$InputObject, [switch]$PassThru) }

<#
.SYNOPSIS
Deletes entries from the PowerShell session command history.

`Clear-History [[-Id] <int[]>] [[-Count] <int>] [-Newest] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Id
Specifies the command history Id that Clear-History deletes. To display Id numbers, use the Get-History cmdlet. The Id numbers are sequential and commands keep their Id number throughout a PowerShell session. The Id parameter can be used with Count and Newest.
.PARAMETER Count
Specifies the number of history entries that Clear-History deletes. Commands are deleted in order, beginning with the oldest entry in the history.
.PARAMETER Newest
When the Newest parameter is used, Clear-History deletes the newest entries in the history. By default, Clear-History deletes the oldest entries in the history.
.PARAMETER WhatIf
Shows what would happen if the Clear-History cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the Clear-History cmdlet.
#>
function Clear-History { param([int[]]$Id, [int]$Count, [switch]$Newest, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes entries from the PowerShell session command history.

`Clear-History [[-Count] <int>] [-CommandLine <string[]>] [-Newest] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Count
Specifies the number of history entries that Clear-History deletes. Commands are deleted in order, beginning with the oldest entry in the history.
.PARAMETER CommandLine
Deletes command history from a PowerShell session. The string must be an exact match or use wildcards to match commands in the PowerShell session history displayed by Get-History. If you enter more than one string, Clear-History deletes commands that match any of the strings. The CommandLine parameter can be used with Count.
.PARAMETER Newest
When the Newest parameter is used, Clear-History deletes the newest entries in the history. By default, Clear-History deletes the oldest entries in the history.
.PARAMETER WhatIf
Shows what would happen if the Clear-History cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the Clear-History cmdlet.
#>
function Clear-History { param([int]$Count, [string[]]$CommandLine, [switch]$Newest, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Clears the display in the host program.

`Clear-Host`
#>
function Clear-Host { param() }

<#
.SYNOPSIS
Reconnects to disconnected sessions.

`Connect-PSSession -Name <String[]> [-ThrottleLimit <Int32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the friendly names of the disconnected sessions.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Connect-PSSession { param([String[]]$Name, [Int32]$ThrottleLimit, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Reconnects to disconnected sessions.

`Connect-PSSession [-Session] <PSSession[]> [-ThrottleLimit <Int32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Session
Specifies the disconnected sessions. Enter a variable that contains the PSSession objects or a command that creates or gets the PSSession objects, such as a Get-PSSession command.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Connect-PSSession { param([PSSession[]]$Session, [Int32]$ThrottleLimit, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Reconnects to disconnected sessions.

`Connect-PSSession -ComputerName <String[]> [-ApplicationName <String>] [-ConfigurationName <String>] -InstanceId <Guid[]> [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-Port <Int32>] [-UseSSL] [-SessionOption <PSSessionOption>] [-ThrottleLimit <Int32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies the computers on which the disconnected sessions are stored. Sessions are stored on the computer that is at the server-side or receiving end of a connection. The default is the local computer.
.PARAMETER ApplicationName
Specifies the name of an application. This cmdlet connects only to sessions that use the specified application.
.PARAMETER ConfigurationName
Connects only to sessions that use the specified session configuration.
.PARAMETER InstanceId
Specifies the instance IDs of the disconnected sessions.
.PARAMETER Credential
Specifies a user account that has permission to connect to the disconnected session. The default is the current user.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate user credentials in the command to reconnect to the disconnected session. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to connect to the disconnected session. Enter the certificate thumbprint of the certificate.
.PARAMETER Port
Specifies the network port on the remote computer that is used to reconnect to the session. To connect to a remote computer, the remote computer must be listening on the port that the connection uses. The default ports are 5985, which is the WinRM port for HTTP, and 5986, which is the WinRM port for HTTPS.
.PARAMETER UseSSL
Indicates that this cmdlet uses the Secure Sockets Layer (SSL) protocol to connect to the disconnected session. By default, SSL is not used.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Connect-PSSession { param([String[]]$ComputerName, [String]$ApplicationName, [String]$ConfigurationName, [Guid[]]$InstanceId, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint, [Int32]$Port, [switch]$UseSSL, [PSSessionOption]$SessionOption, [Int32]$ThrottleLimit, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Reconnects to disconnected sessions.

`Connect-PSSession -ComputerName <String[]> [-ApplicationName <String>] [-ConfigurationName <String>] [-Name <String[]>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-Port <Int32>] [-UseSSL] [-SessionOption <PSSessionOption>] [-ThrottleLimit <Int32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies the computers on which the disconnected sessions are stored. Sessions are stored on the computer that is at the server-side or receiving end of a connection. The default is the local computer.
.PARAMETER ApplicationName
Specifies the name of an application. This cmdlet connects only to sessions that use the specified application.
.PARAMETER ConfigurationName
Connects only to sessions that use the specified session configuration.
.PARAMETER Name
Specifies the friendly names of the disconnected sessions.
.PARAMETER Credential
Specifies a user account that has permission to connect to the disconnected session. The default is the current user.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate user credentials in the command to reconnect to the disconnected session. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to connect to the disconnected session. Enter the certificate thumbprint of the certificate.
.PARAMETER Port
Specifies the network port on the remote computer that is used to reconnect to the session. To connect to a remote computer, the remote computer must be listening on the port that the connection uses. The default ports are 5985, which is the WinRM port for HTTP, and 5986, which is the WinRM port for HTTPS.
.PARAMETER UseSSL
Indicates that this cmdlet uses the Secure Sockets Layer (SSL) protocol to connect to the disconnected session. By default, SSL is not used.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Connect-PSSession { param([String[]]$ComputerName, [String]$ApplicationName, [String]$ConfigurationName, [String[]]$Name, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint, [Int32]$Port, [switch]$UseSSL, [PSSessionOption]$SessionOption, [Int32]$ThrottleLimit, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Reconnects to disconnected sessions.

`Connect-PSSession [-ConfigurationName <String>] [-ConnectionUri] <Uri[]> [-AllowRedirection] -InstanceId <Guid[]> [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-SessionOption <PSSessionOption>] [-ThrottleLimit <Int32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ConfigurationName
Connects only to sessions that use the specified session configuration.
.PARAMETER ConnectionUri
Specifies the URIs of the connection endpoints for the disconnected sessions.
.PARAMETER AllowRedirection
Indicates that this cmdlet allows redirection of this connection to an alternate URI.
.PARAMETER InstanceId
Specifies the instance IDs of the disconnected sessions.
.PARAMETER Credential
Specifies a user account that has permission to connect to the disconnected session. The default is the current user.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate user credentials in the command to reconnect to the disconnected session. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to connect to the disconnected session. Enter the certificate thumbprint of the certificate.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Connect-PSSession { param([String]$ConfigurationName, [Uri[]]$ConnectionUri, [switch]$AllowRedirection, [Guid[]]$InstanceId, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint, [PSSessionOption]$SessionOption, [Int32]$ThrottleLimit, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Reconnects to disconnected sessions.

`Connect-PSSession [-ConfigurationName <String>] [-ConnectionUri] <Uri[]> [-AllowRedirection] [-Name <String[]>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-SessionOption <PSSessionOption>] [-ThrottleLimit <Int32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ConfigurationName
Connects only to sessions that use the specified session configuration.
.PARAMETER ConnectionUri
Specifies the URIs of the connection endpoints for the disconnected sessions.
.PARAMETER AllowRedirection
Indicates that this cmdlet allows redirection of this connection to an alternate URI.
.PARAMETER Name
Specifies the friendly names of the disconnected sessions.
.PARAMETER Credential
Specifies a user account that has permission to connect to the disconnected session. The default is the current user.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate user credentials in the command to reconnect to the disconnected session. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to connect to the disconnected session. Enter the certificate thumbprint of the certificate.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Connect-PSSession { param([String]$ConfigurationName, [Uri[]]$ConnectionUri, [switch]$AllowRedirection, [String[]]$Name, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint, [PSSessionOption]$SessionOption, [Int32]$ThrottleLimit, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Reconnects to disconnected sessions.

`Connect-PSSession -InstanceId <Guid[]> [-ThrottleLimit <Int32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InstanceId
Specifies the instance IDs of the disconnected sessions.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Connect-PSSession { param([Guid[]]$InstanceId, [Int32]$ThrottleLimit, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Reconnects to disconnected sessions.

`Connect-PSSession [-ThrottleLimit <Int32>] [-Id] <Int32[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER Id
Specifies the IDs of the disconnected sessions. The Id parameter works only when the disconnected session was previously connected to the current session.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Connect-PSSession { param([Int32]$ThrottleLimit, [Int32[]]$Id, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Debugs a running background or remote job.

`Debug-Job [-Job] <Job> [-BreakAll] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Job
Specifies a running job object. The simplest way to use this parameter is to save the results of a Get-Job command that returns the running job that you want to debug in a variable, and then specify the variable as the value of this parameter.
.PARAMETER BreakAll
Allows you to break immediately in the current location when the debugger attaches.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Debug-Job { param([Job]$Job, [switch]$BreakAll, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Debugs a running background or remote job.

`Debug-Job [-Name] <String> [-BreakAll] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies a job by the friendly name of the job. When you start a job, you can specify a job name by adding the JobName parameter, in cmdlets such as Invoke-Command and Start-Job.
.PARAMETER BreakAll
Allows you to break immediately in the current location when the debugger attaches.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Debug-Job { param([String]$Name, [switch]$BreakAll, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Debugs a running background or remote job.

`Debug-Job [-Id] <Int32> [-BreakAll] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Id
Specifies the ID number of a running job. To get the ID number of a job, run the Get-Job cmdlet.
.PARAMETER BreakAll
Allows you to break immediately in the current location when the debugger attaches.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Debug-Job { param([Int32]$Id, [switch]$BreakAll, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Debugs a running background or remote job.

`Debug-Job [-InstanceId] <Guid> [-BreakAll] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InstanceId
Specifies the instance ID GUID of a running job.
.PARAMETER BreakAll
Allows you to break immediately in the current location when the debugger attaches.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Debug-Job { param([Guid]$InstanceId, [switch]$BreakAll, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Disable an experimental feature on startup of new instance of PowerShell.

`Disable-ExperimentalFeature [-Name] <String[]> [-Scope <ConfigScope>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
The name or names of the experimental features to disable.
.PARAMETER Scope
Determines which powershell.config.json to update whether it affects all users or just the current user.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Disable-ExperimentalFeature { param([String[]]$Name, [ConfigScope]$Scope, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Prevents PowerShell endpoints from receiving remote connections.

`Disable-PSRemoting [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Disable-PSRemoting { param([switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Disables session configurations on the local computer.

`Disable-PSSessionConfiguration [[-Name] <String[]>] [-Force] [-NoServiceRestart] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies an array of names of session configurations to disable. Enter one or more configuration names. Wildcard characters are permitted. You can also pipe a string that contains a configuration name or a session configuration object to Disable-PSSessionConfiguration.
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER NoServiceRestart
Used to prevent the restart of the WSMan service. It is not necessary to restart the service to disable the configuration.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Disable-PSSessionConfiguration { param([String[]]$Name, [switch]$Force, [switch]$NoServiceRestart, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Disconnects from a session.

`Disconnect-PSSession [-Session] <PSSession[]> [-IdleTimeoutSec <Int32>] [-OutputBufferingMode <OutputBufferingMode>] [-ThrottleLimit <Int32>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Session
Disconnects from the specified PSSessions. Enter PSSession objects, such as those that the New-PSSession cmdlet returns. You can also pipe a PSSession object to Disconnect-PSSession.
.PARAMETER IdleTimeoutSec
Changes the idle timeout value of the disconnected PSSession. Enter a value in seconds. The minimum value is 60 (1 minute).
.PARAMETER OutputBufferingMode
Determines how command output is managed in the disconnected session when the output buffer is full. The default value is Block.
.PARAMETER ThrottleLimit
Sets the throttle limit for the Disconnect-PSSession command.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Disconnect-PSSession { param([PSSession[]]$Session, [Int32]$IdleTimeoutSec, [OutputBufferingMode]$OutputBufferingMode, [Int32]$ThrottleLimit, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Disconnects from a session.

`Disconnect-PSSession [-IdleTimeoutSec <Int32>] [-OutputBufferingMode <OutputBufferingMode>] [-ThrottleLimit <Int32>] -Name <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER IdleTimeoutSec
Changes the idle timeout value of the disconnected PSSession. Enter a value in seconds. The minimum value is 60 (1 minute).
.PARAMETER OutputBufferingMode
Determines how command output is managed in the disconnected session when the output buffer is full. The default value is Block.
.PARAMETER ThrottleLimit
Sets the throttle limit for the Disconnect-PSSession command.
.PARAMETER Name
Disconnects from sessions with the specified friendly names. Wildcards are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Disconnect-PSSession { param([Int32]$IdleTimeoutSec, [OutputBufferingMode]$OutputBufferingMode, [Int32]$ThrottleLimit, [String[]]$Name, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Disconnects from a session.

`Disconnect-PSSession [-IdleTimeoutSec <Int32>] [-OutputBufferingMode <OutputBufferingMode>] [-ThrottleLimit <Int32>] -InstanceId <Guid[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER IdleTimeoutSec
Changes the idle timeout value of the disconnected PSSession. Enter a value in seconds. The minimum value is 60 (1 minute).
.PARAMETER OutputBufferingMode
Determines how command output is managed in the disconnected session when the output buffer is full. The default value is Block.
.PARAMETER ThrottleLimit
Sets the throttle limit for the Disconnect-PSSession command.
.PARAMETER InstanceId
Disconnects from sessions with the specified instance IDs.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Disconnect-PSSession { param([Int32]$IdleTimeoutSec, [OutputBufferingMode]$OutputBufferingMode, [Int32]$ThrottleLimit, [Guid[]]$InstanceId, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Disconnects from a session.

`Disconnect-PSSession [-IdleTimeoutSec <Int32>] [-OutputBufferingMode <OutputBufferingMode>] [-ThrottleLimit <Int32>] [-Id] <Int32[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER IdleTimeoutSec
Changes the idle timeout value of the disconnected PSSession. Enter a value in seconds. The minimum value is 60 (1 minute).
.PARAMETER OutputBufferingMode
Determines how command output is managed in the disconnected session when the output buffer is full. The default value is Block.
.PARAMETER ThrottleLimit
Sets the throttle limit for the Disconnect-PSSession command.
.PARAMETER Id
Disconnects from sessions with the specified session ID. Type one or more IDs (separated by commas), or use the range operator (..) to specify a range of IDs.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Disconnect-PSSession { param([Int32]$IdleTimeoutSec, [OutputBufferingMode]$OutputBufferingMode, [Int32]$ThrottleLimit, [Int32[]]$Id, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Enable an experimental feature on startup of new instance of PowerShell.

`Enable-ExperimentalFeature [-Name] <String[]> [-Scope <ConfigScope>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
The name or names of the experimental features to enable.
.PARAMETER Scope
Determines which powershell.config.json to update whether it affects all users or just the current user.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Enable-ExperimentalFeature { param([String[]]$Name, [ConfigScope]$Scope, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Configures the computer to receive remote commands.

`Enable-PSRemoting [-Force] [-SkipNetworkProfileCheck] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Forces the command to run without asking for user confirmation.
.PARAMETER SkipNetworkProfileCheck
Indicates that this cmdlet enables remoting on client versions of the Windows operating system when the computer is on a public network. This parameter enables a firewall rule for public networks that allows remote access only from computers in the same local subnet.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Enable-PSRemoting { param([switch]$Force, [switch]$SkipNetworkProfileCheck, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Enables the session configurations on the local computer.

`Enable-PSSessionConfiguration [[-Name] <String[]>] [-Force] [-SecurityDescriptorSddl <String>] [-SkipNetworkProfileCheck] [-NoServiceRestart] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the names of session configurations to enable. Enter one or more configuration names. Wildcard characters are permitted.
.PARAMETER Force
Indicates that the cmdlet does not prompt you for confirmation, and restarts the WinRM service without prompting. Restarting the service makes the configuration change effective.
.PARAMETER SecurityDescriptorSddl
Specifies a security descriptor with which this cmdlet replaces the security descriptor on the session configuration.
.PARAMETER SkipNetworkProfileCheck
Indicates that this cmdlet enables the session configuration when the computer is on a public network. This parameter enables a firewall rule for public networks that allows remote access only from computers in the same local subnet. By default, Enable-PSSessionConfiguration fails on a public network.
.PARAMETER NoServiceRestart
Indicates that the cmdlet does not restart the service.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Enable-PSSessionConfiguration { param([String[]]$Name, [switch]$Force, [String]$SecurityDescriptorSddl, [switch]$SkipNetworkProfileCheck, [switch]$NoServiceRestart, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Connects to and enters into an interactive session with a local process.

`Enter-PSHostProcess [-Id] <Int32> [[-AppDomainName] <String>] [<CommonParameters>]`
.PARAMETER Id
Specifies a process by the process ID. To get a process ID, run the Get-Process cmdlet.
.PARAMETER AppDomainName
Specifies an application domain name to connect to if omitted, uses DefaultAppDomain. Use Get-PSHostProcessInfo to display the application domain names.
#>
function Enter-PSHostProcess { param([Int32]$Id, [String]$AppDomainName) }

<#
.SYNOPSIS
Connects to and enters into an interactive session with a local process.

`Enter-PSHostProcess [-Process] <Process> [[-AppDomainName] <String>] [<CommonParameters>]`
.PARAMETER Process
Specifies a process by the process object. The simplest way to use this parameter is to save the results of a Get-Process command that returns process that you want to enter in a variable, and then specify the variable as the value of this parameter.
.PARAMETER AppDomainName
Specifies an application domain name to connect to if omitted, uses DefaultAppDomain. Use Get-PSHostProcessInfo to display the application domain names.
#>
function Enter-PSHostProcess { param([Process]$Process, [String]$AppDomainName) }

<#
.SYNOPSIS
Connects to and enters into an interactive session with a local process.

`Enter-PSHostProcess [-Name] <String> [[-AppDomainName] <String>] [<CommonParameters>]`
.PARAMETER Name
Specifies a process by the process name. To get a process name, run the Get-Process cmdlet. You can also get process names from the Properties dialog box of a process in Task Manager.
.PARAMETER AppDomainName
Specifies an application domain name to connect to if omitted, uses DefaultAppDomain. Use Get-PSHostProcessInfo to display the application domain names.
#>
function Enter-PSHostProcess { param([String]$Name, [String]$AppDomainName) }

<#
.SYNOPSIS
Connects to and enters into an interactive session with a local process.

`Enter-PSHostProcess [-HostProcessInfo] <PSHostProcessInfo> [[-AppDomainName] <String>] [<CommonParameters>]`
.PARAMETER HostProcessInfo
Specifies a PSHostProcessInfo object that can be connected to with PowerShell. Use Get-PSHostProcessInfo to get the object.
.PARAMETER AppDomainName
Specifies an application domain name to connect to if omitted, uses DefaultAppDomain. Use Get-PSHostProcessInfo to display the application domain names.
#>
function Enter-PSHostProcess { param([PSHostProcessInfo]$HostProcessInfo, [String]$AppDomainName) }

<#
.SYNOPSIS
Connects to and enters into an interactive session with a local process.

`Enter-PSHostProcess -CustomPipeName <String> [<CommonParameters>]`
.PARAMETER CustomPipeName
Gets or sets the custom named pipe name to connect to. This is usually used in conjunction with pwsh -CustomPipeName.
#>
function Enter-PSHostProcess { param([String]$CustomPipeName) }

<#
.SYNOPSIS
Starts an interactive session with a remote computer.

`Enter-PSSession [-ComputerName] <String> [-EnableNetworkAccess] [[-Credential] <PSCredential>] [-ConfigurationName <String>] [-Port <Int32>] [-UseSSL] [-ApplicationName <String>] [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies a computer name. This cmdlet starts an interactive session with the specified remote computer. Enter only one computer name. The default is the local computer.
.PARAMETER EnableNetworkAccess
Indicates that this cmdlet adds an interactive security token to loopback sessions. The interactive token lets you run commands in the loopback session that get data from other computers. For example, you can run a command in the session that copies XML files from a remote computer to the local computer.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER ConfigurationName
Specifies the session configuration that's used for the interactive session.
.PARAMETER Port
Specifies the network port on the remote computer that's used for this command.
.PARAMETER UseSSL
Indicates that this cmdlet uses the Secure Sockets Layer (SSL) protocol to establish a connection to the remote computer. By default, SSL isn't used.
.PARAMETER ApplicationName
Specifies the application name segment of the connection URI. Use this parameter to specify the application name when you aren't using the ConnectionURI parameter in the command.
.PARAMETER SessionOption
Sets advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER Authentication
Specifies the mechanism that's used to authenticate the user's credentials. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Enter-PSSession { param([String]$ComputerName, [switch]$EnableNetworkAccess, [PSCredential]$Credential, [String]$ConfigurationName, [Int32]$Port, [switch]$UseSSL, [String]$ApplicationName, [PSSessionOption]$SessionOption, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Starts an interactive session with a remote computer.

`Enter-PSSession [-HostName] <String> [-Options <Hashtable>] [-Port <Int32>] [-UserName <String>] [-KeyFilePath <String>] [-Subsystem <String>] [-ConnectingTimeout <Int32>] [-SSHTransport] [<CommonParameters>]`
.PARAMETER HostName
Specifies a computer name for a Secure Shell (SSH) based connection. 
.PARAMETER Options
Specifies a hashtable of SSH options used when connecting to a remote SSH-based session. The possible options are any values supported by the Unix-based version of the ssh command.
.PARAMETER Port
Specifies the network port on the remote computer that's used for this command.
.PARAMETER UserName
Specifies the user name for the account used to create a session on the remote computer. If the UserName parameter isn't specified then the current logged on username is used. User authentication method depends on how Secure Shell (SSH) is configured on the remote computer.
.PARAMETER KeyFilePath
Specifies a key file path used by Secure Shell (SSH) to authenticate a user on a remote computer.
.PARAMETER Subsystem
Specifies the SSH subsystem used for the new PSSession.
.PARAMETER ConnectingTimeout
Specifies the amount of time in milliseconds allowed for the initial SSH connection to complete. If the connection doesn't complete within the specified time, an error is returned.
.PARAMETER SSHTransport
Indicates that the remote connection is established using Secure Shell (SSH).
#>
function Enter-PSSession { param([String]$HostName, [Hashtable]$Options, [Int32]$Port, [String]$UserName, [String]$KeyFilePath, [String]$Subsystem, [Int32]$ConnectingTimeout, [switch]$SSHTransport) }

<#
.SYNOPSIS
Starts an interactive session with a remote computer.

`Enter-PSSession [[-Session] <PSSession>] [<CommonParameters>]`
.PARAMETER Session
Specifies a PowerShell session (PSSession) to use for the interactive session. This parameter takes a session object. You can also use the Name, InstanceId, or Id parameters to specify a PSSession.
#>
function Enter-PSSession { param([PSSession]$Session) }

<#
.SYNOPSIS
Starts an interactive session with a remote computer.

`Enter-PSSession [[-ConnectionUri] <Uri>] [-EnableNetworkAccess] [[-Credential] <PSCredential>] [-ConfigurationName <String>] [-AllowRedirection] [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ConnectionUri
Specifies a URI that defines the connection endpoint for the session. The URI must be fully qualified. The format of this string is as follows:
.PARAMETER EnableNetworkAccess
Indicates that this cmdlet adds an interactive security token to loopback sessions. The interactive token lets you run commands in the loopback session that get data from other computers. For example, you can run a command in the session that copies XML files from a remote computer to the local computer.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER ConfigurationName
Specifies the session configuration that's used for the interactive session.
.PARAMETER AllowRedirection
Allows redirection of this connection to an alternate Uniform Resource Identifier (URI). By default, redirection isn't allowed.
.PARAMETER SessionOption
Sets advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER Authentication
Specifies the mechanism that's used to authenticate the user's credentials. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function Enter-PSSession { param([Uri]$ConnectionUri, [switch]$EnableNetworkAccess, [PSCredential]$Credential, [String]$ConfigurationName, [switch]$AllowRedirection, [PSSessionOption]$SessionOption, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Starts an interactive session with a remote computer.

`Enter-PSSession [-InstanceId <Guid>] [<CommonParameters>]`
.PARAMETER InstanceId
Specifies the instance ID of an existing session. Enter-PSSession uses the specified session for the interactive session.
#>
function Enter-PSSession { param([Guid]$InstanceId) }

<#
.SYNOPSIS
Starts an interactive session with a remote computer.

`Enter-PSSession [[-Id] <Int32>] [<CommonParameters>]`
.PARAMETER Id
Specifies the ID of an existing session. Enter-PSSession uses the specified session for the interactive session.
#>
function Enter-PSSession { param([Int32]$Id) }

<#
.SYNOPSIS
Starts an interactive session with a remote computer.

`Enter-PSSession [-Name <String>] [<CommonParameters>]`
.PARAMETER Name
Specifies the friendly name of an existing session. Enter-PSSession uses the specified session for the interactive session.
#>
function Enter-PSSession { param([String]$Name) }

<#
.SYNOPSIS
Starts an interactive session with a remote computer.

`Enter-PSSession [-VMId] <Guid> [-Credential] <PSCredential> [-ConfigurationName <String>] [<CommonParameters>]`
.PARAMETER VMId
Specifies the ID of a virtual machine.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER ConfigurationName
Specifies the session configuration that's used for the interactive session.
#>
function Enter-PSSession { param([Guid]$VMId, [PSCredential]$Credential, [String]$ConfigurationName) }

<#
.SYNOPSIS
Starts an interactive session with a remote computer.

`Enter-PSSession [-VMName] <String> [-Credential] <PSCredential> [-ConfigurationName <String>] [<CommonParameters>]`
.PARAMETER VMName
Specifies the name of a virtual machine.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER ConfigurationName
Specifies the session configuration that's used for the interactive session.
#>
function Enter-PSSession { param([String]$VMName, [PSCredential]$Credential, [String]$ConfigurationName) }

<#
.SYNOPSIS
Starts an interactive session with a remote computer.

`Enter-PSSession [-ContainerId] <String> [-ConfigurationName <String>] [-RunAsAdministrator] [<CommonParameters>]`
.PARAMETER ContainerId
Specifies the ID of a container.
.PARAMETER ConfigurationName
Specifies the session configuration that's used for the interactive session.
.PARAMETER RunAsAdministrator
Indicates that the PSSession runs as administrator.
#>
function Enter-PSSession { param([String]$ContainerId, [String]$ConfigurationName, [switch]$RunAsAdministrator) }

<#
.SYNOPSIS
Closes an interactive session with a local process.

`Exit-PSHostProcess [<CommonParameters>]`
#>
function Exit-PSHostProcess { param() }

<#
.SYNOPSIS
Ends an interactive session with a remote computer.

`Exit-PSSession [<CommonParameters>]`
#>
function Exit-PSSession { param() }

<#
.SYNOPSIS
Specifies the module members that are exported.

`Export-ModuleMember [[-Function] <String[]>] [-Cmdlet <String[]>] [-Variable <String[]>] [-Alias <String[]>] [<CommonParameters>]`
.PARAMETER Function
Specifies the functions that are exported from the script module file. Enter the function names. Wildcard characters are permitted. You can also pipe function name strings to Export-ModuleMember.
.PARAMETER Cmdlet
Specifies the cmdlets that are exported from the script module file. Enter the cmdlet names. Wildcard characters are permitted.
.PARAMETER Variable
Specifies the variables that are exported from the script module file. Enter the variable names, without a dollar sign character ($). Wildcard characters are permitted.
.PARAMETER Alias
Specifies the aliases that are exported from the script module file. Enter the alias names. Wildcard characters are permitted.
#>
function Export-ModuleMember { param([String[]]$Function, [String[]]$Cmdlet, [String[]]$Variable, [String[]]$Alias) }

<#
.SYNOPSIS
Performs an operation against each item in a collection of input objects.

`ForEach-Object [-InputObject <PSObject>] [-Begin <ScriptBlock>] [-Process] <ScriptBlock[]> [-End <ScriptBlock>] [-RemainingScripts <ScriptBlock[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the input objects. ForEach-Object runs the scriptblock or operation statement on each input object. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER Begin
Specifies a scriptblock that runs before this cmdlet processes any input objects. This scriptblock is only run once for the entire pipeline. For more information about the begin block, see about_Functions.
.PARAMETER Process
Specifies the operation that's performed on each input object. This scriptblock is run for every object in the pipeline. For more information about the process block, see about_Functions.
.PARAMETER End
Specifies a scriptblock that runs after this cmdlet processes all input objects. This scriptblock is only run once for the entire pipeline. For more information about the end block, see about_Functions.
.PARAMETER RemainingScripts
Specifies all scriptblocks that aren't taken by the Process parameter.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function ForEach-Object { param([PSObject]$InputObject, [ScriptBlock]$Begin, [ScriptBlock[]]$Process, [ScriptBlock]$End, [ScriptBlock[]]$RemainingScripts, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Performs an operation against each item in a collection of input objects.

`ForEach-Object [-InputObject <PSObject>] [-MemberName] <String> [-ArgumentList <Object[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the input objects. ForEach-Object runs the scriptblock or operation statement on each input object. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER MemberName
Specifies the name of the member property to get or the member method to call. The members must be instance members, not static members.
.PARAMETER ArgumentList
Specifies an array of arguments to a method call. For more information about the behavior of ArgumentList, see about_Splatting.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function ForEach-Object { param([PSObject]$InputObject, [String]$MemberName, [Object[]]$ArgumentList, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Performs an operation against each item in a collection of input objects.

`ForEach-Object -Parallel <scriptblock> [-InputObject <psobject>] [-ThrottleLimit <int>] [-TimeoutSeconds <int>] [-AsJob] [-UseNewRunspace] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Parallel
Specifies the scriptblock to be used for parallel processing of input objects. Enter a scriptblock that describes the operation.
.PARAMETER InputObject
Specifies the input objects. ForEach-Object runs the scriptblock or operation statement on each input object. Enter a variable that contains the objects, or type a command or expression that gets the objects.
.PARAMETER ThrottleLimit
Specifies the number of scriptblocks that run in parallel. Input objects are blocked until the running scriptblock count falls below the ThrottleLimit. The default value is 5.
.PARAMETER TimeoutSeconds
Specifies the number of seconds to wait for all input to be processed in parallel. After the specified timeout time, all running scripts are stopped. And any remaining input objects to be processed are ignored. Default value of 0 disables the timeout, and ForEach-Object -Parallel can run indefinitely. Typing Ctrl+C at the command line stops a running ForEach-Object -Parallel command. This parameter can't be used along with the AsJob parameter.
.PARAMETER AsJob
Causes the parallel invocation to run as a PowerShell job. A single job object is returned instead of output from the running scriptblocks. The job object contains child jobs for each parallel scriptblock that runs. You can use the job object with any of the PowerShell job cmdlets to see the running state and retrieve data.
.PARAMETER UseNewRunspace
Causes the parallel invocation to create a new runspace for every loop iteration instead of reusing runspaces from the runspace pool.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function ForEach-Object { param([scriptblock]$Parallel, [psobject]$InputObject, [int]$ThrottleLimit, [int]$TimeoutSeconds, [switch]$AsJob, [switch]$UseNewRunspace, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Gets all commands.

`Get-Command [[-ArgumentList] <Object[]>] [-Verb <string[]>] [-Noun <string[]>] [-Module <string[]>] [-ExcludeModule <string[]>] [-FullyQualifiedModule <ModuleSpecification[]>] [-TotalCount <int>] [-Syntax] [-ShowCommandInfo] [-All] [-ListImported] [-ParameterName <string[]>] [-ParameterType <PSTypeName[]>] [<CommonParameters>]`
.PARAMETER ArgumentList
Specifies an array of arguments. This cmdlet gets information about a cmdlet or function when it's used with the specified parameters ("arguments"). The alias for ArgumentList is Args.
.PARAMETER Verb
Specifies an array of command verbs. This cmdlet gets commands, which include cmdlets, functions, and aliases, that have names that include the specified verb. Enter one or more verbs or verb patterns. Wildcard characters are permitted.
.PARAMETER Noun
Specifies an array of command nouns. This cmdlet gets commands, which include cmdlets, functions, and aliases, that have names that include the specified noun. Enter one or more nouns or noun patterns. Wildcard characters are permitted.
.PARAMETER Module
Specifies an array of modules. This cmdlet gets the commands that came from the specified modules. Enter the names of modules or module objects.
.PARAMETER ExcludeModule
Specify the name of one or more modules to be excluded from the search.
.PARAMETER FullyQualifiedModule
The value can be a module name or a full module specification. PowerShell searches the PSModulePath for the specified module.
.PARAMETER TotalCount
Specifies the number of commands to get. You can use this parameter to limit the output of a command.
.PARAMETER Syntax
Indicates that this cmdlet gets only the following specified data about the command:
.PARAMETER ShowCommandInfo
Indicates that this cmdlet displays command information.
.PARAMETER All
Indicates that this cmdlet gets all commands, including commands of the same type that have the same name. By default, Get-Command gets only the commands that run when you type the command name.
.PARAMETER ListImported
Indicates that this cmdlet gets only commands in the current session.
.PARAMETER ParameterName
Specifies an array of parameter names. This cmdlet gets commands in the session that have the specified parameters. Enter parameter names or parameter aliases. Wildcard characters are supported.
.PARAMETER ParameterType
Specifies an array of parameter names. This cmdlet gets commands in the session that have parameters of the specified type. Enter the full name or partial name of a parameter type. Wildcard characters are supported.
#>
function Get-Command { param([Object[]]$ArgumentList, [string[]]$Verb, [string[]]$Noun, [string[]]$Module, [string[]]$ExcludeModule, [ModuleSpecification[]]$FullyQualifiedModule, [int]$TotalCount, [switch]$Syntax, [switch]$ShowCommandInfo, [switch]$All, [switch]$ListImported, [string[]]$ParameterName, [PSTypeName[]]$ParameterType) }

<#
.SYNOPSIS
Gets all commands.

`Get-Command [[-Name] <string[]>] [[-ArgumentList] <Object[]>] [-Module <string[]>] [-ExcludeModule <string[]>] [-FullyQualifiedModule <ModuleSpecification[]>] [-CommandType <CommandTypes>] [-TotalCount <int>] [-Syntax] [-ShowCommandInfo] [-All] [-ListImported] [-ParameterName <string[]>] [-ParameterType <PSTypeName[]>] [-UseFuzzyMatching] [-FuzzyMinimumDistance <uint>] [-UseAbbreviationExpansion] [<CommonParameters>]`
.PARAMETER Name
Specifies an array of names. This cmdlet gets only commands that have the specified name. Enter a name or name pattern. Wildcard characters are permitted.
.PARAMETER ArgumentList
Specifies an array of arguments. This cmdlet gets information about a cmdlet or function when it's used with the specified parameters ("arguments"). The alias for ArgumentList is Args.
.PARAMETER Module
Specifies an array of modules. This cmdlet gets the commands that came from the specified modules. Enter the names of modules or module objects.
.PARAMETER ExcludeModule
Specify the name of one or more modules to be excluded from the search.
.PARAMETER FullyQualifiedModule
The value can be a module name or a full module specification. PowerShell searches the PSModulePath for the specified module.
.PARAMETER CommandType
Specifies the types of commands that this cmdlet gets. Enter one or more command types. Use CommandType or its alias, Type. By default, Get-Command gets all cmdlets, functions, and aliases.
.PARAMETER TotalCount
Specifies the number of commands to get. You can use this parameter to limit the output of a command.
.PARAMETER Syntax
Indicates that this cmdlet gets only the following specified data about the command:
.PARAMETER ShowCommandInfo
Indicates that this cmdlet displays command information.
.PARAMETER All
Indicates that this cmdlet gets all commands, including commands of the same type that have the same name. By default, Get-Command gets only the commands that run when you type the command name.
.PARAMETER ListImported
Indicates that this cmdlet gets only commands in the current session.
.PARAMETER ParameterName
Specifies an array of parameter names. This cmdlet gets commands in the session that have the specified parameters. Enter parameter names or parameter aliases. Wildcard characters are supported.
.PARAMETER ParameterType
Specifies an array of parameter names. This cmdlet gets commands in the session that have parameters of the specified type. Enter the full name or partial name of a parameter type. Wildcard characters are supported.
.PARAMETER UseFuzzyMatching
Indicates using a fuzzy matching algorithm when finding commands. The order of the output is from closest match to least likely match. Wildcards shouldn't be used with fuzzy matching as it will attempt to match commands that may contain those wildcard characters.
.PARAMETER FuzzyMinimumDistance
This parameter allows filtering fuzzy results to be more or less accurate. The distance is calculated using the Damerau Levenshtein Distance algorithm, which indicates how many steps is the match from the original value. A lower distance is more accurate. A distance of zero is an exact match.
.PARAMETER UseAbbreviationExpansion
Indicates using matching of the characters in the command to find with uppercase characters in a command. For example, i-psdf would match Import-PowerShellDataFile as each of the characters to find matches an uppercase character in the result. When using this type of match, any wildcards will result in no matches.
#>
function Get-Command { param([string[]]$Name, [Object[]]$ArgumentList, [string[]]$Module, [string[]]$ExcludeModule, [ModuleSpecification[]]$FullyQualifiedModule, [CommandTypes]$CommandType, [int]$TotalCount, [switch]$Syntax, [switch]$ShowCommandInfo, [switch]$All, [switch]$ListImported, [string[]]$ParameterName, [PSTypeName[]]$ParameterType, [switch]$UseFuzzyMatching, [uint]$FuzzyMinimumDistance, [switch]$UseAbbreviationExpansion) }

<#
.SYNOPSIS
Gets experimental features.

`Get-ExperimentalFeature [[-Name] <String[]>] [<CommonParameters>]`
.PARAMETER Name
Name or names of specific experimental features to return.
#>
function Get-ExperimentalFeature { param([String[]]$Name) }

<#
.SYNOPSIS
Displays information about PowerShell commands and concepts.

`Get-Help [[-Name] <String>] [-Path <String>] [-Category <String[]>] [-Full] [-Component <String[]>] [-Functionality <String[]>] [-Role <String[]>] [<CommonParameters>]`
#>
function Get-Help { param([String]$Name, [String]$Path, [String[]]$Category, [switch]$Full, [String[]]$Component, [String[]]$Functionality, [String[]]$Role) }

<#
.SYNOPSIS
Displays information about PowerShell commands and concepts.

`Get-Help [[-Name] <String>] [-Path <String>] [-Category <String[]>] -Detailed [-Component <String[]>] [-Functionality <String[]>] [-Role <String[]>] [<CommonParameters>]`
#>
function Get-Help { param([String]$Name, [String]$Path, [String[]]$Category, [switch]$Detailed, [String[]]$Component, [String[]]$Functionality, [String[]]$Role) }

<#
.SYNOPSIS
Displays information about PowerShell commands and concepts.

`Get-Help [[-Name] <String>] [-Path <String>] [-Category <String[]>] -Examples [-Component <String[]>] [-Functionality <String[]>] [-Role <String[]>] [<CommonParameters>]`
#>
function Get-Help { param([String]$Name, [String]$Path, [String[]]$Category, [switch]$Examples, [String[]]$Component, [String[]]$Functionality, [String[]]$Role) }

<#
.SYNOPSIS
Displays information about PowerShell commands and concepts.

`Get-Help [[-Name] <String>] [-Path <String>] [-Category <String[]>] -Parameter <String[]> [-Component <String[]>] [-Functionality <String[]>] [-Role <String[]>] [<CommonParameters>]`
#>
function Get-Help { param([String]$Name, [String]$Path, [String[]]$Category, [String[]]$Parameter, [String[]]$Component, [String[]]$Functionality, [String[]]$Role) }

<#
.SYNOPSIS
Displays information about PowerShell commands and concepts.

`Get-Help [[-Name] <String>] [-Path <String>] [-Category <String[]>] [-Component <String[]>] [-Functionality <String[]>] [-Role <String[]>] -Online [<CommonParameters>]`
#>
function Get-Help { param([String]$Name, [String]$Path, [String[]]$Category, [String[]]$Component, [String[]]$Functionality, [String[]]$Role, [switch]$Online) }

<#
.SYNOPSIS
Displays information about PowerShell commands and concepts.

`Get-Help [[-Name] <String>] [-Path <String>] [-Category <String[]>] [-Component <String[]>] [-Functionality <String[]>] [-Role <String[]>] -ShowWindow [<CommonParameters>]`
#>
function Get-Help { param([String]$Name, [String]$Path, [String[]]$Category, [String[]]$Component, [String[]]$Functionality, [String[]]$Role, [switch]$ShowWindow) }

<#
.SYNOPSIS
Gets a list of the commands entered during the current session.

`Get-History [[-Id] <Int64[]>] [[-Count] <Int32>] [<CommonParameters>]`
.PARAMETER Id
Specifies an array of the IDs of entries in the session history. Get-History gets only specified entries. If you use both the Id and Count parameters in a command, Get-History gets the most recent entries ending with the entry specified by the Id parameter.
.PARAMETER Count
Specifies the number of the most recent history entries that this cmdlet gets. By, default, Get-History gets all entries in the session history. If you use both the Count and Id parameters in a command, the display ends with the command that is specified by the Id parameter.
#>
function Get-History { param([Int64[]]$Id, [Int32]$Count) }

<#
.SYNOPSIS
Gets PowerShell background jobs that are running in the current session.

`Get-Job [-IncludeChildJob] [-ChildJobState <JobState>] [-HasMoreData <Boolean>] [-Before <DateTime>] [-After <DateTime>] [-Newest <Int32>] [[-Id] <Int32[]>] [<CommonParameters>]`
.PARAMETER IncludeChildJob
Indicates that this cmdlet returns child jobs, in addition to parent jobs.
.PARAMETER ChildJobState
Gets only the child jobs that have the specified state. The acceptable values for this parameter are:
.PARAMETER HasMoreData
Indicates whether this cmdlet gets only jobs that have the specified HasMoreData property value. The HasMoreData property indicates whether all job results have been received in the current session. To get jobs that have more results, specify a value of $true. To get jobs that do not have more results, specify a value of $false.
.PARAMETER Before
Gets completed jobs that ended before the specified date and time. Enter a DateTime object.
.PARAMETER After
Gets completed jobs that ended after the specified date and time. Enter a DateTime object, such as one returned by the Get-Date cmdlet or a string that can be converted to a DateTime object, such as Dec 1, 2012 2:00 AM or 11/06.
.PARAMETER Newest
Specifies a number of jobs to get. This cmdlet gets the jobs that ended most recently.
.PARAMETER Id
Specifies an array of IDs of jobs that this cmdlet gets.
#>
function Get-Job { param([switch]$IncludeChildJob, [JobState]$ChildJobState, [Boolean]$HasMoreData, [DateTime]$Before, [DateTime]$After, [Int32]$Newest, [Int32[]]$Id) }

<#
.SYNOPSIS
Gets PowerShell background jobs that are running in the current session.

`Get-Job [-IncludeChildJob] [-ChildJobState <JobState>] [-HasMoreData <Boolean>] [-Before <DateTime>] [-After <DateTime>] [-Newest <Int32>] [-InstanceId] <Guid[]> [<CommonParameters>]`
.PARAMETER IncludeChildJob
Indicates that this cmdlet returns child jobs, in addition to parent jobs.
.PARAMETER ChildJobState
Gets only the child jobs that have the specified state. The acceptable values for this parameter are:
.PARAMETER HasMoreData
Indicates whether this cmdlet gets only jobs that have the specified HasMoreData property value. The HasMoreData property indicates whether all job results have been received in the current session. To get jobs that have more results, specify a value of $true. To get jobs that do not have more results, specify a value of $false.
.PARAMETER Before
Gets completed jobs that ended before the specified date and time. Enter a DateTime object.
.PARAMETER After
Gets completed jobs that ended after the specified date and time. Enter a DateTime object, such as one returned by the Get-Date cmdlet or a string that can be converted to a DateTime object, such as Dec 1, 2012 2:00 AM or 11/06.
.PARAMETER Newest
Specifies a number of jobs to get. This cmdlet gets the jobs that ended most recently.
.PARAMETER InstanceId
Specifies an array of instance IDs of jobs that this cmdlet gets. The default is all jobs.
#>
function Get-Job { param([switch]$IncludeChildJob, [JobState]$ChildJobState, [Boolean]$HasMoreData, [DateTime]$Before, [DateTime]$After, [Int32]$Newest, [Guid[]]$InstanceId) }

<#
.SYNOPSIS
Gets PowerShell background jobs that are running in the current session.

`Get-Job [-IncludeChildJob] [-ChildJobState <JobState>] [-HasMoreData <Boolean>] [-Before <DateTime>] [-After <DateTime>] [-Newest <Int32>] [-Name] <String[]> [<CommonParameters>]`
.PARAMETER IncludeChildJob
Indicates that this cmdlet returns child jobs, in addition to parent jobs.
.PARAMETER ChildJobState
Gets only the child jobs that have the specified state. The acceptable values for this parameter are:
.PARAMETER HasMoreData
Indicates whether this cmdlet gets only jobs that have the specified HasMoreData property value. The HasMoreData property indicates whether all job results have been received in the current session. To get jobs that have more results, specify a value of $true. To get jobs that do not have more results, specify a value of $false.
.PARAMETER Before
Gets completed jobs that ended before the specified date and time. Enter a DateTime object.
.PARAMETER After
Gets completed jobs that ended after the specified date and time. Enter a DateTime object, such as one returned by the Get-Date cmdlet or a string that can be converted to a DateTime object, such as Dec 1, 2012 2:00 AM or 11/06.
.PARAMETER Newest
Specifies a number of jobs to get. This cmdlet gets the jobs that ended most recently.
.PARAMETER Name
Specifies an array of instance friendly names of jobs that this cmdlet gets. Enter a job name, or use wildcard characters to enter a job name pattern. By default, Get-Job gets all jobs in the current session.
#>
function Get-Job { param([switch]$IncludeChildJob, [JobState]$ChildJobState, [Boolean]$HasMoreData, [DateTime]$Before, [DateTime]$After, [Int32]$Newest, [String[]]$Name) }

<#
.SYNOPSIS
Gets PowerShell background jobs that are running in the current session.

`Get-Job [-IncludeChildJob] [-ChildJobState <JobState>] [-HasMoreData <Boolean>] [-Before <DateTime>] [-After <DateTime>] [-Newest <Int32>] [-State] <JobState> [<CommonParameters>]`
.PARAMETER IncludeChildJob
Indicates that this cmdlet returns child jobs, in addition to parent jobs.
.PARAMETER ChildJobState
Gets only the child jobs that have the specified state. The acceptable values for this parameter are:
.PARAMETER HasMoreData
Indicates whether this cmdlet gets only jobs that have the specified HasMoreData property value. The HasMoreData property indicates whether all job results have been received in the current session. To get jobs that have more results, specify a value of $true. To get jobs that do not have more results, specify a value of $false.
.PARAMETER Before
Gets completed jobs that ended before the specified date and time. Enter a DateTime object.
.PARAMETER After
Gets completed jobs that ended after the specified date and time. Enter a DateTime object, such as one returned by the Get-Date cmdlet or a string that can be converted to a DateTime object, such as Dec 1, 2012 2:00 AM or 11/06.
.PARAMETER Newest
Specifies a number of jobs to get. This cmdlet gets the jobs that ended most recently.
.PARAMETER State
Specifies a job state. This cmdlet gets only jobs in the specified state. The acceptable values for this parameter are:
#>
function Get-Job { param([switch]$IncludeChildJob, [JobState]$ChildJobState, [Boolean]$HasMoreData, [DateTime]$Before, [DateTime]$After, [Int32]$Newest, [JobState]$State) }

<#
.SYNOPSIS
Gets PowerShell background jobs that are running in the current session.

`Get-Job [-IncludeChildJob] [-ChildJobState <JobState>] [-HasMoreData <Boolean>] [-Before <DateTime>] [-After <DateTime>] [-Newest <Int32>] [-Command <String[]>] [<CommonParameters>]`
.PARAMETER IncludeChildJob
Indicates that this cmdlet returns child jobs, in addition to parent jobs.
.PARAMETER ChildJobState
Gets only the child jobs that have the specified state. The acceptable values for this parameter are:
.PARAMETER HasMoreData
Indicates whether this cmdlet gets only jobs that have the specified HasMoreData property value. The HasMoreData property indicates whether all job results have been received in the current session. To get jobs that have more results, specify a value of $true. To get jobs that do not have more results, specify a value of $false.
.PARAMETER Before
Gets completed jobs that ended before the specified date and time. Enter a DateTime object.
.PARAMETER After
Gets completed jobs that ended after the specified date and time. Enter a DateTime object, such as one returned by the Get-Date cmdlet or a string that can be converted to a DateTime object, such as Dec 1, 2012 2:00 AM or 11/06.
.PARAMETER Newest
Specifies a number of jobs to get. This cmdlet gets the jobs that ended most recently.
.PARAMETER Command
Specifies an array of commands as strings. This cmdlet gets the jobs that include the specified commands. The default is all jobs. You can use wildcard characters to specify a command pattern.
#>
function Get-Job { param([switch]$IncludeChildJob, [JobState]$ChildJobState, [Boolean]$HasMoreData, [DateTime]$Before, [DateTime]$After, [Int32]$Newest, [String[]]$Command) }

<#
.SYNOPSIS
Gets PowerShell background jobs that are running in the current session.

`Get-Job [-Filter] <Hashtable> [<CommonParameters>]`
.PARAMETER Filter
Specifies a hash table of conditions. This cmdlet gets jobs that satisfy all of the conditions. Enter a hash table where the keys are job properties and the values are job property values.
#>
function Get-Job { param([Hashtable]$Filter) }

<#
.SYNOPSIS
List the modules imported in the current session or that can be imported from the PSModulePath.

`Get-Module [[-Name] <String[]>] [-FullyQualifiedName <ModuleSpecification[]>] [-All] [<CommonParameters>]`
.PARAMETER Name
Specifies names or name patterns of modules that this cmdlet gets. Wildcard characters are permitted. You can also pipe the names to Get-Module. You cannot specify the FullyQualifiedName parameter in the same command as a Name parameter.
.PARAMETER FullyQualifiedName
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER All
Indicates that this cmdlet gets all modules in each module folder, including nested modules, manifest (.psd1) files, script module (.psm1) files, and binary module (.dll) files. Without this parameter, Get-Module gets only the default module in each module folder.
#>
function Get-Module { param([String[]]$Name, [ModuleSpecification[]]$FullyQualifiedName, [switch]$All) }

<#
.SYNOPSIS
List the modules imported in the current session or that can be imported from the PSModulePath.

`Get-Module [[-Name] <String[]>] [-FullyQualifiedName <ModuleSpecification[]>] [-All] [-ListAvailable] [-PSEdition <String>] [-SkipEditionCheck] [-Refresh] [<CommonParameters>]`
.PARAMETER Name
Specifies names or name patterns of modules that this cmdlet gets. Wildcard characters are permitted. You can also pipe the names to Get-Module. You cannot specify the FullyQualifiedName parameter in the same command as a Name parameter.
.PARAMETER FullyQualifiedName
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER All
Indicates that this cmdlet gets all modules in each module folder, including nested modules, manifest (.psd1) files, script module (.psm1) files, and binary module (.dll) files. Without this parameter, Get-Module gets only the default module in each module folder.
.PARAMETER ListAvailable
By default, Get-Module only returns the modules that have been imported into the current session. With this parameter the command lists modules installed in any path included in the $env:PSModulePath environment variable.
.PARAMETER PSEdition
Gets the modules that support specified edition of PowerShell.
.PARAMETER SkipEditionCheck
Skips the check of the CompatiblePSEditions field.
.PARAMETER Refresh
Indicates that this cmdlet refreshes the cache of installed commands. The command cache is created when the session starts. It enables the Get-Command cmdlet to get commands from modules that are not imported into the session.
#>
function Get-Module { param([String[]]$Name, [ModuleSpecification[]]$FullyQualifiedName, [switch]$All, [switch]$ListAvailable, [String]$PSEdition, [switch]$SkipEditionCheck, [switch]$Refresh) }

<#
.SYNOPSIS
List the modules imported in the current session or that can be imported from the PSModulePath.

`Get-Module [[-Name] <String[]>] [-FullyQualifiedName <ModuleSpecification[]>] [-ListAvailable] [-PSEdition <String>] [-SkipEditionCheck] [-Refresh] -PSSession <PSSession> [<CommonParameters>]`
.PARAMETER Name
Specifies names or name patterns of modules that this cmdlet gets. Wildcard characters are permitted. You can also pipe the names to Get-Module. You cannot specify the FullyQualifiedName parameter in the same command as a Name parameter.
.PARAMETER FullyQualifiedName
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER ListAvailable
By default, Get-Module only returns the modules that have been imported into the current session. With this parameter the command lists modules installed in any path included in the $env:PSModulePath environment variable.
.PARAMETER PSEdition
Gets the modules that support specified edition of PowerShell.
.PARAMETER SkipEditionCheck
Skips the check of the CompatiblePSEditions field.
.PARAMETER Refresh
Indicates that this cmdlet refreshes the cache of installed commands. The command cache is created when the session starts. It enables the Get-Command cmdlet to get commands from modules that are not imported into the session.
.PARAMETER PSSession
Gets the modules in the specified user-managed PowerShell session (PSSession). Enter a variable that contains the session, a command that gets the session, such as a Get-PSSession command, or a command that creates the session, such as a New-PSSession command.
#>
function Get-Module { param([String[]]$Name, [ModuleSpecification[]]$FullyQualifiedName, [switch]$ListAvailable, [String]$PSEdition, [switch]$SkipEditionCheck, [switch]$Refresh, [PSSession]$PSSession) }

<#
.SYNOPSIS
List the modules imported in the current session or that can be imported from the PSModulePath.

`Get-Module [[-Name] <String[]>] [-FullyQualifiedName <ModuleSpecification[]>] [-ListAvailable] [-SkipEditionCheck] [-Refresh] -CimSession <CimSession> [-CimResourceUri <Uri>] [-CimNamespace <String>] [<CommonParameters>]`
.PARAMETER Name
Specifies names or name patterns of modules that this cmdlet gets. Wildcard characters are permitted. You can also pipe the names to Get-Module. You cannot specify the FullyQualifiedName parameter in the same command as a Name parameter.
.PARAMETER FullyQualifiedName
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER ListAvailable
By default, Get-Module only returns the modules that have been imported into the current session. With this parameter the command lists modules installed in any path included in the $env:PSModulePath environment variable.
.PARAMETER SkipEditionCheck
Skips the check of the CompatiblePSEditions field.
.PARAMETER Refresh
Indicates that this cmdlet refreshes the cache of installed commands. The command cache is created when the session starts. It enables the Get-Command cmdlet to get commands from modules that are not imported into the session.
.PARAMETER CimSession
Specifies a CIM session on the remote computer. Enter a variable that contains the CIM session or a command that gets the CIM session, such as a Get-CimSession command.
.PARAMETER CimResourceUri
Specifies an alternate location for CIM modules. The default value is the resource URI of the Module Discovery WMI provider on the remote computer.
.PARAMETER CimNamespace
Specifies the namespace of an alternate CIM provider that exposes CIM modules. The default value is the namespace of the Module Discovery WMI provider.
#>
function Get-Module { param([String[]]$Name, [ModuleSpecification[]]$FullyQualifiedName, [switch]$ListAvailable, [switch]$SkipEditionCheck, [switch]$Refresh, [CimSession]$CimSession, [Uri]$CimResourceUri, [String]$CimNamespace) }

<#
.SYNOPSIS
Gets process information about the PowerShell host.

`Get-PSHostProcessInfo [[-Name] <String[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies a process by the process name. To get a process name, run the Get-Process cmdlet.
#>
function Get-PSHostProcessInfo { param([String[]]$Name) }

<#
.SYNOPSIS
Gets process information about the PowerShell host.

`Get-PSHostProcessInfo [-Process] <Process[]> [<CommonParameters>]`
.PARAMETER Process
Specifies a process by the process object. The simplest way to use this parameter is to save the results of a Get-Process command that returns process that you want to enter in a variable, and then specify the variable as the value of this parameter.
#>
function Get-PSHostProcessInfo { param([Process[]]$Process) }

<#
.SYNOPSIS
Gets process information about the PowerShell host.

`Get-PSHostProcessInfo [-Id] <Int32[]> [<CommonParameters>]`
.PARAMETER Id
Specifies a process by the process ID. To get a process ID, run the Get-Process cmdlet.
#>
function Get-PSHostProcessInfo { param([Int32[]]$Id) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-Name <String[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies an array of session names. This cmdlet gets only the sessions that have the specified friendly names. Wildcard characters are permitted.
#>
function Get-PSSession { param([String[]]$Name) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-ComputerName] <String[]> [-ApplicationName <String>] [-ConfigurationName <String>] [-Name <String[]>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-Port <Int32>] [-UseSSL] [-ThrottleLimit <Int32>] [-State <SessionFilterState>] [-SessionOption <PSSessionOption>] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies an array of names of computers. Gets the sessions that connect to the specified computers. Wildcard characters are not permitted. There is no default value.
.PARAMETER ApplicationName
Specifies the name of an application. This cmdlet connects only to sessions that use the specified application.
.PARAMETER ConfigurationName
Specifies the name of a configuration. This cmdlet gets only to sessions that use the specified session configuration.
.PARAMETER Name
Specifies an array of session names. This cmdlet gets only the sessions that have the specified friendly names. Wildcard characters are permitted.
.PARAMETER Credential
Specifies a user credential. This cmdlet runs the command with the permissions of the specified user. Specify a user account that has permission to connect to the remote computer and run a Get-PSSession command. The default is the current user.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate credentials for the session in which the Get-PSSession command runs.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to create the session in which the Get-PSSession command runs. Enter the certificate thumbprint of the certificate.
.PARAMETER Port
Specifies the specified network port that is used for the temporary connection in which the Get-PSSession command runs. To connect to a remote computer, the remote computer must be listening on the port that the connection uses. The default ports are 5985, which is the WinRM port for HTTP, and 5986, which is the WinRM port for HTTPS.
.PARAMETER UseSSL
Indicates that this cmdlet uses the Secure Sockets Layer (SSL) protocol to establish the connection in which the Get-PSSession command runs. By default, SSL is not used. If you use this parameter, but SSL is not available on the port used for the command, the command fails.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run the Get-PSSession command. If you omit this parameter or enter a value of 0 (zero), the default value, 32, is used. The throttle limit applies only to the current command, not to the session or to the computer.
.PARAMETER State
Specifies a session state. This cmdlet gets only sessions in the specified state. The acceptable values for this parameter are: All, Opened, Disconnected, Closed, and Broken. The default value is All.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
#>
function Get-PSSession { param([String[]]$ComputerName, [String]$ApplicationName, [String]$ConfigurationName, [String[]]$Name, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint, [Int32]$Port, [switch]$UseSSL, [Int32]$ThrottleLimit, [SessionFilterState]$State, [PSSessionOption]$SessionOption) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-ComputerName] <String[]> [-ApplicationName <String>] [-ConfigurationName <String>] -InstanceId <Guid[]> [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-Port <Int32>] [-UseSSL] [-ThrottleLimit <Int32>] [-State <SessionFilterState>] [-SessionOption <PSSessionOption>] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies an array of names of computers. Gets the sessions that connect to the specified computers. Wildcard characters are not permitted. There is no default value.
.PARAMETER ApplicationName
Specifies the name of an application. This cmdlet connects only to sessions that use the specified application.
.PARAMETER ConfigurationName
Specifies the name of a configuration. This cmdlet gets only to sessions that use the specified session configuration.
.PARAMETER InstanceId
Specifies an array of instance IDs of sessions. This cmdlet gets only the sessions with the specified instance IDs.
.PARAMETER Credential
Specifies a user credential. This cmdlet runs the command with the permissions of the specified user. Specify a user account that has permission to connect to the remote computer and run a Get-PSSession command. The default is the current user.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate credentials for the session in which the Get-PSSession command runs.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to create the session in which the Get-PSSession command runs. Enter the certificate thumbprint of the certificate.
.PARAMETER Port
Specifies the specified network port that is used for the temporary connection in which the Get-PSSession command runs. To connect to a remote computer, the remote computer must be listening on the port that the connection uses. The default ports are 5985, which is the WinRM port for HTTP, and 5986, which is the WinRM port for HTTPS.
.PARAMETER UseSSL
Indicates that this cmdlet uses the Secure Sockets Layer (SSL) protocol to establish the connection in which the Get-PSSession command runs. By default, SSL is not used. If you use this parameter, but SSL is not available on the port used for the command, the command fails.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run the Get-PSSession command. If you omit this parameter or enter a value of 0 (zero), the default value, 32, is used. The throttle limit applies only to the current command, not to the session or to the computer.
.PARAMETER State
Specifies a session state. This cmdlet gets only sessions in the specified state. The acceptable values for this parameter are: All, Opened, Disconnected, Closed, and Broken. The default value is All.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
#>
function Get-PSSession { param([String[]]$ComputerName, [String]$ApplicationName, [String]$ConfigurationName, [Guid[]]$InstanceId, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint, [Int32]$Port, [switch]$UseSSL, [Int32]$ThrottleLimit, [SessionFilterState]$State, [PSSessionOption]$SessionOption) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-ConnectionUri] <Uri[]> [-ConfigurationName <String>] [-AllowRedirection] [-Name <String[]>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-ThrottleLimit <Int32>] [-State <SessionFilterState>] [-SessionOption <PSSessionOption>] [<CommonParameters>]`
.PARAMETER ConnectionUri
Specifies a URI that defines the connection endpoint for the temporary session in which the Get-PSSession command runs. The URI must be fully qualified.
.PARAMETER ConfigurationName
Specifies the name of a configuration. This cmdlet gets only to sessions that use the specified session configuration.
.PARAMETER AllowRedirection
Indicates that this cmdlet allows redirection of this connection to an alternate Uniform Resource Identifier (URI). By default, PowerShell does not redirect connections.
.PARAMETER Name
Specifies an array of session names. This cmdlet gets only the sessions that have the specified friendly names. Wildcard characters are permitted.
.PARAMETER Credential
Specifies a user credential. This cmdlet runs the command with the permissions of the specified user. Specify a user account that has permission to connect to the remote computer and run a Get-PSSession command. The default is the current user.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate credentials for the session in which the Get-PSSession command runs.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to create the session in which the Get-PSSession command runs. Enter the certificate thumbprint of the certificate.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run the Get-PSSession command. If you omit this parameter or enter a value of 0 (zero), the default value, 32, is used. The throttle limit applies only to the current command, not to the session or to the computer.
.PARAMETER State
Specifies a session state. This cmdlet gets only sessions in the specified state. The acceptable values for this parameter are: All, Opened, Disconnected, Closed, and Broken. The default value is All.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
#>
function Get-PSSession { param([Uri[]]$ConnectionUri, [String]$ConfigurationName, [switch]$AllowRedirection, [String[]]$Name, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint, [Int32]$ThrottleLimit, [SessionFilterState]$State, [PSSessionOption]$SessionOption) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-ConnectionUri] <Uri[]> [-ConfigurationName <String>] [-AllowRedirection] -InstanceId <Guid[]> [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-ThrottleLimit <Int32>] [-State <SessionFilterState>] [-SessionOption <PSSessionOption>] [<CommonParameters>]`
.PARAMETER ConnectionUri
Specifies a URI that defines the connection endpoint for the temporary session in which the Get-PSSession command runs. The URI must be fully qualified.
.PARAMETER ConfigurationName
Specifies the name of a configuration. This cmdlet gets only to sessions that use the specified session configuration.
.PARAMETER AllowRedirection
Indicates that this cmdlet allows redirection of this connection to an alternate Uniform Resource Identifier (URI). By default, PowerShell does not redirect connections.
.PARAMETER InstanceId
Specifies an array of instance IDs of sessions. This cmdlet gets only the sessions with the specified instance IDs.
.PARAMETER Credential
Specifies a user credential. This cmdlet runs the command with the permissions of the specified user. Specify a user account that has permission to connect to the remote computer and run a Get-PSSession command. The default is the current user.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate credentials for the session in which the Get-PSSession command runs.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to create the session in which the Get-PSSession command runs. Enter the certificate thumbprint of the certificate.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run the Get-PSSession command. If you omit this parameter or enter a value of 0 (zero), the default value, 32, is used. The throttle limit applies only to the current command, not to the session or to the computer.
.PARAMETER State
Specifies a session state. This cmdlet gets only sessions in the specified state. The acceptable values for this parameter are: All, Opened, Disconnected, Closed, and Broken. The default value is All.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
#>
function Get-PSSession { param([Uri[]]$ConnectionUri, [String]$ConfigurationName, [switch]$AllowRedirection, [Guid[]]$InstanceId, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint, [Int32]$ThrottleLimit, [SessionFilterState]$State, [PSSessionOption]$SessionOption) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-ConfigurationName <String>] -InstanceId <Guid[]> [-State <SessionFilterState>] -VMName <String[]> [<CommonParameters>]`
.PARAMETER ConfigurationName
Specifies the name of a configuration. This cmdlet gets only to sessions that use the specified session configuration.
.PARAMETER InstanceId
Specifies an array of instance IDs of sessions. This cmdlet gets only the sessions with the specified instance IDs.
.PARAMETER State
Specifies a session state. This cmdlet gets only sessions in the specified state. The acceptable values for this parameter are: All, Opened, Disconnected, Closed, and Broken. The default value is All.
.PARAMETER VMName
Specifies an array of names of virtual machines. This cmdlet starts an interactive session with each of the specified virtual machines. To see the virtual machines that are available to you, use the Get-VM cmdlet.
#>
function Get-PSSession { param([String]$ConfigurationName, [Guid[]]$InstanceId, [SessionFilterState]$State, [String[]]$VMName) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-ConfigurationName <String>] [-Name <String[]>] [-State <SessionFilterState>] -ContainerId <String[]> [<CommonParameters>]`
.PARAMETER ConfigurationName
Specifies the name of a configuration. This cmdlet gets only to sessions that use the specified session configuration.
.PARAMETER Name
Specifies an array of session names. This cmdlet gets only the sessions that have the specified friendly names. Wildcard characters are permitted.
.PARAMETER State
Specifies a session state. This cmdlet gets only sessions in the specified state. The acceptable values for this parameter are: All, Opened, Disconnected, Closed, and Broken. The default value is All.
.PARAMETER ContainerId
Specifies an array of IDs of containers. This cmdlet starts an interactive session with each of the specified containers. Use the docker ps command to get a list of container IDs. For more information, see the help for the docker ps command.
#>
function Get-PSSession { param([String]$ConfigurationName, [String[]]$Name, [SessionFilterState]$State, [String[]]$ContainerId) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-ConfigurationName <String>] -InstanceId <Guid[]> [-State <SessionFilterState>] -ContainerId <String[]> [<CommonParameters>]`
.PARAMETER ConfigurationName
Specifies the name of a configuration. This cmdlet gets only to sessions that use the specified session configuration.
.PARAMETER InstanceId
Specifies an array of instance IDs of sessions. This cmdlet gets only the sessions with the specified instance IDs.
.PARAMETER State
Specifies a session state. This cmdlet gets only sessions in the specified state. The acceptable values for this parameter are: All, Opened, Disconnected, Closed, and Broken. The default value is All.
.PARAMETER ContainerId
Specifies an array of IDs of containers. This cmdlet starts an interactive session with each of the specified containers. Use the docker ps command to get a list of container IDs. For more information, see the help for the docker ps command.
#>
function Get-PSSession { param([String]$ConfigurationName, [Guid[]]$InstanceId, [SessionFilterState]$State, [String[]]$ContainerId) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-ConfigurationName <String>] [-Name <String[]>] [-State <SessionFilterState>] -VMId <Guid[]> [<CommonParameters>]`
.PARAMETER ConfigurationName
Specifies the name of a configuration. This cmdlet gets only to sessions that use the specified session configuration.
.PARAMETER Name
Specifies an array of session names. This cmdlet gets only the sessions that have the specified friendly names. Wildcard characters are permitted.
.PARAMETER State
Specifies a session state. This cmdlet gets only sessions in the specified state. The acceptable values for this parameter are: All, Opened, Disconnected, Closed, and Broken. The default value is All.
.PARAMETER VMId
Specifies an array of ID of virtual machines. This cmdlet starts an interactive session with each of the specified virtual machines. To see the virtual machines that are available to you, use the following command:
#>
function Get-PSSession { param([String]$ConfigurationName, [String[]]$Name, [SessionFilterState]$State, [Guid[]]$VMId) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-ConfigurationName <String>] -InstanceId <Guid[]> [-State <SessionFilterState>] -VMId <Guid[]> [<CommonParameters>]`
.PARAMETER ConfigurationName
Specifies the name of a configuration. This cmdlet gets only to sessions that use the specified session configuration.
.PARAMETER InstanceId
Specifies an array of instance IDs of sessions. This cmdlet gets only the sessions with the specified instance IDs.
.PARAMETER State
Specifies a session state. This cmdlet gets only sessions in the specified state. The acceptable values for this parameter are: All, Opened, Disconnected, Closed, and Broken. The default value is All.
.PARAMETER VMId
Specifies an array of ID of virtual machines. This cmdlet starts an interactive session with each of the specified virtual machines. To see the virtual machines that are available to you, use the following command:
#>
function Get-PSSession { param([String]$ConfigurationName, [Guid[]]$InstanceId, [SessionFilterState]$State, [Guid[]]$VMId) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-ConfigurationName <String>] [-Name <String[]>] [-State <SessionFilterState>] -VMName <String[]> [<CommonParameters>]`
.PARAMETER ConfigurationName
Specifies the name of a configuration. This cmdlet gets only to sessions that use the specified session configuration.
.PARAMETER Name
Specifies an array of session names. This cmdlet gets only the sessions that have the specified friendly names. Wildcard characters are permitted.
.PARAMETER State
Specifies a session state. This cmdlet gets only sessions in the specified state. The acceptable values for this parameter are: All, Opened, Disconnected, Closed, and Broken. The default value is All.
.PARAMETER VMName
Specifies an array of names of virtual machines. This cmdlet starts an interactive session with each of the specified virtual machines. To see the virtual machines that are available to you, use the Get-VM cmdlet.
#>
function Get-PSSession { param([String]$ConfigurationName, [String[]]$Name, [SessionFilterState]$State, [String[]]$VMName) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-InstanceId <Guid[]>] [<CommonParameters>]`
.PARAMETER InstanceId
Specifies an array of instance IDs of sessions. This cmdlet gets only the sessions with the specified instance IDs.
#>
function Get-PSSession { param([Guid[]]$InstanceId) }

<#
.SYNOPSIS
Gets the PowerShell sessions on local and remote computers.

`Get-PSSession [-Id] <Int32[]> [<CommonParameters>]`
.PARAMETER Id
Specifies an array of session IDs. This cmdlet gets only the sessions with the specified IDs. Type one or more IDs, separated by commas, or use the range operator (..) to specify a range of IDs. You cannot use the Id parameter together with the ComputerName parameter.
#>
function Get-PSSession { param([Int32[]]$Id) }

<#
.SYNOPSIS
Gets the capabilities of a specific user on a constrained session configuration.

`Get-PSSessionCapability [-ConfigurationName] <String> [-Username] <String> [-Full] [<CommonParameters>]`
.PARAMETER ConfigurationName
Specifies the constrained session configuration (endpoint) that you are inspecting.
.PARAMETER Username
Specifies the user whose capabilities you are inspecting.
.PARAMETER Full
Indicates that this cmdlet returns the entire initial session state for the specified user at the specified constrained endpoint.
#>
function Get-PSSessionCapability { param([String]$ConfigurationName, [String]$Username, [switch]$Full) }

<#
.SYNOPSIS
Gets the registered session configurations on the computer.

`Get-PSSessionConfiguration [[-Name] <String[]>] [-Force] [<CommonParameters>]`
.PARAMETER Name
Gets only the session configurations with the specified name or name pattern. Enter one or more session configuration names. Wildcards are permitted.
.PARAMETER Force
Suppresses the prompt to restart the WinRM service, if the service is not already running.
#>
function Get-PSSessionConfiguration { param([String[]]$Name, [switch]$Force) }

<#
.SYNOPSIS
Retrieves information about the subsystems registered in PowerShell.

`Get-PSSubsystem [<CommonParameters>]`
#>
function Get-PSSubsystem { param() }

<#
.SYNOPSIS
Retrieves information about the subsystems registered in PowerShell.

`Get-PSSubsystem -Kind <SubsystemKind> [<CommonParameters>]`
.PARAMETER Kind
Specifies the kind of subsystem to be returned. Valid values are: CommandPredictor.
#>
function Get-PSSubsystem { param([SubsystemKind]$Kind) }

<#
.SYNOPSIS
Retrieves information about the subsystems registered in PowerShell.

`Get-PSSubsystem -SubsystemType <Type> [<CommonParameters>]`
.PARAMETER SubsystemType
Specifies the type of subsystem to be returned.
#>
function Get-PSSubsystem { param([Type]$SubsystemType) }

<#
.SYNOPSIS
Adds modules to the current session.

`Import-Module [-Global] [-Prefix <String>] [-Name] <String[]> [-Function <String[]>] [-Cmdlet <String[]>] [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru] [-AsCustomObject] [-MinimumVersion <Version>] [-MaximumVersion <String>] [-RequiredVersion <Version>] [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <String>] [<CommonParameters>]`
.PARAMETER Global
Indicates that this cmdlet imports modules into the global session state so they're available to all commands in the session.
.PARAMETER Prefix
Specifies a prefix that this cmdlet adds to the nouns in the names of imported module members.
.PARAMETER Name
Specifies the names of the modules to import. Enter the name of the module or the name of a file in the module, such as a .psd1, .psm1, .dll, or .ps1 file. File paths are optional. Wildcard characters aren't permitted. You can also pipe module names and filenames to Import-Module.
.PARAMETER Function
Specifies an array of functions that this cmdlet imports from the module into the current session. Wildcard characters are permitted. Some modules automatically export selected functions into your session when you import the module. This parameter lets you select from among the exported functions.
.PARAMETER Cmdlet
Specifies an array of cmdlets that this cmdlet imports from the module into the current session. Wildcard characters are permitted.
.PARAMETER Variable
Specifies an array of variables that this cmdlet imports from the module into the current session. Enter a list of variables. Wildcard characters are permitted.
.PARAMETER Alias
Specifies the aliases that this cmdlet imports from the module into the current session. Enter a comma-separated list of aliases. Wildcard characters are permitted.
.PARAMETER Force
This parameter causes a module to be loaded, or reloaded, over top of the current one. Some modules load external assemblies. The import fails if you are importing a module that loads a newer version of an assembly. The Force parameter can't override the error. You must start a new session to load the new version.
.PARAMETER SkipEditionCheck
Skips the check on the CompatiblePSEditions field.
.PARAMETER PassThru
Returns an object representing the imported module. By default, this cmdlet doesn't generate any output.
.PARAMETER AsCustomObject
Indicates that this cmdlet returns a custom object with members that represent the imported module members. This parameter is valid only for script modules.
.PARAMETER MinimumVersion
Specifies a minimum version. This cmdlet imports only a version of the module that's greater than or equal to the specified value. Use the MinimumVersion parameter name or its alias, Version. If no version qualifies, Import-Module generates an error.
.PARAMETER MaximumVersion
Specifies a maximum version. This cmdlet imports only a version of the module that's less than or equal to the specified value. If no version qualifies, Import-Module returns an error.
.PARAMETER RequiredVersion
Specifies a version of the module that this cmdlet imports. If the version isn't installed, Import-Module generates an error.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, that are passed to a script module during the Import-Module command. This parameter is valid only when you're importing a script module.
.PARAMETER DisableNameChecking
Indicates that this cmdlet suppresses the message that warns you when you import a cmdlet or function whose name includes an unapproved verb or a prohibited character.
.PARAMETER NoClobber
Prevents importing commands that have the same names as existing commands in the current session. By default, Import-Module imports all exported module commands.
.PARAMETER Scope
Specifies a scope to import the module in.
#>
function Import-Module { param([switch]$Global, [String]$Prefix, [String[]]$Name, [String[]]$Function, [String[]]$Cmdlet, [String[]]$Variable, [String[]]$Alias, [switch]$Force, [switch]$SkipEditionCheck, [switch]$PassThru, [switch]$AsCustomObject, [Version]$MinimumVersion, [String]$MaximumVersion, [Version]$RequiredVersion, [Object[]]$ArgumentList, [switch]$DisableNameChecking, [switch]$NoClobber, [String]$Scope) }

<#
.SYNOPSIS
Adds modules to the current session.

`Import-Module [-Global] [-Prefix <String>] [-Name] <String[]> [-Function <String[]>] [-Cmdlet <String[]>] [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru] [-AsCustomObject] [-MinimumVersion <Version>] [-MaximumVersion <String>] [-RequiredVersion <Version>] [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <String>] -PSSession <PSSession> [<CommonParameters>]`
.PARAMETER Global
Indicates that this cmdlet imports modules into the global session state so they're available to all commands in the session.
.PARAMETER Prefix
Specifies a prefix that this cmdlet adds to the nouns in the names of imported module members.
.PARAMETER Name
Specifies the names of the modules to import. Enter the name of the module or the name of a file in the module, such as a .psd1, .psm1, .dll, or .ps1 file. File paths are optional. Wildcard characters aren't permitted. You can also pipe module names and filenames to Import-Module.
.PARAMETER Function
Specifies an array of functions that this cmdlet imports from the module into the current session. Wildcard characters are permitted. Some modules automatically export selected functions into your session when you import the module. This parameter lets you select from among the exported functions.
.PARAMETER Cmdlet
Specifies an array of cmdlets that this cmdlet imports from the module into the current session. Wildcard characters are permitted.
.PARAMETER Variable
Specifies an array of variables that this cmdlet imports from the module into the current session. Enter a list of variables. Wildcard characters are permitted.
.PARAMETER Alias
Specifies the aliases that this cmdlet imports from the module into the current session. Enter a comma-separated list of aliases. Wildcard characters are permitted.
.PARAMETER Force
This parameter causes a module to be loaded, or reloaded, over top of the current one. Some modules load external assemblies. The import fails if you are importing a module that loads a newer version of an assembly. The Force parameter can't override the error. You must start a new session to load the new version.
.PARAMETER SkipEditionCheck
Skips the check on the CompatiblePSEditions field.
.PARAMETER PassThru
Returns an object representing the imported module. By default, this cmdlet doesn't generate any output.
.PARAMETER AsCustomObject
Indicates that this cmdlet returns a custom object with members that represent the imported module members. This parameter is valid only for script modules.
.PARAMETER MinimumVersion
Specifies a minimum version. This cmdlet imports only a version of the module that's greater than or equal to the specified value. Use the MinimumVersion parameter name or its alias, Version. If no version qualifies, Import-Module generates an error.
.PARAMETER MaximumVersion
Specifies a maximum version. This cmdlet imports only a version of the module that's less than or equal to the specified value. If no version qualifies, Import-Module returns an error.
.PARAMETER RequiredVersion
Specifies a version of the module that this cmdlet imports. If the version isn't installed, Import-Module generates an error.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, that are passed to a script module during the Import-Module command. This parameter is valid only when you're importing a script module.
.PARAMETER DisableNameChecking
Indicates that this cmdlet suppresses the message that warns you when you import a cmdlet or function whose name includes an unapproved verb or a prohibited character.
.PARAMETER NoClobber
Prevents importing commands that have the same names as existing commands in the current session. By default, Import-Module imports all exported module commands.
.PARAMETER Scope
Specifies a scope to import the module in.
.PARAMETER PSSession
Specifies a PowerShell user-managed session (PSSession) from which this cmdlet imports modules into the current session. Enter a variable that contains a PSSession or a command that gets a PSSession, such as a Get-PSSession command.
#>
function Import-Module { param([switch]$Global, [String]$Prefix, [String[]]$Name, [String[]]$Function, [String[]]$Cmdlet, [String[]]$Variable, [String[]]$Alias, [switch]$Force, [switch]$SkipEditionCheck, [switch]$PassThru, [switch]$AsCustomObject, [Version]$MinimumVersion, [String]$MaximumVersion, [Version]$RequiredVersion, [Object[]]$ArgumentList, [switch]$DisableNameChecking, [switch]$NoClobber, [String]$Scope, [PSSession]$PSSession) }

<#
.SYNOPSIS
Adds modules to the current session.

`Import-Module [-Global] [-Prefix <String>] [-Name] <String[]> [-Function <String[]>] [-Cmdlet <String[]>] [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru] [-AsCustomObject] [-MinimumVersion <Version>] [-MaximumVersion <String>] [-RequiredVersion <Version>] [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <String>] -CimSession <CimSession> [-CimResourceUri <Uri>] [-CimNamespace <String>] [<CommonParameters>]`
.PARAMETER Global
Indicates that this cmdlet imports modules into the global session state so they're available to all commands in the session.
.PARAMETER Prefix
Specifies a prefix that this cmdlet adds to the nouns in the names of imported module members.
.PARAMETER Name
Specifies the names of the modules to import. Enter the name of the module or the name of a file in the module, such as a .psd1, .psm1, .dll, or .ps1 file. File paths are optional. Wildcard characters aren't permitted. You can also pipe module names and filenames to Import-Module.
.PARAMETER Function
Specifies an array of functions that this cmdlet imports from the module into the current session. Wildcard characters are permitted. Some modules automatically export selected functions into your session when you import the module. This parameter lets you select from among the exported functions.
.PARAMETER Cmdlet
Specifies an array of cmdlets that this cmdlet imports from the module into the current session. Wildcard characters are permitted.
.PARAMETER Variable
Specifies an array of variables that this cmdlet imports from the module into the current session. Enter a list of variables. Wildcard characters are permitted.
.PARAMETER Alias
Specifies the aliases that this cmdlet imports from the module into the current session. Enter a comma-separated list of aliases. Wildcard characters are permitted.
.PARAMETER Force
This parameter causes a module to be loaded, or reloaded, over top of the current one. Some modules load external assemblies. The import fails if you are importing a module that loads a newer version of an assembly. The Force parameter can't override the error. You must start a new session to load the new version.
.PARAMETER SkipEditionCheck
Skips the check on the CompatiblePSEditions field.
.PARAMETER PassThru
Returns an object representing the imported module. By default, this cmdlet doesn't generate any output.
.PARAMETER AsCustomObject
Indicates that this cmdlet returns a custom object with members that represent the imported module members. This parameter is valid only for script modules.
.PARAMETER MinimumVersion
Specifies a minimum version. This cmdlet imports only a version of the module that's greater than or equal to the specified value. Use the MinimumVersion parameter name or its alias, Version. If no version qualifies, Import-Module generates an error.
.PARAMETER MaximumVersion
Specifies a maximum version. This cmdlet imports only a version of the module that's less than or equal to the specified value. If no version qualifies, Import-Module returns an error.
.PARAMETER RequiredVersion
Specifies a version of the module that this cmdlet imports. If the version isn't installed, Import-Module generates an error.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, that are passed to a script module during the Import-Module command. This parameter is valid only when you're importing a script module.
.PARAMETER DisableNameChecking
Indicates that this cmdlet suppresses the message that warns you when you import a cmdlet or function whose name includes an unapproved verb or a prohibited character.
.PARAMETER NoClobber
Prevents importing commands that have the same names as existing commands in the current session. By default, Import-Module imports all exported module commands.
.PARAMETER Scope
Specifies a scope to import the module in.
.PARAMETER CimSession
Specifies a CIM session on the remote computer. Enter a variable that contains the CIM session or a command that gets the CIM session, such as a Get-CimSession command.
.PARAMETER CimResourceUri
Specifies an alternate location for CIM modules. The default value is the resource URI of the Module Discovery WMI provider on the remote computer.
.PARAMETER CimNamespace
Specifies the namespace of an alternate CIM provider that exposes CIM modules. The default value is the namespace of the Module Discovery WMI provider.
#>
function Import-Module { param([switch]$Global, [String]$Prefix, [String[]]$Name, [String[]]$Function, [String[]]$Cmdlet, [String[]]$Variable, [String[]]$Alias, [switch]$Force, [switch]$SkipEditionCheck, [switch]$PassThru, [switch]$AsCustomObject, [Version]$MinimumVersion, [String]$MaximumVersion, [Version]$RequiredVersion, [Object[]]$ArgumentList, [switch]$DisableNameChecking, [switch]$NoClobber, [String]$Scope, [CimSession]$CimSession, [Uri]$CimResourceUri, [String]$CimNamespace) }

<#
.SYNOPSIS
Adds modules to the current session.

`Import-Module [-Name] <string[]> -UseWindowsPowerShell [-Global] [-Prefix <string>] [-Function <string[]>] [-Cmdlet <string[]>] [-Variable <string[]>] [-Alias <string[]>] [-Force] [-PassThru] [-AsCustomObject] [-MinimumVersion <version>] [-MaximumVersion <string>] [-RequiredVersion <version>] [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <string>] [<CommonParameters>]`
.PARAMETER Name
Specifies the names of the modules to import. Enter the name of the module or the name of a file in the module, such as a .psd1, .psm1, .dll, or .ps1 file. File paths are optional. Wildcard characters aren't permitted. You can also pipe module names and filenames to Import-Module.
.PARAMETER UseWindowsPowerShell
Loads module using Windows PowerShell Compatibility functionality. See about_Windows_PowerShell_Compatibility for more information.
.PARAMETER Global
Indicates that this cmdlet imports modules into the global session state so they're available to all commands in the session.
.PARAMETER Prefix
Specifies a prefix that this cmdlet adds to the nouns in the names of imported module members.
.PARAMETER Function
Specifies an array of functions that this cmdlet imports from the module into the current session. Wildcard characters are permitted. Some modules automatically export selected functions into your session when you import the module. This parameter lets you select from among the exported functions.
.PARAMETER Cmdlet
Specifies an array of cmdlets that this cmdlet imports from the module into the current session. Wildcard characters are permitted.
.PARAMETER Variable
Specifies an array of variables that this cmdlet imports from the module into the current session. Enter a list of variables. Wildcard characters are permitted.
.PARAMETER Alias
Specifies the aliases that this cmdlet imports from the module into the current session. Enter a comma-separated list of aliases. Wildcard characters are permitted.
.PARAMETER Force
This parameter causes a module to be loaded, or reloaded, over top of the current one. Some modules load external assemblies. The import fails if you are importing a module that loads a newer version of an assembly. The Force parameter can't override the error. You must start a new session to load the new version.
.PARAMETER PassThru
Returns an object representing the imported module. By default, this cmdlet doesn't generate any output.
.PARAMETER AsCustomObject
Indicates that this cmdlet returns a custom object with members that represent the imported module members. This parameter is valid only for script modules.
.PARAMETER MinimumVersion
Specifies a minimum version. This cmdlet imports only a version of the module that's greater than or equal to the specified value. Use the MinimumVersion parameter name or its alias, Version. If no version qualifies, Import-Module generates an error.
.PARAMETER MaximumVersion
Specifies a maximum version. This cmdlet imports only a version of the module that's less than or equal to the specified value. If no version qualifies, Import-Module returns an error.
.PARAMETER RequiredVersion
Specifies a version of the module that this cmdlet imports. If the version isn't installed, Import-Module generates an error.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, that are passed to a script module during the Import-Module command. This parameter is valid only when you're importing a script module.
.PARAMETER DisableNameChecking
Indicates that this cmdlet suppresses the message that warns you when you import a cmdlet or function whose name includes an unapproved verb or a prohibited character.
.PARAMETER NoClobber
Prevents importing commands that have the same names as existing commands in the current session. By default, Import-Module imports all exported module commands.
.PARAMETER Scope
Specifies a scope to import the module in.
#>
function Import-Module { param([string[]]$Name, [switch]$UseWindowsPowerShell, [switch]$Global, [string]$Prefix, [string[]]$Function, [string[]]$Cmdlet, [string[]]$Variable, [string[]]$Alias, [switch]$Force, [switch]$PassThru, [switch]$AsCustomObject, [version]$MinimumVersion, [string]$MaximumVersion, [version]$RequiredVersion, [Object[]]$ArgumentList, [switch]$DisableNameChecking, [switch]$NoClobber, [string]$Scope) }

<#
.SYNOPSIS
Adds modules to the current session.

`Import-Module [-Global] [-Prefix <String>] [-FullyQualifiedName] <ModuleSpecification[]> [-Function <String[]>] [-Cmdlet <String[]>] [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru] [-AsCustomObject] [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <String>] [<CommonParameters>]`
.PARAMETER Global
Indicates that this cmdlet imports modules into the global session state so they're available to all commands in the session.
.PARAMETER Prefix
Specifies a prefix that this cmdlet adds to the nouns in the names of imported module members.
.PARAMETER FullyQualifiedName
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER Function
Specifies an array of functions that this cmdlet imports from the module into the current session. Wildcard characters are permitted. Some modules automatically export selected functions into your session when you import the module. This parameter lets you select from among the exported functions.
.PARAMETER Cmdlet
Specifies an array of cmdlets that this cmdlet imports from the module into the current session. Wildcard characters are permitted.
.PARAMETER Variable
Specifies an array of variables that this cmdlet imports from the module into the current session. Enter a list of variables. Wildcard characters are permitted.
.PARAMETER Alias
Specifies the aliases that this cmdlet imports from the module into the current session. Enter a comma-separated list of aliases. Wildcard characters are permitted.
.PARAMETER Force
This parameter causes a module to be loaded, or reloaded, over top of the current one. Some modules load external assemblies. The import fails if you are importing a module that loads a newer version of an assembly. The Force parameter can't override the error. You must start a new session to load the new version.
.PARAMETER SkipEditionCheck
Skips the check on the CompatiblePSEditions field.
.PARAMETER PassThru
Returns an object representing the imported module. By default, this cmdlet doesn't generate any output.
.PARAMETER AsCustomObject
Indicates that this cmdlet returns a custom object with members that represent the imported module members. This parameter is valid only for script modules.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, that are passed to a script module during the Import-Module command. This parameter is valid only when you're importing a script module.
.PARAMETER DisableNameChecking
Indicates that this cmdlet suppresses the message that warns you when you import a cmdlet or function whose name includes an unapproved verb or a prohibited character.
.PARAMETER NoClobber
Prevents importing commands that have the same names as existing commands in the current session. By default, Import-Module imports all exported module commands.
.PARAMETER Scope
Specifies a scope to import the module in.
#>
function Import-Module { param([switch]$Global, [String]$Prefix, [ModuleSpecification[]]$FullyQualifiedName, [String[]]$Function, [String[]]$Cmdlet, [String[]]$Variable, [String[]]$Alias, [switch]$Force, [switch]$SkipEditionCheck, [switch]$PassThru, [switch]$AsCustomObject, [Object[]]$ArgumentList, [switch]$DisableNameChecking, [switch]$NoClobber, [String]$Scope) }

<#
.SYNOPSIS
Adds modules to the current session.

`Import-Module [-Global] [-Prefix <String>] [-FullyQualifiedName] <ModuleSpecification[]> [-Function <String[]>] [-Cmdlet <String[]>] [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru] [-AsCustomObject] [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <String>] -PSSession <PSSession> [<CommonParameters>]`
.PARAMETER Global
Indicates that this cmdlet imports modules into the global session state so they're available to all commands in the session.
.PARAMETER Prefix
Specifies a prefix that this cmdlet adds to the nouns in the names of imported module members.
.PARAMETER FullyQualifiedName
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER Function
Specifies an array of functions that this cmdlet imports from the module into the current session. Wildcard characters are permitted. Some modules automatically export selected functions into your session when you import the module. This parameter lets you select from among the exported functions.
.PARAMETER Cmdlet
Specifies an array of cmdlets that this cmdlet imports from the module into the current session. Wildcard characters are permitted.
.PARAMETER Variable
Specifies an array of variables that this cmdlet imports from the module into the current session. Enter a list of variables. Wildcard characters are permitted.
.PARAMETER Alias
Specifies the aliases that this cmdlet imports from the module into the current session. Enter a comma-separated list of aliases. Wildcard characters are permitted.
.PARAMETER Force
This parameter causes a module to be loaded, or reloaded, over top of the current one. Some modules load external assemblies. The import fails if you are importing a module that loads a newer version of an assembly. The Force parameter can't override the error. You must start a new session to load the new version.
.PARAMETER SkipEditionCheck
Skips the check on the CompatiblePSEditions field.
.PARAMETER PassThru
Returns an object representing the imported module. By default, this cmdlet doesn't generate any output.
.PARAMETER AsCustomObject
Indicates that this cmdlet returns a custom object with members that represent the imported module members. This parameter is valid only for script modules.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, that are passed to a script module during the Import-Module command. This parameter is valid only when you're importing a script module.
.PARAMETER DisableNameChecking
Indicates that this cmdlet suppresses the message that warns you when you import a cmdlet or function whose name includes an unapproved verb or a prohibited character.
.PARAMETER NoClobber
Prevents importing commands that have the same names as existing commands in the current session. By default, Import-Module imports all exported module commands.
.PARAMETER Scope
Specifies a scope to import the module in.
.PARAMETER PSSession
Specifies a PowerShell user-managed session (PSSession) from which this cmdlet imports modules into the current session. Enter a variable that contains a PSSession or a command that gets a PSSession, such as a Get-PSSession command.
#>
function Import-Module { param([switch]$Global, [String]$Prefix, [ModuleSpecification[]]$FullyQualifiedName, [String[]]$Function, [String[]]$Cmdlet, [String[]]$Variable, [String[]]$Alias, [switch]$Force, [switch]$SkipEditionCheck, [switch]$PassThru, [switch]$AsCustomObject, [Object[]]$ArgumentList, [switch]$DisableNameChecking, [switch]$NoClobber, [String]$Scope, [PSSession]$PSSession) }

<#
.SYNOPSIS
Adds modules to the current session.

`Import-Module [-FullyQualifiedName] <ModuleSpecification[]> -UseWindowsPowerShell [-Global] [-Prefix <string>] [-Function <string[]>] [-Cmdlet <string[]>] [-Variable <string[]>] [-Alias <string[]>] [-Force] [-PassThru] [-AsCustomObject] [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <string>] [<CommonParameters>]`
.PARAMETER FullyQualifiedName
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER UseWindowsPowerShell
Loads module using Windows PowerShell Compatibility functionality. See about_Windows_PowerShell_Compatibility for more information.
.PARAMETER Global
Indicates that this cmdlet imports modules into the global session state so they're available to all commands in the session.
.PARAMETER Prefix
Specifies a prefix that this cmdlet adds to the nouns in the names of imported module members.
.PARAMETER Function
Specifies an array of functions that this cmdlet imports from the module into the current session. Wildcard characters are permitted. Some modules automatically export selected functions into your session when you import the module. This parameter lets you select from among the exported functions.
.PARAMETER Cmdlet
Specifies an array of cmdlets that this cmdlet imports from the module into the current session. Wildcard characters are permitted.
.PARAMETER Variable
Specifies an array of variables that this cmdlet imports from the module into the current session. Enter a list of variables. Wildcard characters are permitted.
.PARAMETER Alias
Specifies the aliases that this cmdlet imports from the module into the current session. Enter a comma-separated list of aliases. Wildcard characters are permitted.
.PARAMETER Force
This parameter causes a module to be loaded, or reloaded, over top of the current one. Some modules load external assemblies. The import fails if you are importing a module that loads a newer version of an assembly. The Force parameter can't override the error. You must start a new session to load the new version.
.PARAMETER PassThru
Returns an object representing the imported module. By default, this cmdlet doesn't generate any output.
.PARAMETER AsCustomObject
Indicates that this cmdlet returns a custom object with members that represent the imported module members. This parameter is valid only for script modules.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, that are passed to a script module during the Import-Module command. This parameter is valid only when you're importing a script module.
.PARAMETER DisableNameChecking
Indicates that this cmdlet suppresses the message that warns you when you import a cmdlet or function whose name includes an unapproved verb or a prohibited character.
.PARAMETER NoClobber
Prevents importing commands that have the same names as existing commands in the current session. By default, Import-Module imports all exported module commands.
.PARAMETER Scope
Specifies a scope to import the module in.
#>
function Import-Module { param([ModuleSpecification[]]$FullyQualifiedName, [switch]$UseWindowsPowerShell, [switch]$Global, [string]$Prefix, [string[]]$Function, [string[]]$Cmdlet, [string[]]$Variable, [string[]]$Alias, [switch]$Force, [switch]$PassThru, [switch]$AsCustomObject, [Object[]]$ArgumentList, [switch]$DisableNameChecking, [switch]$NoClobber, [string]$Scope) }

<#
.SYNOPSIS
Adds modules to the current session.

`Import-Module [-Global] [-Prefix <String>] [-Assembly] <Assembly[]> [-Function <String[]>] [-Cmdlet <String[]>] [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru] [-AsCustomObject] [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <String>] [<CommonParameters>]`
.PARAMETER Global
Indicates that this cmdlet imports modules into the global session state so they're available to all commands in the session.
.PARAMETER Prefix
Specifies a prefix that this cmdlet adds to the nouns in the names of imported module members.
.PARAMETER Assembly
Specifies an array of assembly objects. This cmdlet imports the cmdlets and providers implemented in the specified assembly objects. Enter a variable that contains assembly objects or a command that creates assembly objects. You can also pipe an assembly object to Import-Module.
.PARAMETER Function
Specifies an array of functions that this cmdlet imports from the module into the current session. Wildcard characters are permitted. Some modules automatically export selected functions into your session when you import the module. This parameter lets you select from among the exported functions.
.PARAMETER Cmdlet
Specifies an array of cmdlets that this cmdlet imports from the module into the current session. Wildcard characters are permitted.
.PARAMETER Variable
Specifies an array of variables that this cmdlet imports from the module into the current session. Enter a list of variables. Wildcard characters are permitted.
.PARAMETER Alias
Specifies the aliases that this cmdlet imports from the module into the current session. Enter a comma-separated list of aliases. Wildcard characters are permitted.
.PARAMETER Force
This parameter causes a module to be loaded, or reloaded, over top of the current one. Some modules load external assemblies. The import fails if you are importing a module that loads a newer version of an assembly. The Force parameter can't override the error. You must start a new session to load the new version.
.PARAMETER SkipEditionCheck
Skips the check on the CompatiblePSEditions field.
.PARAMETER PassThru
Returns an object representing the imported module. By default, this cmdlet doesn't generate any output.
.PARAMETER AsCustomObject
Indicates that this cmdlet returns a custom object with members that represent the imported module members. This parameter is valid only for script modules.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, that are passed to a script module during the Import-Module command. This parameter is valid only when you're importing a script module.
.PARAMETER DisableNameChecking
Indicates that this cmdlet suppresses the message that warns you when you import a cmdlet or function whose name includes an unapproved verb or a prohibited character.
.PARAMETER NoClobber
Prevents importing commands that have the same names as existing commands in the current session. By default, Import-Module imports all exported module commands.
.PARAMETER Scope
Specifies a scope to import the module in.
#>
function Import-Module { param([switch]$Global, [String]$Prefix, [Assembly[]]$Assembly, [String[]]$Function, [String[]]$Cmdlet, [String[]]$Variable, [String[]]$Alias, [switch]$Force, [switch]$SkipEditionCheck, [switch]$PassThru, [switch]$AsCustomObject, [Object[]]$ArgumentList, [switch]$DisableNameChecking, [switch]$NoClobber, [String]$Scope) }

<#
.SYNOPSIS
Adds modules to the current session.

`Import-Module [-Global] [-Prefix <String>] [-Function <String[]>] [-Cmdlet <String[]>] [-Variable <String[]>] [-Alias <String[]>] [-Force] [-SkipEditionCheck] [-PassThru] [-AsCustomObject] [-ModuleInfo] <PSModuleInfo[]> [-ArgumentList <Object[]>] [-DisableNameChecking] [-NoClobber] [-Scope <String>] [<CommonParameters>]`
.PARAMETER Global
Indicates that this cmdlet imports modules into the global session state so they're available to all commands in the session.
.PARAMETER Prefix
Specifies a prefix that this cmdlet adds to the nouns in the names of imported module members.
.PARAMETER Function
Specifies an array of functions that this cmdlet imports from the module into the current session. Wildcard characters are permitted. Some modules automatically export selected functions into your session when you import the module. This parameter lets you select from among the exported functions.
.PARAMETER Cmdlet
Specifies an array of cmdlets that this cmdlet imports from the module into the current session. Wildcard characters are permitted.
.PARAMETER Variable
Specifies an array of variables that this cmdlet imports from the module into the current session. Enter a list of variables. Wildcard characters are permitted.
.PARAMETER Alias
Specifies the aliases that this cmdlet imports from the module into the current session. Enter a comma-separated list of aliases. Wildcard characters are permitted.
.PARAMETER Force
This parameter causes a module to be loaded, or reloaded, over top of the current one. Some modules load external assemblies. The import fails if you are importing a module that loads a newer version of an assembly. The Force parameter can't override the error. You must start a new session to load the new version.
.PARAMETER SkipEditionCheck
Skips the check on the CompatiblePSEditions field.
.PARAMETER PassThru
Returns an object representing the imported module. By default, this cmdlet doesn't generate any output.
.PARAMETER AsCustomObject
Indicates that this cmdlet returns a custom object with members that represent the imported module members. This parameter is valid only for script modules.
.PARAMETER ModuleInfo
Specifies an array of module objects to import. Enter a variable that contains the module objects, or a command that gets the module objects, such as the following command: Get-Module -ListAvailable. You can also pipe module objects to Import-Module.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, that are passed to a script module during the Import-Module command. This parameter is valid only when you're importing a script module.
.PARAMETER DisableNameChecking
Indicates that this cmdlet suppresses the message that warns you when you import a cmdlet or function whose name includes an unapproved verb or a prohibited character.
.PARAMETER NoClobber
Prevents importing commands that have the same names as existing commands in the current session. By default, Import-Module imports all exported module commands.
.PARAMETER Scope
Specifies a scope to import the module in.
#>
function Import-Module { param([switch]$Global, [String]$Prefix, [String[]]$Function, [String[]]$Cmdlet, [String[]]$Variable, [String[]]$Alias, [switch]$Force, [switch]$SkipEditionCheck, [switch]$PassThru, [switch]$AsCustomObject, [PSModuleInfo[]]$ModuleInfo, [Object[]]$ArgumentList, [switch]$DisableNameChecking, [switch]$NoClobber, [String]$Scope) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [-StrictMode <Version>] [-ScriptBlock] <ScriptBlock> [-NoNewScope] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER ScriptBlock
Specifies the commands to run. Enclose the commands in braces ({}) to create a scriptblock. When using Invoke-Command to run a command remotely, any variables in the command are evaluated on the remote computer.
.PARAMETER NoNewScope
Indicates that this cmdlet runs the specified command in the current scope. By default, Invoke-Command runs commands in their own scope.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
#>
function Invoke-Command { param([Version]$StrictMode, [ScriptBlock]$ScriptBlock, [switch]$NoNewScope, [PSObject]$InputObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [[-Session] <PSSession[]>] [-ThrottleLimit <Int32>] [-AsJob] [-HideComputerName] [-JobName <String>] [-FilePath] <String> [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER Session
Specifies an array of sessions in which this cmdlet runs the command. Enter a variable that contains PSSession objects or a command that creates or gets the PSSession objects, such as a New-PSSession or Get-PSSession command.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER JobName
Specifies a friendly name for the background job. By default, jobs are named Job<n>, where <n> is an ordinal number.
.PARAMETER FilePath
Specifies a local script that this cmdlet runs on one or more remote computers. Enter the path and filename of the script, or pipe a script path to Invoke-Command. The script must exist on the local computer or in a directory that the local computer can access. Use ArgumentList to specify the values of parameters in the script.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
#>
function Invoke-Command { param([PSSession[]]$Session, [Int32]$ThrottleLimit, [switch]$AsJob, [switch]$HideComputerName, [String]$JobName, [String]$FilePath, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [[-Session] <PSSession[]>] [-ThrottleLimit <Int32>] [-AsJob] [-HideComputerName] [-JobName <String>] [-ScriptBlock] <ScriptBlock> [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER Session
Specifies an array of sessions in which this cmdlet runs the command. Enter a variable that contains PSSession objects or a command that creates or gets the PSSession objects, such as a New-PSSession or Get-PSSession command.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER JobName
Specifies a friendly name for the background job. By default, jobs are named Job<n>, where <n> is an ordinal number.
.PARAMETER ScriptBlock
Specifies the commands to run. Enclose the commands in braces ({}) to create a scriptblock. When using Invoke-Command to run a command remotely, any variables in the command are evaluated on the remote computer.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
#>
function Invoke-Command { param([PSSession[]]$Session, [Int32]$ThrottleLimit, [switch]$AsJob, [switch]$HideComputerName, [String]$JobName, [ScriptBlock]$ScriptBlock, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [[-ComputerName] <String[]>] [-Credential <PSCredential>] [-Port <Int32>] [-UseSSL] [-ConfigurationName <String>] [-ApplicationName <String>] [-ThrottleLimit <Int32>] [-AsJob] [-InDisconnectedSession] [-SessionName <String[]>] [-HideComputerName] [-JobName <String>] [-FilePath] <String> [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>] [-EnableNetworkAccess] [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies the computers on which the command runs. The default is the local computer.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER Port
Specifies the network port on the remote computer that is used for this command. To connect to a remote computer, the remote computer must be listening on the port that the connection uses. The default ports are 5985 (WinRM port for HTTP) and 5986 (WinRM port for HTTPS).
.PARAMETER UseSSL
Indicates that this cmdlet uses the Secure Sockets Layer (SSL) protocol to establish a connection to the remote computer. By default, SSL isn't used.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER ApplicationName
Specifies the application name segment of the connection URI. Use this parameter to specify the application name when you aren't using the ConnectionURI parameter in the command.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER InDisconnectedSession
Indicates that this cmdlet runs a command or script in a disconnected session.
.PARAMETER SessionName
Specifies a friendly name for a disconnected session. You can use the name to refer to the session in subsequent commands, such as a Get-PSSession command. This parameter is valid only with the InDisconnectedSession parameter.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER JobName
Specifies a friendly name for the background job. By default, jobs are named Job<n>, where <n> is an ordinal number.
.PARAMETER FilePath
Specifies a local script that this cmdlet runs on one or more remote computers. Enter the path and filename of the script, or pipe a script path to Invoke-Command. The script must exist on the local computer or in a directory that the local computer can access. Use ArgumentList to specify the values of parameters in the script.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER Authentication
Specifies the mechanism that's used to authenticate the user's credentials. CredSSP authentication is available only in Windows Vista, Windows Server 2008, and later versions of the Windows operating system.
.PARAMETER EnableNetworkAccess
Indicates that this cmdlet adds an interactive security token to loopback sessions. The interactive token lets you run commands in the loopback session that get data from other computers. For example, you can run a command in the session that copies XML files from a remote computer to the local computer.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
#>
function Invoke-Command { param([String[]]$ComputerName, [PSCredential]$Credential, [Int32]$Port, [switch]$UseSSL, [String]$ConfigurationName, [String]$ApplicationName, [Int32]$ThrottleLimit, [switch]$AsJob, [switch]$InDisconnectedSession, [String[]]$SessionName, [switch]$HideComputerName, [String]$JobName, [String]$FilePath, [PSSessionOption]$SessionOption, [AuthenticationMechanism]$Authentication, [switch]$EnableNetworkAccess, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [[-ComputerName] <String[]>] [-Credential <PSCredential>] [-Port <Int32>] [-UseSSL] [-ConfigurationName <String>] [-ApplicationName <String>] [-ThrottleLimit <Int32>] [-AsJob] [-InDisconnectedSession] [-SessionName <String[]>] [-HideComputerName] [-JobName <String>] [-ScriptBlock] <ScriptBlock> [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>] [-EnableNetworkAccess] [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies the computers on which the command runs. The default is the local computer.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER Port
Specifies the network port on the remote computer that is used for this command. To connect to a remote computer, the remote computer must be listening on the port that the connection uses. The default ports are 5985 (WinRM port for HTTP) and 5986 (WinRM port for HTTPS).
.PARAMETER UseSSL
Indicates that this cmdlet uses the Secure Sockets Layer (SSL) protocol to establish a connection to the remote computer. By default, SSL isn't used.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER ApplicationName
Specifies the application name segment of the connection URI. Use this parameter to specify the application name when you aren't using the ConnectionURI parameter in the command.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER InDisconnectedSession
Indicates that this cmdlet runs a command or script in a disconnected session.
.PARAMETER SessionName
Specifies a friendly name for a disconnected session. You can use the name to refer to the session in subsequent commands, such as a Get-PSSession command. This parameter is valid only with the InDisconnectedSession parameter.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER JobName
Specifies a friendly name for the background job. By default, jobs are named Job<n>, where <n> is an ordinal number.
.PARAMETER ScriptBlock
Specifies the commands to run. Enclose the commands in braces ({}) to create a scriptblock. When using Invoke-Command to run a command remotely, any variables in the command are evaluated on the remote computer.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER Authentication
Specifies the mechanism that's used to authenticate the user's credentials. CredSSP authentication is available only in Windows Vista, Windows Server 2008, and later versions of the Windows operating system.
.PARAMETER EnableNetworkAccess
Indicates that this cmdlet adds an interactive security token to loopback sessions. The interactive token lets you run commands in the loopback session that get data from other computers. For example, you can run a command in the session that copies XML files from a remote computer to the local computer.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to connect to the disconnected session. Enter the certificate thumbprint of the certificate.
#>
function Invoke-Command { param([String[]]$ComputerName, [PSCredential]$Credential, [Int32]$Port, [switch]$UseSSL, [String]$ConfigurationName, [String]$ApplicationName, [Int32]$ThrottleLimit, [switch]$AsJob, [switch]$InDisconnectedSession, [String[]]$SessionName, [switch]$HideComputerName, [String]$JobName, [ScriptBlock]$ScriptBlock, [PSSessionOption]$SessionOption, [AuthenticationMechanism]$Authentication, [switch]$EnableNetworkAccess, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [-Credential <PSCredential>] [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [[-ConnectionUri] <Uri[]>] [-AsJob] [-InDisconnectedSession] [-HideComputerName] [-JobName <String>] [-ScriptBlock] <ScriptBlock> [-AllowRedirection] [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>] [-EnableNetworkAccess] [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER ConnectionUri
Specifies a Uniform Resource Identifier (URI) that defines the connection endpoint of the session. The URI must be fully qualified.
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER InDisconnectedSession
Indicates that this cmdlet runs a command or script in a disconnected session.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER JobName
Specifies a friendly name for the background job. By default, jobs are named Job<n>, where <n> is an ordinal number.
.PARAMETER ScriptBlock
Specifies the commands to run. Enclose the commands in braces ({}) to create a scriptblock. When using Invoke-Command to run a command remotely, any variables in the command are evaluated on the remote computer.
.PARAMETER AllowRedirection
Allows redirection of this connection to an alternate Uniform Resource Identifier (URI).
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER Authentication
Specifies the mechanism that's used to authenticate the user's credentials. CredSSP authentication is available only in Windows Vista, Windows Server 2008, and later versions of the Windows operating system.
.PARAMETER EnableNetworkAccess
Indicates that this cmdlet adds an interactive security token to loopback sessions. The interactive token lets you run commands in the loopback session that get data from other computers. For example, you can run a command in the session that copies XML files from a remote computer to the local computer.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to connect to the disconnected session. Enter the certificate thumbprint of the certificate.
#>
function Invoke-Command { param([PSCredential]$Credential, [String]$ConfigurationName, [Int32]$ThrottleLimit, [Uri[]]$ConnectionUri, [switch]$AsJob, [switch]$InDisconnectedSession, [switch]$HideComputerName, [String]$JobName, [ScriptBlock]$ScriptBlock, [switch]$AllowRedirection, [PSSessionOption]$SessionOption, [AuthenticationMechanism]$Authentication, [switch]$EnableNetworkAccess, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [-Credential <PSCredential>] [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [[-ConnectionUri] <Uri[]>] [-AsJob] [-InDisconnectedSession] [-HideComputerName] [-JobName <String>] [-FilePath] <String> [-AllowRedirection] [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>] [-EnableNetworkAccess] [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER ConnectionUri
Specifies a Uniform Resource Identifier (URI) that defines the connection endpoint of the session. The URI must be fully qualified.
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER InDisconnectedSession
Indicates that this cmdlet runs a command or script in a disconnected session.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER JobName
Specifies a friendly name for the background job. By default, jobs are named Job<n>, where <n> is an ordinal number.
.PARAMETER FilePath
Specifies a local script that this cmdlet runs on one or more remote computers. Enter the path and filename of the script, or pipe a script path to Invoke-Command. The script must exist on the local computer or in a directory that the local computer can access. Use ArgumentList to specify the values of parameters in the script.
.PARAMETER AllowRedirection
Allows redirection of this connection to an alternate Uniform Resource Identifier (URI).
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER Authentication
Specifies the mechanism that's used to authenticate the user's credentials. CredSSP authentication is available only in Windows Vista, Windows Server 2008, and later versions of the Windows operating system.
.PARAMETER EnableNetworkAccess
Indicates that this cmdlet adds an interactive security token to loopback sessions. The interactive token lets you run commands in the loopback session that get data from other computers. For example, you can run a command in the session that copies XML files from a remote computer to the local computer.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
#>
function Invoke-Command { param([PSCredential]$Credential, [String]$ConfigurationName, [Int32]$ThrottleLimit, [Uri[]]$ConnectionUri, [switch]$AsJob, [switch]$InDisconnectedSession, [switch]$HideComputerName, [String]$JobName, [String]$FilePath, [switch]$AllowRedirection, [PSSessionOption]$SessionOption, [AuthenticationMechanism]$Authentication, [switch]$EnableNetworkAccess, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command -Credential <PSCredential> [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-AsJob] [-HideComputerName] [-ScriptBlock] <ScriptBlock> [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [-VMId] <Guid[]> [<CommonParameters>]`
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER ScriptBlock
Specifies the commands to run. Enclose the commands in braces ({}) to create a scriptblock. When using Invoke-Command to run a command remotely, any variables in the command are evaluated on the remote computer.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
.PARAMETER VMId
Specifies an array of IDs of virtual machines.
#>
function Invoke-Command { param([PSCredential]$Credential, [String]$ConfigurationName, [Int32]$ThrottleLimit, [switch]$AsJob, [switch]$HideComputerName, [ScriptBlock]$ScriptBlock, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList, [Guid[]]$VMId) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command -Credential <PSCredential> [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-AsJob] [-HideComputerName] [-ScriptBlock] <ScriptBlock> [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] -VMName <String[]> [<CommonParameters>]`
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER ScriptBlock
Specifies the commands to run. Enclose the commands in braces ({}) to create a scriptblock. When using Invoke-Command to run a command remotely, any variables in the command are evaluated on the remote computer.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
.PARAMETER VMName
Specifies an array of names of virtual machines.
#>
function Invoke-Command { param([PSCredential]$Credential, [String]$ConfigurationName, [Int32]$ThrottleLimit, [switch]$AsJob, [switch]$HideComputerName, [ScriptBlock]$ScriptBlock, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList, [String[]]$VMName) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command -Credential <PSCredential> [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-AsJob] [-HideComputerName] [-FilePath] <String> [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [-VMId] <Guid[]> [<CommonParameters>]`
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER FilePath
Specifies a local script that this cmdlet runs on one or more remote computers. Enter the path and filename of the script, or pipe a script path to Invoke-Command. The script must exist on the local computer or in a directory that the local computer can access. Use ArgumentList to specify the values of parameters in the script.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
.PARAMETER VMId
Specifies an array of IDs of virtual machines.
#>
function Invoke-Command { param([PSCredential]$Credential, [String]$ConfigurationName, [Int32]$ThrottleLimit, [switch]$AsJob, [switch]$HideComputerName, [String]$FilePath, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList, [Guid[]]$VMId) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command -Credential <PSCredential> [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-AsJob] [-HideComputerName] [-FilePath] <String> [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] -VMName <String[]> [<CommonParameters>]`
.PARAMETER Credential
Specifies a user account that has permission to perform this action. The default is the current user.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER FilePath
Specifies a local script that this cmdlet runs on one or more remote computers. Enter the path and filename of the script, or pipe a script path to Invoke-Command. The script must exist on the local computer or in a directory that the local computer can access. Use ArgumentList to specify the values of parameters in the script.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
.PARAMETER VMName
Specifies an array of names of virtual machines.
#>
function Invoke-Command { param([PSCredential]$Credential, [String]$ConfigurationName, [Int32]$ThrottleLimit, [switch]$AsJob, [switch]$HideComputerName, [String]$FilePath, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList, [String[]]$VMName) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [-Port <Int32>] [-AsJob] [-HideComputerName] [-JobName <String>] [-ScriptBlock] <ScriptBlock> -HostName <String[]> [-UserName <String>] [-KeyFilePath <String>] [-Subsystem <String>] [-ConnectingTimeout <Int32>] [-SSHTransport] [-Options <Hashtable>] [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER Port
Specifies the network port on the remote computer that is used for this command. To connect to a remote computer, the remote computer must be listening on the port that the connection uses. The default ports are 5985 (WinRM port for HTTP) and 5986 (WinRM port for HTTPS).
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER JobName
Specifies a friendly name for the background job. By default, jobs are named Job<n>, where <n> is an ordinal number.
.PARAMETER ScriptBlock
Specifies the commands to run. Enclose the commands in braces ({}) to create a scriptblock. When using Invoke-Command to run a command remotely, any variables in the command are evaluated on the remote computer.
.PARAMETER HostName
Specifies an array of computer names for a Secure Shell (SSH) based connection. This is similar to the ComputerName parameter except that the connection to the remote computer is made using SSH rather than Windows WinRM.
.PARAMETER UserName
Specifies the username for the account used to run a command on the remote computer. The user authentication method depends on how Secure Shell (SSH) is configured on the remote computer.
.PARAMETER KeyFilePath
Specifies a key file path used by Secure Shell (SSH) to authenticate a user on a remote computer.
.PARAMETER Subsystem
Specifies the SSH subsystem used for the new PSSession.
.PARAMETER ConnectingTimeout
Specifies the amount of time in milliseconds allowed for the initial SSH connection to complete. If the connection doesn't complete within the specified time, an error is returned.
.PARAMETER SSHTransport
Indicates that the remote connection is established using Secure Shell (SSH).
.PARAMETER Options
Specifies a hashtable of SSH options used when connecting to a remote SSH-based session. The possible options are any values supported by the Unix-based version of the ssh command.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
#>
function Invoke-Command { param([Int32]$Port, [switch]$AsJob, [switch]$HideComputerName, [String]$JobName, [ScriptBlock]$ScriptBlock, [String[]]$HostName, [String]$UserName, [String]$KeyFilePath, [String]$Subsystem, [Int32]$ConnectingTimeout, [switch]$SSHTransport, [Hashtable]$Options, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-AsJob] [-HideComputerName] [-JobName <String>] [-ScriptBlock] <ScriptBlock> [-RunAsAdministrator] [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] -ContainerId <String[]> [<CommonParameters>]`
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER JobName
Specifies a friendly name for the background job. By default, jobs are named Job<n>, where <n> is an ordinal number.
.PARAMETER ScriptBlock
Specifies the commands to run. Enclose the commands in braces ({}) to create a scriptblock. When using Invoke-Command to run a command remotely, any variables in the command are evaluated on the remote computer.
.PARAMETER RunAsAdministrator
Indicates that this cmdlet invokes a command as an Administrator.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
.PARAMETER ContainerId
Specifies an array of container IDs.
#>
function Invoke-Command { param([String]$ConfigurationName, [Int32]$ThrottleLimit, [switch]$AsJob, [switch]$HideComputerName, [String]$JobName, [ScriptBlock]$ScriptBlock, [switch]$RunAsAdministrator, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList, [String[]]$ContainerId) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-AsJob] [-HideComputerName] [-JobName <String>] [-FilePath] <String> [-RunAsAdministrator] [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] -ContainerId <String[]> [<CommonParameters>]`
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0, the default value, 32, is used.
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER JobName
Specifies a friendly name for the background job. By default, jobs are named Job<n>, where <n> is an ordinal number.
.PARAMETER FilePath
Specifies a local script that this cmdlet runs on one or more remote computers. Enter the path and filename of the script, or pipe a script path to Invoke-Command. The script must exist on the local computer or in a directory that the local computer can access. Use ArgumentList to specify the values of parameters in the script.
.PARAMETER RunAsAdministrator
Indicates that this cmdlet invokes a command as an Administrator.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
.PARAMETER ContainerId
Specifies an array of container IDs.
#>
function Invoke-Command { param([String]$ConfigurationName, [Int32]$ThrottleLimit, [switch]$AsJob, [switch]$HideComputerName, [String]$JobName, [String]$FilePath, [switch]$RunAsAdministrator, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList, [String[]]$ContainerId) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [-AsJob] [-HideComputerName] [-JobName <String>] [-ScriptBlock] <ScriptBlock> -SSHConnection <Hashtable[]> [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER JobName
Specifies a friendly name for the background job. By default, jobs are named Job<n>, where <n> is an ordinal number.
.PARAMETER ScriptBlock
Specifies the commands to run. Enclose the commands in braces ({}) to create a scriptblock. When using Invoke-Command to run a command remotely, any variables in the command are evaluated on the remote computer.
.PARAMETER SSHConnection
This parameter takes an array of hash tables where each hash table contains one or more connection parameters needed to establish a Secure Shell (SSH) connection. The SSHConnection parameter is useful for creating multiple sessions where each session requires different connection information.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
#>
function Invoke-Command { param([switch]$AsJob, [switch]$HideComputerName, [String]$JobName, [ScriptBlock]$ScriptBlock, [Hashtable[]]$SSHConnection, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [-AsJob] [-HideComputerName] [-FilePath] <String> -HostName <String[]> [-UserName <String>] [-KeyFilePath <String>] [-Subsystem <String>] [-ConnectingTimeout <Int32>] [-SSHTransport] [-Options <Hashtable>] [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER FilePath
Specifies a local script that this cmdlet runs on one or more remote computers. Enter the path and filename of the script, or pipe a script path to Invoke-Command. The script must exist on the local computer or in a directory that the local computer can access. Use ArgumentList to specify the values of parameters in the script.
.PARAMETER HostName
Specifies an array of computer names for a Secure Shell (SSH) based connection. This is similar to the ComputerName parameter except that the connection to the remote computer is made using SSH rather than Windows WinRM.
.PARAMETER UserName
Specifies the username for the account used to run a command on the remote computer. The user authentication method depends on how Secure Shell (SSH) is configured on the remote computer.
.PARAMETER KeyFilePath
Specifies a key file path used by Secure Shell (SSH) to authenticate a user on a remote computer.
.PARAMETER Subsystem
Specifies the SSH subsystem used for the new PSSession.
.PARAMETER ConnectingTimeout
Specifies the amount of time in milliseconds allowed for the initial SSH connection to complete. If the connection doesn't complete within the specified time, an error is returned.
.PARAMETER SSHTransport
Indicates that the remote connection is established using Secure Shell (SSH).
.PARAMETER Options
Specifies a hashtable of SSH options used when connecting to a remote SSH-based session. The possible options are any values supported by the Unix-based version of the ssh command.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
#>
function Invoke-Command { param([switch]$AsJob, [switch]$HideComputerName, [String]$FilePath, [String[]]$HostName, [String]$UserName, [String]$KeyFilePath, [String]$Subsystem, [Int32]$ConnectingTimeout, [switch]$SSHTransport, [Hashtable]$Options, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Runs commands on local and remote computers.

`Invoke-Command [-AsJob] [-HideComputerName] [-FilePath] <String> -SSHConnection <Hashtable[]> [-RemoteDebug] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER AsJob
Indicates that this cmdlet runs the command as a background job on a remote computer. Use this parameter to run commands that take an extensive time to finish.
.PARAMETER HideComputerName
Indicates that this cmdlet omits the computer name of each object from the output display. By default, the name of the computer that generated the object appears in the display.
.PARAMETER FilePath
Specifies a local script that this cmdlet runs on one or more remote computers. Enter the path and filename of the script, or pipe a script path to Invoke-Command. The script must exist on the local computer or in a directory that the local computer can access. Use ArgumentList to specify the values of parameters in the script.
.PARAMETER SSHConnection
This parameter takes an array of hash tables where each hash table contains one or more connection parameters needed to establish a Secure Shell (SSH) connection. The SSHConnection parameter is useful for creating multiple sessions where each session requires different connection information.
.PARAMETER RemoteDebug
Used to run the invoked command in debug mode in the remote PowerShell session.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects or type a command or expression that gets the objects.
.PARAMETER ArgumentList
Supplies the values of parameters for the scriptblock. The parameters in the scriptblock are passed by position from the array value supplied to ArgumentList. This is known as array splatting. For more information about the behavior of ArgumentList, see about_Splatting.
#>
function Invoke-Command { param([switch]$AsJob, [switch]$HideComputerName, [String]$FilePath, [Hashtable[]]$SSHConnection, [switch]$RemoteDebug, [PSObject]$InputObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Runs commands from the session history.

`Invoke-History [[-Id] <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Id
Specifies the Id of a command in the history. You can type the Id number of the command or the first few characters of the command.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Invoke-History { param([String]$Id, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a new dynamic module that exists only in memory.

`New-Module [-ScriptBlock] <ScriptBlock> [-Function <String[]>] [-Cmdlet <String[]>] [-ReturnResult] [-AsCustomObject] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER ScriptBlock
Specifies the contents of the dynamic module. Enclose the contents in braces ({}) to create a scriptblock. This parameter is required.
.PARAMETER Function
Specifies an array of functions that this cmdlet exports from the module into the current session. Enter a comma-separated list of functions. Wildcard characters are permitted. By default, all functions defined in a module are exported.
.PARAMETER Cmdlet
Specifies an array of cmdlets that this cmdlet exports from the module into the current session. Enter a comma-separated list of cmdlets. Wildcard characters are permitted. By default, all cmdlets in the module are exported.
.PARAMETER ReturnResult
Indicates that this cmdlet runs the scriptblock and returns the scriptblock results instead of returning a module object.
.PARAMETER AsCustomObject
Indicates that this cmdlet returns a custom object that represents the dynamic module. The module members are implemented as script methods of the custom object, but they are not imported into the session. You can save the custom object in a variable and use dot notation to invoke the members.
.PARAMETER ArgumentList
Specifies an array of arguments which are parameter values that are passed to the scriptblock. For more information about the behavior of ArgumentList, see about_Splatting.
#>
function New-Module { param([ScriptBlock]$ScriptBlock, [String[]]$Function, [String[]]$Cmdlet, [switch]$ReturnResult, [switch]$AsCustomObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Creates a new dynamic module that exists only in memory.

`New-Module [-Name] <String> [-ScriptBlock] <ScriptBlock> [-Function <String[]>] [-Cmdlet <String[]>] [-ReturnResult] [-AsCustomObject] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies a name for the new module. You can also pipe a module name to New-Module.
.PARAMETER ScriptBlock
Specifies the contents of the dynamic module. Enclose the contents in braces ({}) to create a scriptblock. This parameter is required.
.PARAMETER Function
Specifies an array of functions that this cmdlet exports from the module into the current session. Enter a comma-separated list of functions. Wildcard characters are permitted. By default, all functions defined in a module are exported.
.PARAMETER Cmdlet
Specifies an array of cmdlets that this cmdlet exports from the module into the current session. Enter a comma-separated list of cmdlets. Wildcard characters are permitted. By default, all cmdlets in the module are exported.
.PARAMETER ReturnResult
Indicates that this cmdlet runs the scriptblock and returns the scriptblock results instead of returning a module object.
.PARAMETER AsCustomObject
Indicates that this cmdlet returns a custom object that represents the dynamic module. The module members are implemented as script methods of the custom object, but they are not imported into the session. You can save the custom object in a variable and use dot notation to invoke the members.
.PARAMETER ArgumentList
Specifies an array of arguments which are parameter values that are passed to the scriptblock. For more information about the behavior of ArgumentList, see about_Splatting.
#>
function New-Module { param([String]$Name, [ScriptBlock]$ScriptBlock, [String[]]$Function, [String[]]$Cmdlet, [switch]$ReturnResult, [switch]$AsCustomObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Creates a new module manifest.

`New-ModuleManifest [-Path] <String> [-NestedModules <Object[]>] [-Guid <Guid>] [-Author <String>] [-CompanyName <String>] [-Copyright <String>] [-RootModule <String>] [-ModuleVersion <Version>] [-Description <String>] [-ProcessorArchitecture <ProcessorArchitecture>] [-PowerShellVersion <Version>] [-CLRVersion <Version>] [-DotNetFrameworkVersion <Version>] [-PowerShellHostName <String>] [-PowerShellHostVersion <Version>] [-RequiredModules <Object[]>] [-TypesToProcess <String[]>] [-FormatsToProcess <String[]>] [-ScriptsToProcess <String[]>] [-RequiredAssemblies <String[]>] [-FileList <String[]>] [-ModuleList <Object[]>] [-FunctionsToExport <String[]>] [-AliasesToExport <String[]>] [-VariablesToExport <String[]>] [-CmdletsToExport <String[]>] [-DscResourcesToExport <String[]>] [-CompatiblePSEditions <String[]>] [-PrivateData <Object>] [-Tags <String[]>] [-ProjectUri <Uri>] [-LicenseUri <Uri>] [-IconUri <Uri>] [-ReleaseNotes <String>] [-Prerelease <String>] [-RequireLicenseAcceptance] [-ExternalModuleDependencies <String[]>] [-HelpInfoUri <String>] [-PassThru] [-DefaultCommandPrefix <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path and file name of the new module manifest. Enter a path and file name with a .psd1 file name extension, such as $PSHOME\Modules\MyModule\MyModule.psd1. The Path parameter is required.
.PARAMETER NestedModules
Specifies script modules (.psm1) and binary modules (.dll) that are imported into the module's session state. The files in the NestedModules key run in the order in which they're listed in the value.
.PARAMETER Guid
Specifies a unique identifier for the module. The GUID can be used to distinguish among modules with the same name.
.PARAMETER Author
Specifies the module author.
.PARAMETER CompanyName
Identifies the company or vendor who created the module.
.PARAMETER Copyright
Specifies a copyright statement for the module.
.PARAMETER RootModule
Specifies the primary or root file of the module. Enter the file name of a script (.ps1), a script module (.psm1), a module manifest(.psd1), an assembly (.dll), a cmdlet definition XML file (.cdxml), or a workflow (.xaml). When the module is imported, the members that are exported from the root module file are imported into the caller's session state.
.PARAMETER ModuleVersion
Specifies the module's version.
.PARAMETER Description
Describes the contents of the module.
.PARAMETER ProcessorArchitecture
Specifies the processor architecture that the module requires. Valid values are x86, AMD64, IA64, MSIL, and None (unknown or unspecified).
.PARAMETER PowerShellVersion
Specifies the minimum version of PowerShell that works with this module. For example, you can enter 1.0, 2.0, or 3.0 as the parameter's value. It must be in an X.X format. For example, if you submit 5, PowerShell will throw an error.
.PARAMETER DotNetFrameworkVersion
Specifies the minimum version of the Microsoft .NET Framework that the module requires.
.PARAMETER PowerShellHostName
Specifies the name of the PowerShell host program that the module requires. Enter the name of the host program, such as Windows PowerShell ISE Host or ConsoleHost. Wildcards aren't permitted.
.PARAMETER PowerShellHostVersion
Specifies the minimum version of the PowerShell host program that works with the module. Enter a version number, such as 1.1.
.PARAMETER RequiredModules
Specifies modules that must be in the global session state. If the required modules aren't in the global session state, PowerShell imports them. If the required modules aren't available, the Import-Module command fails.
.PARAMETER TypesToProcess
Specifies the type files (.ps1xml) that run when the module is imported.
.PARAMETER FormatsToProcess
Specifies the formatting files (.ps1xml) that run when the module is imported.
.PARAMETER ScriptsToProcess
Specifies script (.ps1) files that run in the caller's session state when the module is imported. You can use these scripts to prepare an environment, just as you might use a login script.
.PARAMETER RequiredAssemblies
Specifies the assembly (.dll) files that the module requires. Enter the assembly file names. PowerShell loads the specified assemblies before updating types or formats, importing nested modules, or importing the module file that is specified in the value of the RootModule key.
.PARAMETER FileList
Specifies all items that are included in the module.
.PARAMETER ModuleList
Lists all modules that are included in this module.
.PARAMETER FunctionsToExport
Specifies the functions that the module exports. Wildcards are permitted.
.PARAMETER AliasesToExport
Specifies the aliases that the module exports. Wildcards are permitted.
.PARAMETER VariablesToExport
Specifies the variables that the module exports. Wildcards are permitted.
.PARAMETER CmdletsToExport
Specifies the cmdlets that the module exports. Wildcards are permitted.
.PARAMETER DscResourcesToExport
Specifies the Desired State Configuration (DSC) resources that the module exports. Wildcards are permitted.
.PARAMETER CompatiblePSEditions
Specifies the module's compatible PSEditions. For information about PSEdition, see Modules with compatible PowerShell Editions.
.PARAMETER PrivateData
Specifies data that is passed to the module when it's imported.
.PARAMETER Tags
Specifies an array of tags.
.PARAMETER ProjectUri
Specifies the URL of a web page about this project.
.PARAMETER LicenseUri
Specifies the URL of licensing terms for the module.
.PARAMETER IconUri
Specifies the URL of an icon for the module. The specified icon is displayed on the gallery web page for the module.
.PARAMETER ReleaseNotes
Specifies release notes.
.PARAMETER Prerelease
Prerelease string of this module. Adding a Prerelease string identifies the module as a prerelease version. When the module is published to the PowerShell Gallery, this data is used to identify prerelease packages. To acquire prerelease packages from the Gallery, you must use the AllowPrerelease parameter with the PowerShellGet commands Find-Module, Install-Module, Update-Module, and Save-Module.
.PARAMETER RequireLicenseAcceptance
Flag to indicate whether the module requires explicit user acceptance for install, update, or save.
.PARAMETER ExternalModuleDependencies
A list of external modules that this module is depends on. This list is only used to document the module's dependencies and is not enforced by PowerShell. It's not used by the PowerShellGet or PSResourceGet commands, or by the PowerShell Gallery.
.PARAMETER HelpInfoUri
Specifies the internet address of the HelpInfo XML file for the module. Enter a Uniform Resource Identifier (URI) that begins with http or https.
.PARAMETER PassThru
Writes the resulting module manifest to the console and creates a .psd1 file. By default, this cmdlet doesn't generate any output.
.PARAMETER DefaultCommandPrefix
Specifies a prefix that is prepended to the nouns of all commands in the module when they're imported into a session. Enter a prefix string. Prefixes prevent command name conflicts in a user's session.
.PARAMETER WhatIf
Shows what would happen if New-ModuleManifest runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-ModuleManifest { param([String]$Path, [Object[]]$NestedModules, [Guid]$Guid, [String]$Author, [String]$CompanyName, [String]$Copyright, [String]$RootModule, [Version]$ModuleVersion, [String]$Description, [ProcessorArchitecture]$ProcessorArchitecture, [Version]$PowerShellVersion, [Version]$CLRVersion, [Version]$DotNetFrameworkVersion, [String]$PowerShellHostName, [Version]$PowerShellHostVersion, [Object[]]$RequiredModules, [String[]]$TypesToProcess, [String[]]$FormatsToProcess, [String[]]$ScriptsToProcess, [String[]]$RequiredAssemblies, [String[]]$FileList, [Object[]]$ModuleList, [String[]]$FunctionsToExport, [String[]]$AliasesToExport, [String[]]$VariablesToExport, [String[]]$CmdletsToExport, [String[]]$DscResourcesToExport, [String[]]$CompatiblePSEditions, [Object]$PrivateData, [String[]]$Tags, [Uri]$ProjectUri, [Uri]$LicenseUri, [Uri]$IconUri, [String]$ReleaseNotes, [String]$Prerelease, [switch]$RequireLicenseAcceptance, [String[]]$ExternalModuleDependencies, [String]$HelpInfoUri, [switch]$PassThru, [String]$DefaultCommandPrefix, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a file that defines a set of capabilities to be exposed through a session configuration.

`New-PSRoleCapabilityFile [-Path] <String> [-Guid <Guid>] [-Author <String>] [-Description <String>] [-CompanyName <String>] [-Copyright <String>] [-ModulesToImport <Object[]>] [-VisibleAliases <String[]>] [-VisibleCmdlets <Object[]>] [-VisibleFunctions <Object[]>] [-VisibleExternalCommands <String[]>] [-VisibleProviders <String[]>] [-ScriptsToProcess <String[]>] [-AliasDefinitions <IDictionary[]>] [-FunctionDefinitions <IDictionary[]>] [-VariableDefinitions <Object>] [-EnvironmentVariables <IDictionary>] [-TypesToProcess <String[]>] [-FormatsToProcess <String[]>] [-AssembliesToLoad <String[]>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path and filename of the role capability file. The file must have a .psrc filename extension.
.PARAMETER Guid
Specifies a unique identifier for the role capability file. If you omit this parameter, New-PSRoleCapabilityFile generates a GUID for the file. To create a new GUID in PowerShell, type [guid]::NewGuid().
.PARAMETER Author
Specifies the user that created the role capability file.
.PARAMETER Description
Specifies a description for the role capability file.
.PARAMETER CompanyName
Identifies the company that created the role capability file. The default value is Unknown.
.PARAMETER Copyright
Specifies a copyright for the role capability file. If you omit this parameter, New-PSRoleCapabilityFile generates a copyright statement using the value of the Author parameter.
.PARAMETER ModulesToImport
Specifies the modules that are automatically imported into sessions that use the role capability file. By default, all the commands in listed modules are visible. When used with VisibleCmdlets or VisibleFunctions, the commands visible from the specified modules can be restricted.
.PARAMETER VisibleAliases
Limits the aliases in the session to those aliases specified in the value of this parameter, plus any aliases that you define in the AliasDefinition parameter. Wildcard characters are supported. By default, all aliases that are defined by the PowerShell engine and all aliases that modules export are visible in the session.
.PARAMETER VisibleCmdlets
Limits the cmdlets in the session to those specified in the value of this parameter. Wildcard characters and Module Qualified Names are supported.
.PARAMETER VisibleFunctions
Limits the functions in the session to those specified in the value of this parameter, plus any functions that you define in the FunctionDefinitions parameter. Wildcard characters are supported.
.PARAMETER VisibleExternalCommands
Limits the external binaries, scripts and commands that can be executed in the session to those specified in the value of this parameter.
.PARAMETER VisibleProviders
Limits the PowerShell providers in the session to those specified in the value of this parameter. Wildcard characters are supported.
.PARAMETER ScriptsToProcess
Specifies scripts to add to sessions that use the role capability file. Enter the path and file names of the scripts. The value of this parameter must be a full or absolute path of the script file names.
.PARAMETER AliasDefinitions
Adds the specified aliases to sessions that use the role capability file. Enter a hash table with the following keys:
.PARAMETER FunctionDefinitions
Adds the specified functions to sessions that expose the role capability. Enter a hash table with the following keys:
.PARAMETER VariableDefinitions
Specifies variables to add to sessions that use the role capability file. Enter a hash table with the following keys:
.PARAMETER EnvironmentVariables
Specifies the environment variables for sessions that expose this role capability file. Enter a hash table in which the keys are the environment variable names and the values are the environment variable values.
.PARAMETER TypesToProcess
Specifies type files (.ps1xml) to add to sessions that use the role capability file. Enter the type filenames. The value of this parameter must be a full or absolute path of the type filenames.
.PARAMETER FormatsToProcess
Specifies the formatting files (.ps1xml) that run in sessions that use the role capability file. The value of this parameter must be a full or absolute path of the formatting files.
.PARAMETER AssembliesToLoad
Specifies the assemblies to load into the sessions that use the role capability file.
#>
function New-PSRoleCapabilityFile { param([String]$Path, [Guid]$Guid, [String]$Author, [String]$Description, [String]$CompanyName, [String]$Copyright, [Object[]]$ModulesToImport, [String[]]$VisibleAliases, [Object[]]$VisibleCmdlets, [Object[]]$VisibleFunctions, [String[]]$VisibleExternalCommands, [String[]]$VisibleProviders, [String[]]$ScriptsToProcess, [IDictionary[]]$AliasDefinitions, [IDictionary[]]$FunctionDefinitions, [Object]$VariableDefinitions, [IDictionary]$EnvironmentVariables, [String[]]$TypesToProcess, [String[]]$FormatsToProcess, [String[]]$AssembliesToLoad) }

<#
.SYNOPSIS
Creates a persistent connection to a local or remote computer.

`New-PSSession [[-ComputerName] <String[]>] [-Credential <PSCredential>] [-Name <String[]>] [-EnableNetworkAccess] [-ConfigurationName <String>] [-Port <Int32>] [-UseSSL] [-ApplicationName <String>] [-ThrottleLimit <Int32>] [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies an array of names of computers. This cmdlet creates a persistent connection (PSSession) to the specified computer. If you enter multiple computer names, New-PSSession creates multiple PSSession objects, one for each computer. The default is the local computer.
.PARAMETER Credential
Specifies a user account that has permission to do this action. The default is the current user.
.PARAMETER Name
Specifies a friendly name for the PSSession.
.PARAMETER EnableNetworkAccess
Indicates that this cmdlet adds an interactive security token to loopback sessions. The interactive token lets you run commands in the loopback session that get data from other computers. For example, you can run a command in the session that copies XML files from a remote computer to the local computer.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER Port
Specifies the network port on the remote computer that is used for this connection. To connect to a remote computer, the remote computer must be listening on the port that the connection uses. The default ports are 5985, which is the WinRM port for HTTP, and 5986, which is the WinRM port for HTTPS.
.PARAMETER UseSSL
Indicates that this cmdlet uses the SSL protocol to establish a connection to the remote computer. By default, SSL is not used.
.PARAMETER ApplicationName
Specifies the application name segment of the connection URI. Use this parameter to specify the application name when you are not using the ConnectionURI parameter in the command.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0 (zero), the default value, 32, is used.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate the user's credentials. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function New-PSSession { param([String[]]$ComputerName, [PSCredential]$Credential, [String[]]$Name, [switch]$EnableNetworkAccess, [String]$ConfigurationName, [Int32]$Port, [switch]$UseSSL, [String]$ApplicationName, [Int32]$ThrottleLimit, [PSSessionOption]$SessionOption, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Creates a persistent connection to a local or remote computer.

`New-PSSession [-Credential <PSCredential>] [-Name <String[]>] [-EnableNetworkAccess] [-ConfigurationName <String>] [-ThrottleLimit <Int32>] [-ConnectionUri] <Uri[]> [-AllowRedirection] [-SessionOption <PSSessionOption>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [<CommonParameters>]`
.PARAMETER Credential
Specifies a user account that has permission to do this action. The default is the current user.
.PARAMETER Name
Specifies a friendly name for the PSSession.
.PARAMETER EnableNetworkAccess
Indicates that this cmdlet adds an interactive security token to loopback sessions. The interactive token lets you run commands in the loopback session that get data from other computers. For example, you can run a command in the session that copies XML files from a remote computer to the local computer.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0 (zero), the default value, 32, is used.
.PARAMETER ConnectionUri
Specifies a URI that defines the connection endpoint for the session. The URI must be fully qualified. The format of this string is as follows:
.PARAMETER AllowRedirection
Indicates that this cmdlet allows redirection of this connection to an alternate Uniform Resource Identifier (URI).
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate the user's credentials. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to perform this action. Enter the certificate thumbprint of the certificate.
#>
function New-PSSession { param([PSCredential]$Credential, [String[]]$Name, [switch]$EnableNetworkAccess, [String]$ConfigurationName, [Int32]$ThrottleLimit, [Uri[]]$ConnectionUri, [switch]$AllowRedirection, [PSSessionOption]$SessionOption, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint) }

<#
.SYNOPSIS
Creates a persistent connection to a local or remote computer.

`New-PSSession -Credential <PSCredential> [-Name <String[]>] [-ConfigurationName <String>] [-VMId] <Guid[]> [-ThrottleLimit <Int32>] [<CommonParameters>]`
.PARAMETER Credential
Specifies a user account that has permission to do this action. The default is the current user.
.PARAMETER Name
Specifies a friendly name for the PSSession.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER VMId
Specifies an array of virtual machine IDs. This cmdlet starts a PowerShell Direct interactive session with each of the specified virtual machines. For more information, see Virtual Machine automation and management using PowerShell.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0 (zero), the default value, 32, is used.
#>
function New-PSSession { param([PSCredential]$Credential, [String[]]$Name, [String]$ConfigurationName, [Guid[]]$VMId, [Int32]$ThrottleLimit) }

<#
.SYNOPSIS
Creates a persistent connection to a local or remote computer.

`New-PSSession -Credential <PSCredential> [-Name <String[]>] [-ConfigurationName <String>] -VMName <String[]> [-ThrottleLimit <Int32>] [<CommonParameters>]`
.PARAMETER Credential
Specifies a user account that has permission to do this action. The default is the current user.
.PARAMETER Name
Specifies a friendly name for the PSSession.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER VMName
Specifies an array of names of virtual machines. This cmdlet starts a PowerShell Direct interactive session with each of the specified virtual machines. For more information, see Virtual Machine automation and management using PowerShell.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0 (zero), the default value, 32, is used.
#>
function New-PSSession { param([PSCredential]$Credential, [String[]]$Name, [String]$ConfigurationName, [String[]]$VMName, [Int32]$ThrottleLimit) }

<#
.SYNOPSIS
Creates a persistent connection to a local or remote computer.

`New-PSSession [[-Session] <PSSession[]>] [-Name <String[]>] [-EnableNetworkAccess] [-ThrottleLimit <Int32>] [<CommonParameters>]`
.PARAMETER Session
Specifies an array of PSSession objects that this cmdlet uses as a model for the new PSSession. This parameter creates new PSSession objects that have the same properties as the specified PSSession objects.
.PARAMETER Name
Specifies a friendly name for the PSSession.
.PARAMETER EnableNetworkAccess
Indicates that this cmdlet adds an interactive security token to loopback sessions. The interactive token lets you run commands in the loopback session that get data from other computers. For example, you can run a command in the session that copies XML files from a remote computer to the local computer.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0 (zero), the default value, 32, is used.
#>
function New-PSSession { param([PSSession[]]$Session, [String[]]$Name, [switch]$EnableNetworkAccess, [Int32]$ThrottleLimit) }

<#
.SYNOPSIS
Creates a persistent connection to a local or remote computer.

`New-PSSession [-Name <String[]>] [-ConfigurationName <String>] -ContainerId <String[]> [-RunAsAdministrator] [-ThrottleLimit <Int32>] [<CommonParameters>]`
.PARAMETER Name
Specifies a friendly name for the PSSession.
.PARAMETER ConfigurationName
Specifies the session configuration that is used for the new PSSession.
.PARAMETER ContainerId
Specifies an array of IDs of containers. This cmdlet starts an interactive session with each of the specified containers. Use the docker ps command to get a list of container IDs. For more information, see the help for the docker ps command.
.PARAMETER RunAsAdministrator
Indicates that the PSSession runs as administrator.
.PARAMETER ThrottleLimit
Specifies the maximum number of concurrent connections that can be established to run this command. If you omit this parameter or enter a value of 0 (zero), the default value, 32, is used.
#>
function New-PSSession { param([String[]]$Name, [String]$ConfigurationName, [String[]]$ContainerId, [switch]$RunAsAdministrator, [Int32]$ThrottleLimit) }

<#
.SYNOPSIS
Creates a persistent connection to a local or remote computer.

`New-PSSession [-Name <String[]>] [-UseWindowsPowerShell] [<CommonParameters>]`
.PARAMETER Name
Specifies a friendly name for the PSSession.
.PARAMETER UseWindowsPowerShell
Creates a remote connection to a new Windows PowerShell runspace on the local system.
#>
function New-PSSession { param([String[]]$Name, [switch]$UseWindowsPowerShell) }

<#
.SYNOPSIS
Creates a persistent connection to a local or remote computer.

`New-PSSession [-Name <String[]>] [-Port <Int32>] [-HostName] <String[]> [-UserName <String>] [-KeyFilePath <String>] [-Subsystem <String>] [-ConnectingTimeout <Int32>] [-SSHTransport] [-Options <Hashtable>] [<CommonParameters>]`
.PARAMETER Name
Specifies a friendly name for the PSSession.
.PARAMETER Port
Specifies the network port on the remote computer that is used for this connection. To connect to a remote computer, the remote computer must be listening on the port that the connection uses. The default ports are 5985, which is the WinRM port for HTTP, and 5986, which is the WinRM port for HTTPS.
.PARAMETER HostName
Specifies an array of computer names for a Secure Shell (SSH) based connection. This is similar to the ComputerName parameter except that the connection to the remote computer is made using SSH rather than Windows WinRM.
.PARAMETER UserName
Specifies the user name for the account used to create a session on the remote computer. If the UserName parameter isn't specified then the current logged on username is used. User authentication method depends on how Secure Shell (SSH) is configured on the remote computer.
.PARAMETER KeyFilePath
Specifies a key file path used by Secure Shell (SSH) to authenticate a user on a remote computer.
.PARAMETER Subsystem
Specifies the SSH subsystem used for the new PSSession.
.PARAMETER ConnectingTimeout
Specifies the amount of time in milliseconds allowed for the initial SSH connection to complete. If the connection doesn't complete within the specified time, an error is returned.
.PARAMETER SSHTransport
Indicates that the remote connection is established using Secure Shell (SSH).
.PARAMETER Options
Specifies a hashtable of SSH options used when connecting to a remote SSH-based session. The possible options are any values supported by the Unix-based version of the ssh command.
#>
function New-PSSession { param([String[]]$Name, [Int32]$Port, [String[]]$HostName, [String]$UserName, [String]$KeyFilePath, [String]$Subsystem, [Int32]$ConnectingTimeout, [switch]$SSHTransport, [Hashtable]$Options) }

<#
.SYNOPSIS
Creates a persistent connection to a local or remote computer.

`New-PSSession [-Name <String[]>] -SSHConnection <Hashtable[]> [<CommonParameters>]`
.PARAMETER Name
Specifies a friendly name for the PSSession.
.PARAMETER SSHConnection
This parameter takes an array of hashtables where each hashtable contains one or more connection parameters needed to establish a Secure Shell (SSH) connection (HostName, Port, UserName, KeyFilePath).
#>
function New-PSSession { param([String[]]$Name, [Hashtable[]]$SSHConnection) }

<#
.SYNOPSIS
Creates a file that defines a session configuration.

`New-PSSessionConfigurationFile [-Path] <String> [-SchemaVersion <Version>] [-Guid <Guid>] [-Author <String>] [-Description <String>] [-CompanyName <String>] [-Copyright <String>] [-SessionType <SessionType>] [-TranscriptDirectory <String>] [-RunAsVirtualAccount] [-RunAsVirtualAccountGroups <String[]>] [-MountUserDrive] [-UserDriveMaximumSize <Int64>] [-GroupManagedServiceAccount <String>] [-ScriptsToProcess <String[]>] [-RoleDefinitions <IDictionary>] [-RequiredGroups <IDictionary>] [-LanguageMode <PSLanguageMode>] [-ExecutionPolicy <ExecutionPolicy>] [-PowerShellVersion <Version>] [-ModulesToImport <Object[]>] [-VisibleAliases <String[]>] [-VisibleCmdlets <Object[]>] [-VisibleFunctions <Object[]>] [-VisibleExternalCommands <String[]>] [-VisibleProviders <String[]>] [-AliasDefinitions <IDictionary[]>] [-FunctionDefinitions <IDictionary[]>] [-VariableDefinitions <Object>] [-EnvironmentVariables <IDictionary>] [-TypesToProcess <String[]>] [-FormatsToProcess <String[]>] [-AssembliesToLoad <String[]>] [-Full] [<CommonParameters>]`
.PARAMETER Path
Specifies the path and filename of the session configuration file. The file must have a .pssc file name extension.
.PARAMETER SchemaVersion
Specifies the version of the session configuration file schema. The default value is "1.0.0.0".
.PARAMETER Guid
Specifies a unique identifier for the session configuration file. If you omit this parameter, New-PSSessionConfigurationFile generates a GUID for the file. To create a new GUID in PowerShell, type New-Guid.
.PARAMETER Author
Specifies the author of the session configuration or the configuration file. The default is the current user. The value of this parameter is visible in the session configuration file, but it is not a property of the session configuration object.
.PARAMETER Description
Specifies a description of the session configuration or the session configuration file. The value of this parameter is visible in the session configuration file, but it is not a property of the session configuration object.
.PARAMETER CompanyName
Specifies the company that created the session configuration or the configuration file. The default value is Unknown. The value of this parameter is visible in the session configuration file, but it is not a property of the session configuration object.
.PARAMETER Copyright
Specifies a copyright the session configuration file. The value of this parameter is visible in the session configuration file, but it is not a property of the session configuration object.
.PARAMETER SessionType
Specifies the type of session that is created by using the session configuration. The default value is Default. The acceptable values for this parameter are:
.PARAMETER TranscriptDirectory
Specifies the directory to place session transcripts for sessions using this session configuration.
.PARAMETER RunAsVirtualAccount
Configures sessions using this session configuration to be run as the computer's (virtual) administrator account. This field cannot be used with the GroupManagedServiceAccount parameter.
.PARAMETER RunAsVirtualAccountGroups
Specifies the security groups to be associated with the virtual account when a session that uses the session configuration is run as a virtual account. If omitted, the virtual account belongs to Domain Admins on domain controllers and Administrators on all other computers.
.PARAMETER MountUserDrive
Configures sessions that use this session configuration to expose the User: PSDrive. User drives are unique for each connecting user and allow users to copy data to and from PowerShell endpoints even if the FileSystem provider is not exposed. User drive roots are created under $Env:LOCALAPPDATA\Microsoft\PowerShell\DriveRoots\. For each user connecting to the endpoint, a folder is created with the name $Env:USERDOMAIN\$Env:USERNAME. For computers in workgroups, the value of $Env:USERDOMAIN is the hostname.
.PARAMETER UserDriveMaximumSize
Specifies the maximum size for user drives exposed in sessions that use this session configuration. When omitted, the default size of each User: drive root is 50MB.
.PARAMETER GroupManagedServiceAccount
Configures sessions using this session configuration to run under the context of the specified Group Managed Service Account. The machine where this session configuration is registered must have permission to request the gMSA password in order for sessions to be created successfully. This field cannot be used with the RunAsVirtualAccount parameter.
.PARAMETER ScriptsToProcess
Adds the specified scripts to sessions that use the session configuration. Enter the path and file names of the scripts. The value of this parameter must be a full or absolute path of script file names.
.PARAMETER RoleDefinitions
Specifies the mapping between security groups (or users) and role capabilities. Users will be granted access to all role capabilities which apply to their group membership at the time the session is created.
.PARAMETER RequiredGroups
Specifies conditional access rules for users connecting to sessions that use this session configuration.
.PARAMETER LanguageMode
Determines which elements of the PowerShell language are permitted in sessions that use this session configuration. You can use this parameter to restrict the commands that particular users can run on the computer.
.PARAMETER ExecutionPolicy
Specifies the execution policy of sessions that use the session configuration. If you omit this parameter, the value of the ExecutionPolicy key in the session configuration file is Restricted. For information about execution policies in PowerShell, see about_Execution_Policies.
.PARAMETER PowerShellVersion
Specifies the version of the PowerShell engine in sessions that use the session configuration. The acceptable values for this parameter are: 2.0 and 3.0. If you omit this parameter, the PowerShellVersion key is commented-out and newest version of PowerShell runs in the session.
.PARAMETER ModulesToImport
Specifies the modules and snap-ins that are automatically imported into sessions that use the session configuration.
.PARAMETER VisibleAliases
Limits the aliases in the session to those specified in the value of this parameter, plus any aliases that you define in the AliasDefinition parameter. Wildcard characters are supported. By default, all aliases that are defined by the PowerShell engine and all aliases that modules export are visible in the session.
.PARAMETER VisibleCmdlets
Limits the cmdlets in the session to those specified in the value of this parameter. Wildcard characters and Module Qualified Names are supported.
.PARAMETER VisibleFunctions
Limits the functions in the session to those specified in the value of this parameter, plus any functions that you define in the FunctionDefinition parameter. Wildcard characters are supported.
.PARAMETER VisibleExternalCommands
Limits the external binaries, scripts, and commands that can be executed in the session to those specified in the value of this parameter. Wildcard characters are supported.
.PARAMETER VisibleProviders
Limits the PowerShell providers in the session to those specified in the value of this parameter. Wildcard characters are supported.
.PARAMETER AliasDefinitions
Adds the specified aliases to sessions that use the session configuration. Enter a hash table with the following keys:
.PARAMETER FunctionDefinitions
Adds the specified functions to sessions that use the session configuration. Enter a hash table with the following keys:
.PARAMETER VariableDefinitions
Adds the specified variables to sessions that use the session configuration. Enter a hash table with the following keys:
.PARAMETER EnvironmentVariables
Adds environment variables to the session. Enter a hash table in which the keys are the environment variable names and the values are the environment variable values.
.PARAMETER TypesToProcess
Adds the specified .ps1xml type files to sessions that use the session configuration. Enter the type filenames. The value of this parameter must be a full or absolute path to type filenames.
.PARAMETER FormatsToProcess
Specifies the formatting files (.ps1xml) that run in sessions that use the session configuration. The value of this parameter must be a full or absolute path of the formatting files.
.PARAMETER AssembliesToLoad
Specifies the assemblies to load into the sessions that use the session configuration.
.PARAMETER Full
Indicates that this operation includes all possible configuration properties in the session configuration file.
#>
function New-PSSessionConfigurationFile { param([String]$Path, [Version]$SchemaVersion, [Guid]$Guid, [String]$Author, [String]$Description, [String]$CompanyName, [String]$Copyright, [SessionType]$SessionType, [String]$TranscriptDirectory, [switch]$RunAsVirtualAccount, [String[]]$RunAsVirtualAccountGroups, [switch]$MountUserDrive, [Int64]$UserDriveMaximumSize, [String]$GroupManagedServiceAccount, [String[]]$ScriptsToProcess, [IDictionary]$RoleDefinitions, [IDictionary]$RequiredGroups, [PSLanguageMode]$LanguageMode, [ExecutionPolicy]$ExecutionPolicy, [Version]$PowerShellVersion, [Object[]]$ModulesToImport, [String[]]$VisibleAliases, [Object[]]$VisibleCmdlets, [Object[]]$VisibleFunctions, [String[]]$VisibleExternalCommands, [String[]]$VisibleProviders, [IDictionary[]]$AliasDefinitions, [IDictionary[]]$FunctionDefinitions, [Object]$VariableDefinitions, [IDictionary]$EnvironmentVariables, [String[]]$TypesToProcess, [String[]]$FormatsToProcess, [String[]]$AssembliesToLoad, [switch]$Full) }

<#
.SYNOPSIS
Creates an object that contains advanced options for a PSSession.

`New-PSSessionOption [-MaximumRedirection <Int32>] [-NoCompression] [-NoMachineProfile] [-Culture <CultureInfo>] [-UICulture <CultureInfo>] [-MaximumReceivedDataSizePerCommand <Int32>] [-MaximumReceivedObjectSize <Int32>] [-OutputBufferingMode <OutputBufferingMode>] [-MaxConnectionRetryCount <Int32>] [-ApplicationArguments <PSPrimitiveDictionary>] [-OpenTimeout <Int32>] [-CancelTimeout <Int32>] [-IdleTimeout <Int32>] [-ProxyAccessType <ProxyAccessType>] [-ProxyAuthentication <AuthenticationMechanism>] [-ProxyCredential <PSCredential>] [-SkipCACheck] [-SkipCNCheck] [-SkipRevocationCheck] [-OperationTimeout <Int32>] [-NoEncryption] [-UseUTF16] [-IncludePortInSPN] [<CommonParameters>]`
.PARAMETER MaximumRedirection
Determines how many times PowerShell redirects a connection to an alternate Uniform Resource Identifier (URI) before the connection fails. The default value is 5. A value of 0 (zero) prevents all redirection.
.PARAMETER NoCompression
Turns off packet compression in the session. Compression uses more processor cycles, but it makes transmission faster.
.PARAMETER NoMachineProfile
Prevents loading the user's Windows user profile. As a result, the session might be created faster, but user-specific registry settings, items such as environment variables, and certificates are not available in the session.
.PARAMETER Culture
Specifies the culture to use for the session. Enter a culture name in <languagecode2>-<country/regioncode2> format (like ja-JP), a variable that contains a CultureInfo object, or a command that gets a CultureInfo object.
.PARAMETER UICulture
Specifies the UI culture to use for the session.
.PARAMETER MaximumReceivedDataSizePerCommand
Specifies the maximum number of bytes that the local computer can receive from the remote computer in a single command. Enter a value in bytes. By default, there is no data size limit.
.PARAMETER MaximumReceivedObjectSize
Specifies the maximum size of an object that the local computer can receive from the remote computer. This option is designed to protect the resources on the client computer. Enter a value in bytes.
.PARAMETER OutputBufferingMode
Determines how command output is managed in disconnected sessions when the output buffer becomes full.
.PARAMETER MaxConnectionRetryCount
Specifies the number of times that PowerShell attempts to make a connection to a target machine if the current attempt fails due to network issues. The default value is 5.
.PARAMETER ApplicationArguments
Specifies a PrimitiveDictionary that's sent to the remote session. Commands and scripts in the remote session, including startup scripts in the session configuration, can find this dictionary in the ApplicationArguments property of the $PSSenderInfo automatic variable. You can use this parameter to send data to the remote session.
.PARAMETER OpenTimeout
Determines how long the client computer waits for the session connection to be established. When the interval expires, the command to establish the connection fails. Enter a value in milliseconds.
.PARAMETER CancelTimeout
Determines how long PowerShell waits for a cancel operation (CTRL+C) to finish before ending it. Enter a value in milliseconds.
.PARAMETER IdleTimeout
Determines how long the session stays open if the remote computer does not receive any communication from the local computer. This includes the heartbeat signal. When the interval expires, the session closes.
.PARAMETER ProxyAccessType
Determines which mechanism is used to resolve the hostname. The acceptable values for this parameter are:
.PARAMETER ProxyAuthentication
Specifies the authentication method that is used for proxy resolution. The acceptable values for this parameter are:
.PARAMETER ProxyCredential
Specifies the credentials to use for proxy authentication. Enter a variable that contains a PSCredential object or a command that gets a PSCredential object, such as a Get-Credential command. If this option is not set, no credentials are specified.
.PARAMETER SkipCACheck
Specifies that when it connects over HTTPS, the client does not validate that the server certificate is signed by a trusted certification authority (CA).
.PARAMETER SkipCNCheck
Specifies that the certificate common name (CN) of the server does not have to match the hostname of the server. This option is used only in remote operations that use the HTTPS protocol.
.PARAMETER SkipRevocationCheck
Does not validate the revocation status of the server certificate.
.PARAMETER OperationTimeout
Determines the maximum time WinRM waits for positive connection tests from a live connection before initiating a connection time-out. For more information on WinRM, see the Windows Remote Management Documentation.
.PARAMETER NoEncryption
Turns off data encryption.
.PARAMETER UseUTF16
Indicates that this cmdlet encodes the request in UTF16 format instead of UTF8 format.
.PARAMETER IncludePortInSPN
Includes the port number in the Service Principal Name (SPN) used for Kerberos authentication, for example, HTTP://<ComputerName>:5985. This option allows a client that uses a non-default SPN to authenticate against a remote computer that uses Kerberos authentication.
#>
function New-PSSessionOption { param([Int32]$MaximumRedirection, [switch]$NoCompression, [switch]$NoMachineProfile, [CultureInfo]$Culture, [CultureInfo]$UICulture, [Int32]$MaximumReceivedDataSizePerCommand, [Int32]$MaximumReceivedObjectSize, [OutputBufferingMode]$OutputBufferingMode, [Int32]$MaxConnectionRetryCount, [PSPrimitiveDictionary]$ApplicationArguments, [Int32]$OpenTimeout, [Int32]$CancelTimeout, [Int32]$IdleTimeout, [ProxyAccessType]$ProxyAccessType, [AuthenticationMechanism]$ProxyAuthentication, [PSCredential]$ProxyCredential, [switch]$SkipCACheck, [switch]$SkipCNCheck, [switch]$SkipRevocationCheck, [Int32]$OperationTimeout, [switch]$NoEncryption, [switch]$UseUTF16, [switch]$IncludePortInSPN) }

<#
.SYNOPSIS
Creates an object that contains advanced options for a session configuration.

`New-PSTransportOption [-MaxIdleTimeoutSec <Int32>] [-ProcessIdleTimeoutSec <Int32>] [-MaxSessions <Int32>] [-MaxConcurrentCommandsPerSession <Int32>] [-MaxSessionsPerUser <Int32>] [-MaxMemoryPerSessionMB <Int32>] [-MaxProcessesPerSession <Int32>] [-MaxConcurrentUsers <Int32>] [-IdleTimeoutSec <Int32>] [-OutputBufferingMode <OutputBufferingMode>] [<CommonParameters>]`
.PARAMETER MaxIdleTimeoutSec
Limits the idle time-out set for each session to the specified value. The default value is [int]::MaxValue (~25 days).
.PARAMETER ProcessIdleTimeoutSec
Limits the time-out for each host process to the specified value. The default value, 0, means that there is no time-out value for the process.
.PARAMETER MaxSessions
Limits the number of sessions that use the session configuration. The default value is 25.
.PARAMETER MaxConcurrentCommandsPerSession
Limits the number of commands that can run at the same time in each session to the specified value. The default value is 1000.
.PARAMETER MaxSessionsPerUser
Limits the number of sessions that use the session configuration and run with the credentials of a given user to the specified value. The default value is 25.
.PARAMETER MaxMemoryPerSessionMB
Limits the memory used by each session to the specified value. Enter a value in megabytes. The default value is 1024 megabytes (1 GB).
.PARAMETER MaxProcessesPerSession
Limits the number of processes running in each session to the specified value. The default value is 15.
.PARAMETER MaxConcurrentUsers
Limits the number of users who can run commands at the same time in each session to the specified value. The default value is 5.
.PARAMETER IdleTimeoutSec
Determines how long each session stays open if the remote computer does not receive any communication from the local computer. This includes the heartbeat signal. When the interval expires, the session closes.
.PARAMETER OutputBufferingMode
Determines how command output is managed in disconnected sessions when the output buffer becomes full. The acceptable values for this parameter are:
#>
function New-PSTransportOption { param([Int32]$MaxIdleTimeoutSec, [Int32]$ProcessIdleTimeoutSec, [Int32]$MaxSessions, [Int32]$MaxConcurrentCommandsPerSession, [Int32]$MaxSessionsPerUser, [Int32]$MaxMemoryPerSessionMB, [Int32]$MaxProcessesPerSession, [Int32]$MaxConcurrentUsers, [Int32]$IdleTimeoutSec, [OutputBufferingMode]$OutputBufferingMode) }

<#
.SYNOPSIS
Sends the output to the default formatter and to the default output cmdlet.

`Out-Default [-Transcript] [-InputObject <PSObject>] [<CommonParameters>]`
.PARAMETER Transcript
When you use this parameter, the output is only sent to the PowerShell transcript.
.PARAMETER InputObject
Accepts input to the cmdlet.
#>
function Out-Default { param([switch]$Transcript, [PSObject]$InputObject) }

<#
.SYNOPSIS
Sends output to the command line.

`Out-Host [-Paging] [-InputObject <PSObject>] [<CommonParameters>]`
.PARAMETER Paging
Indicates that Out-Host displays one page of output at a time. The page size is determined by the characteristics of the host.
.PARAMETER InputObject
Specifies the objects that are written to the console. Enter a variable that contains the objects, or type a command or expression that gets the objects.
#>
function Out-Host { param([switch]$Paging, [PSObject]$InputObject) }

<#
.SYNOPSIS
Hides the output instead of sending it down the pipeline or displaying it.

`Out-Null [-InputObject <PSObject>] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the object to be sent to NULL (removed from pipeline). Enter a variable that contains the objects, or type a command or expression that gets the objects.
#>
function Out-Null { param([PSObject]$InputObject) }

<#
.SYNOPSIS
Gets the results of the PowerShell background jobs in the current session.

`Receive-Job [-Job] <Job[]> [[-Location] <string[]>] [-Keep] [-NoRecurse] [-Force] [-Wait] [-AutoRemoveJob] [-WriteEvents] [-WriteJobInResults] [<CommonParameters>]`
.PARAMETER Job
Specifies the job for which results are being retrieved.
.PARAMETER Location
Specifies an array of locations. This cmdlet gets only the results of jobs in the specified locations.
.PARAMETER Keep
Indicates that this cmdlet saves the aggregated stream data in the system, even after you have received them. By default, aggregated stream data is erased after viewed with Receive-Job.
.PARAMETER NoRecurse
Indicates that this cmdlet gets results only from the specified job. By default, Receive-Job also gets the results of all child jobs of the specified job.
.PARAMETER Force
Indicates that this cmdlet continues waiting if jobs are in the Suspended or Disconnected state. By default, the Wait parameter of Receive-Job returns, or terminates the wait, when jobs are in one of the following states:
.PARAMETER Wait
Indicates that this cmdlet suppresses the command prompt until all job results are received. By default, Receive-Job immediately returns the available results.
.PARAMETER AutoRemoveJob
Indicates that this cmdlet deletes the job after it returns the job results. If the job has more results, the job is still deleted, but Receive-Job displays a message.
.PARAMETER WriteEvents
Indicates that this cmdlet reports changes in the job state while it waits for the job to finish.
.PARAMETER WriteJobInResults
Indicates that this cmdlet returns the job object followed by the results.
#>
function Receive-Job { param([Job[]]$Job, [string[]]$Location, [switch]$Keep, [switch]$NoRecurse, [switch]$Force, [switch]$Wait, [switch]$AutoRemoveJob, [switch]$WriteEvents, [switch]$WriteJobInResults) }

<#
.SYNOPSIS
Gets the results of the PowerShell background jobs in the current session.

`Receive-Job [-Job] <Job[]> [[-ComputerName] <string[]>] [-Keep] [-NoRecurse] [-Force] [-Wait] [-AutoRemoveJob] [-WriteEvents] [-WriteJobInResults] [<CommonParameters>]`
.PARAMETER Job
Specifies the job for which results are being retrieved.
.PARAMETER ComputerName
Specifies an array of names of computers.
.PARAMETER Keep
Indicates that this cmdlet saves the aggregated stream data in the system, even after you have received them. By default, aggregated stream data is erased after viewed with Receive-Job.
.PARAMETER NoRecurse
Indicates that this cmdlet gets results only from the specified job. By default, Receive-Job also gets the results of all child jobs of the specified job.
.PARAMETER Force
Indicates that this cmdlet continues waiting if jobs are in the Suspended or Disconnected state. By default, the Wait parameter of Receive-Job returns, or terminates the wait, when jobs are in one of the following states:
.PARAMETER Wait
Indicates that this cmdlet suppresses the command prompt until all job results are received. By default, Receive-Job immediately returns the available results.
.PARAMETER AutoRemoveJob
Indicates that this cmdlet deletes the job after it returns the job results. If the job has more results, the job is still deleted, but Receive-Job displays a message.
.PARAMETER WriteEvents
Indicates that this cmdlet reports changes in the job state while it waits for the job to finish.
.PARAMETER WriteJobInResults
Indicates that this cmdlet returns the job object followed by the results.
#>
function Receive-Job { param([Job[]]$Job, [string[]]$ComputerName, [switch]$Keep, [switch]$NoRecurse, [switch]$Force, [switch]$Wait, [switch]$AutoRemoveJob, [switch]$WriteEvents, [switch]$WriteJobInResults) }

<#
.SYNOPSIS
Gets the results of the PowerShell background jobs in the current session.

`Receive-Job [-Job] <Job[]> [[-Session] <PSSession[]>] [-Keep] [-NoRecurse] [-Force] [-Wait] [-AutoRemoveJob] [-WriteEvents] [-WriteJobInResults] [<CommonParameters>]`
.PARAMETER Job
Specifies the job for which results are being retrieved.
.PARAMETER Session
Specifies an array of sessions. This cmdlet gets the results of jobs that were run in the specified PowerShell session (PSSession). Enter a variable that contains the PSSession or a command that gets the PSSession, such as a Get-PSSession command.
.PARAMETER Keep
Indicates that this cmdlet saves the aggregated stream data in the system, even after you have received them. By default, aggregated stream data is erased after viewed with Receive-Job.
.PARAMETER NoRecurse
Indicates that this cmdlet gets results only from the specified job. By default, Receive-Job also gets the results of all child jobs of the specified job.
.PARAMETER Force
Indicates that this cmdlet continues waiting if jobs are in the Suspended or Disconnected state. By default, the Wait parameter of Receive-Job returns, or terminates the wait, when jobs are in one of the following states:
.PARAMETER Wait
Indicates that this cmdlet suppresses the command prompt until all job results are received. By default, Receive-Job immediately returns the available results.
.PARAMETER AutoRemoveJob
Indicates that this cmdlet deletes the job after it returns the job results. If the job has more results, the job is still deleted, but Receive-Job displays a message.
.PARAMETER WriteEvents
Indicates that this cmdlet reports changes in the job state while it waits for the job to finish.
.PARAMETER WriteJobInResults
Indicates that this cmdlet returns the job object followed by the results.
#>
function Receive-Job { param([Job[]]$Job, [PSSession[]]$Session, [switch]$Keep, [switch]$NoRecurse, [switch]$Force, [switch]$Wait, [switch]$AutoRemoveJob, [switch]$WriteEvents, [switch]$WriteJobInResults) }

<#
.SYNOPSIS
Gets the results of the PowerShell background jobs in the current session.

`Receive-Job [-Name] <string[]> [-Keep] [-NoRecurse] [-Force] [-Wait] [-AutoRemoveJob] [-WriteEvents] [-WriteJobInResults] [<CommonParameters>]`
.PARAMETER Name
Specifies an array of friendly names. This cmdlet gets the results of jobs that have the specified names. Wildcard characters are supported.
.PARAMETER Keep
Indicates that this cmdlet saves the aggregated stream data in the system, even after you have received them. By default, aggregated stream data is erased after viewed with Receive-Job.
.PARAMETER NoRecurse
Indicates that this cmdlet gets results only from the specified job. By default, Receive-Job also gets the results of all child jobs of the specified job.
.PARAMETER Force
Indicates that this cmdlet continues waiting if jobs are in the Suspended or Disconnected state. By default, the Wait parameter of Receive-Job returns, or terminates the wait, when jobs are in one of the following states:
.PARAMETER Wait
Indicates that this cmdlet suppresses the command prompt until all job results are received. By default, Receive-Job immediately returns the available results.
.PARAMETER AutoRemoveJob
Indicates that this cmdlet deletes the job after it returns the job results. If the job has more results, the job is still deleted, but Receive-Job displays a message.
.PARAMETER WriteEvents
Indicates that this cmdlet reports changes in the job state while it waits for the job to finish.
.PARAMETER WriteJobInResults
Indicates that this cmdlet returns the job object followed by the results.
#>
function Receive-Job { param([string[]]$Name, [switch]$Keep, [switch]$NoRecurse, [switch]$Force, [switch]$Wait, [switch]$AutoRemoveJob, [switch]$WriteEvents, [switch]$WriteJobInResults) }

<#
.SYNOPSIS
Gets the results of the PowerShell background jobs in the current session.

`Receive-Job [-InstanceId] <guid[]> [-Keep] [-NoRecurse] [-Force] [-Wait] [-AutoRemoveJob] [-WriteEvents] [-WriteJobInResults] [<CommonParameters>]`
.PARAMETER InstanceId
Specifies an array of instance IDs. This cmdlet gets the results of jobs with the specified instance IDs.
.PARAMETER Keep
Indicates that this cmdlet saves the aggregated stream data in the system, even after you have received them. By default, aggregated stream data is erased after viewed with Receive-Job.
.PARAMETER NoRecurse
Indicates that this cmdlet gets results only from the specified job. By default, Receive-Job also gets the results of all child jobs of the specified job.
.PARAMETER Force
Indicates that this cmdlet continues waiting if jobs are in the Suspended or Disconnected state. By default, the Wait parameter of Receive-Job returns, or terminates the wait, when jobs are in one of the following states:
.PARAMETER Wait
Indicates that this cmdlet suppresses the command prompt until all job results are received. By default, Receive-Job immediately returns the available results.
.PARAMETER AutoRemoveJob
Indicates that this cmdlet deletes the job after it returns the job results. If the job has more results, the job is still deleted, but Receive-Job displays a message.
.PARAMETER WriteEvents
Indicates that this cmdlet reports changes in the job state while it waits for the job to finish.
.PARAMETER WriteJobInResults
Indicates that this cmdlet returns the job object followed by the results.
#>
function Receive-Job { param([guid[]]$InstanceId, [switch]$Keep, [switch]$NoRecurse, [switch]$Force, [switch]$Wait, [switch]$AutoRemoveJob, [switch]$WriteEvents, [switch]$WriteJobInResults) }

<#
.SYNOPSIS
Gets the results of the PowerShell background jobs in the current session.

`Receive-Job [-Id] <int[]> [-Keep] [-NoRecurse] [-Force] [-Wait] [-AutoRemoveJob] [-WriteEvents] [-WriteJobInResults] [<CommonParameters>]`
.PARAMETER Id
Specifies an array of IDs. This cmdlet gets the results of jobs with the specified IDs.
.PARAMETER Keep
Indicates that this cmdlet saves the aggregated stream data in the system, even after you have received them. By default, aggregated stream data is erased after viewed with Receive-Job.
.PARAMETER NoRecurse
Indicates that this cmdlet gets results only from the specified job. By default, Receive-Job also gets the results of all child jobs of the specified job.
.PARAMETER Force
Indicates that this cmdlet continues waiting if jobs are in the Suspended or Disconnected state. By default, the Wait parameter of Receive-Job returns, or terminates the wait, when jobs are in one of the following states:
.PARAMETER Wait
Indicates that this cmdlet suppresses the command prompt until all job results are received. By default, Receive-Job immediately returns the available results.
.PARAMETER AutoRemoveJob
Indicates that this cmdlet deletes the job after it returns the job results. If the job has more results, the job is still deleted, but Receive-Job displays a message.
.PARAMETER WriteEvents
Indicates that this cmdlet reports changes in the job state while it waits for the job to finish.
.PARAMETER WriteJobInResults
Indicates that this cmdlet returns the job object followed by the results.
#>
function Receive-Job { param([int[]]$Id, [switch]$Keep, [switch]$NoRecurse, [switch]$Force, [switch]$Wait, [switch]$AutoRemoveJob, [switch]$WriteEvents, [switch]$WriteJobInResults) }

<#
.SYNOPSIS
Gets results of commands in disconnected sessions

`Receive-PSSession [-Session] <PSSession> [-OutTarget <OutTarget>] [-JobName <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Session
Specifies the disconnected session. Enter a variable that contains the PSSession or a command that creates or gets the PSSession, such as a Get-PSSession command.
.PARAMETER OutTarget
Determines how the session results are returned. The acceptable values for this parameter are:
.PARAMETER JobName
Specifies a friendly name for the job that Receive-PSSession returns.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Receive-PSSession { param([PSSession]$Session, [OutTarget]$OutTarget, [String]$JobName, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Gets results of commands in disconnected sessions

`Receive-PSSession [-Id] <Int32> [-OutTarget <OutTarget>] [-JobName <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Id
Specifies the ID of a disconnected session. The Id parameter works only when the disconnected session was previously connected to the current session.
.PARAMETER OutTarget
Determines how the session results are returned. The acceptable values for this parameter are:
.PARAMETER JobName
Specifies a friendly name for the job that Receive-PSSession returns.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Receive-PSSession { param([Int32]$Id, [OutTarget]$OutTarget, [String]$JobName, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Gets results of commands in disconnected sessions

`Receive-PSSession [-ComputerName] <String> [-ApplicationName <String>] [-ConfigurationName <String>] -Name <String> [-OutTarget <OutTarget>] [-JobName <String>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-Port <Int32>] [-UseSSL] [-SessionOption <PSSessionOption>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies the computer on which the disconnected session is stored. Sessions are stored on the computer that's at the server-side, or receiving end of a connection. The default is the local computer.
.PARAMETER ApplicationName
Specifies an application. This cmdlet connects only to sessions that use the specified application.
.PARAMETER ConfigurationName
Specifies the name of a session configuration. This cmdlet connects only to sessions that use the specified session configuration.
.PARAMETER Name
Specifies the friendly name of the disconnected session.
.PARAMETER OutTarget
Determines how the session results are returned. The acceptable values for this parameter are:
.PARAMETER JobName
Specifies a friendly name for the job that Receive-PSSession returns.
.PARAMETER Credential
Specifies a user account that has permission to connect to the disconnected session. The default is the current user.
.PARAMETER Authentication
Specifies the mechanism that's used to authenticate the user credentials in the command to reconnect to a disconnected session. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to connect to the disconnected session. Enter the certificate thumbprint of the certificate.
.PARAMETER Port
Specifies the remote computer's network port that's used to reconnect to the session. To connect to a remote computer, it must be listening on the port that the connection uses. The default ports are 5985, which is the WinRM port for HTTP, and 5986, which is the WinRM port for HTTPS.
.PARAMETER UseSSL
Indicates that this cmdlet uses the Secure Sockets Layer (SSL) protocol to connect to the disconnected session. By default, SSL isn't used.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Receive-PSSession { param([String]$ComputerName, [String]$ApplicationName, [String]$ConfigurationName, [String]$Name, [OutTarget]$OutTarget, [String]$JobName, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint, [Int32]$Port, [switch]$UseSSL, [PSSessionOption]$SessionOption, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Gets results of commands in disconnected sessions

`Receive-PSSession [-ComputerName] <String> [-ApplicationName <String>] [-ConfigurationName <String>] -InstanceId <Guid> [-OutTarget <OutTarget>] [-JobName <String>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-Port <Int32>] [-UseSSL] [-SessionOption <PSSessionOption>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies the computer on which the disconnected session is stored. Sessions are stored on the computer that's at the server-side, or receiving end of a connection. The default is the local computer.
.PARAMETER ApplicationName
Specifies an application. This cmdlet connects only to sessions that use the specified application.
.PARAMETER ConfigurationName
Specifies the name of a session configuration. This cmdlet connects only to sessions that use the specified session configuration.
.PARAMETER InstanceId
Specifies the instance ID of the disconnected session. The instance ID is a GUID that uniquely identifies a PSSession on a local or remote computer. The instance ID is stored in the InstanceId property of the PSSession.
.PARAMETER OutTarget
Determines how the session results are returned. The acceptable values for this parameter are:
.PARAMETER JobName
Specifies a friendly name for the job that Receive-PSSession returns.
.PARAMETER Credential
Specifies a user account that has permission to connect to the disconnected session. The default is the current user.
.PARAMETER Authentication
Specifies the mechanism that's used to authenticate the user credentials in the command to reconnect to a disconnected session. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to connect to the disconnected session. Enter the certificate thumbprint of the certificate.
.PARAMETER Port
Specifies the remote computer's network port that's used to reconnect to the session. To connect to a remote computer, it must be listening on the port that the connection uses. The default ports are 5985, which is the WinRM port for HTTP, and 5986, which is the WinRM port for HTTPS.
.PARAMETER UseSSL
Indicates that this cmdlet uses the Secure Sockets Layer (SSL) protocol to connect to the disconnected session. By default, SSL isn't used.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Receive-PSSession { param([String]$ComputerName, [String]$ApplicationName, [String]$ConfigurationName, [Guid]$InstanceId, [OutTarget]$OutTarget, [String]$JobName, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint, [Int32]$Port, [switch]$UseSSL, [PSSessionOption]$SessionOption, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Gets results of commands in disconnected sessions

`Receive-PSSession [-ConfigurationName <String>] [-ConnectionUri] <Uri> [-AllowRedirection] -Name <String> [-OutTarget <OutTarget>] [-JobName <String>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-SessionOption <PSSessionOption>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ConfigurationName
Specifies the name of a session configuration. This cmdlet connects only to sessions that use the specified session configuration.
.PARAMETER ConnectionUri
Specifies a URI that defines the connection endpoint that is used to reconnect to the disconnected session.
.PARAMETER AllowRedirection
Indicates that this cmdlet allows redirection of this connection to an alternate Uniform Resource Identifier (URI).
.PARAMETER Name
Specifies the friendly name of the disconnected session.
.PARAMETER OutTarget
Determines how the session results are returned. The acceptable values for this parameter are:
.PARAMETER JobName
Specifies a friendly name for the job that Receive-PSSession returns.
.PARAMETER Credential
Specifies a user account that has permission to connect to the disconnected session. The default is the current user.
.PARAMETER Authentication
Specifies the mechanism that's used to authenticate the user credentials in the command to reconnect to a disconnected session. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to connect to the disconnected session. Enter the certificate thumbprint of the certificate.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Receive-PSSession { param([String]$ConfigurationName, [Uri]$ConnectionUri, [switch]$AllowRedirection, [String]$Name, [OutTarget]$OutTarget, [String]$JobName, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint, [PSSessionOption]$SessionOption, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Gets results of commands in disconnected sessions

`Receive-PSSession [-ConfigurationName <String>] [-ConnectionUri] <Uri> [-AllowRedirection] -InstanceId <Guid> [-OutTarget <OutTarget>] [-JobName <String>] [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [-CertificateThumbprint <String>] [-SessionOption <PSSessionOption>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ConfigurationName
Specifies the name of a session configuration. This cmdlet connects only to sessions that use the specified session configuration.
.PARAMETER ConnectionUri
Specifies a URI that defines the connection endpoint that is used to reconnect to the disconnected session.
.PARAMETER AllowRedirection
Indicates that this cmdlet allows redirection of this connection to an alternate Uniform Resource Identifier (URI).
.PARAMETER InstanceId
Specifies the instance ID of the disconnected session. The instance ID is a GUID that uniquely identifies a PSSession on a local or remote computer. The instance ID is stored in the InstanceId property of the PSSession.
.PARAMETER OutTarget
Determines how the session results are returned. The acceptable values for this parameter are:
.PARAMETER JobName
Specifies a friendly name for the job that Receive-PSSession returns.
.PARAMETER Credential
Specifies a user account that has permission to connect to the disconnected session. The default is the current user.
.PARAMETER Authentication
Specifies the mechanism that's used to authenticate the user credentials in the command to reconnect to a disconnected session. The acceptable values for this parameter are:
.PARAMETER CertificateThumbprint
Specifies the digital public key certificate (X509) of a user account that has permission to connect to the disconnected session. Enter the certificate thumbprint of the certificate.
.PARAMETER SessionOption
Specifies advanced options for the session. Enter a SessionOption object, such as one that you create by using the New-PSSessionOption cmdlet, or a hash table in which the keys are session option names and the values are session option values.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Receive-PSSession { param([String]$ConfigurationName, [Uri]$ConnectionUri, [switch]$AllowRedirection, [Guid]$InstanceId, [OutTarget]$OutTarget, [String]$JobName, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [String]$CertificateThumbprint, [PSSessionOption]$SessionOption, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Gets results of commands in disconnected sessions

`Receive-PSSession -InstanceId <Guid> [-OutTarget <OutTarget>] [-JobName <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InstanceId
Specifies the instance ID of the disconnected session. The instance ID is a GUID that uniquely identifies a PSSession on a local or remote computer. The instance ID is stored in the InstanceId property of the PSSession.
.PARAMETER OutTarget
Determines how the session results are returned. The acceptable values for this parameter are:
.PARAMETER JobName
Specifies a friendly name for the job that Receive-PSSession returns.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Receive-PSSession { param([Guid]$InstanceId, [OutTarget]$OutTarget, [String]$JobName, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Gets results of commands in disconnected sessions

`Receive-PSSession -Name <String> [-OutTarget <OutTarget>] [-JobName <String>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the friendly name of the disconnected session.
.PARAMETER OutTarget
Determines how the session results are returned. The acceptable values for this parameter are:
.PARAMETER JobName
Specifies a friendly name for the job that Receive-PSSession returns.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Receive-PSSession { param([String]$Name, [OutTarget]$OutTarget, [String]$JobName, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Registers a custom argument completer.

`Register-ArgumentCompleter -CommandName <string[]> -ScriptBlock <scriptblock> [-Native] [<CommonParameters>]`
.PARAMETER CommandName
Specifies the name of one or more commands to register the argument completer for. This parameter is mandatory for native commands.
.PARAMETER ScriptBlock
Specifies the commands to run to perform tab completion. The scriptblock you provide should return the values that complete the input. The scriptblock must unroll the values using the pipeline (ForEach-Object, Where-Object, etc.), or another suitable method. Returning an array of values causes PowerShell to treat the entire array as one tab completion value.
.PARAMETER Native
Indicates that the argument completer is for a native command where PowerShell can't complete parameter names.
#>
function Register-ArgumentCompleter { param([string[]]$CommandName, [scriptblock]$ScriptBlock, [switch]$Native) }

<#
.SYNOPSIS
Registers a custom argument completer.

`Register-ArgumentCompleter -ParameterName <string> -ScriptBlock <scriptblock> [-CommandName <string[]>] [<CommonParameters>]`
.PARAMETER ParameterName
Specifies the name of the parameter the argument completer applies to. The type for specified parameters can't be an enumeration, such as the ForegroundColor parameter of the Write-Host cmdlet.
.PARAMETER ScriptBlock
Specifies the commands to run to perform tab completion. The scriptblock you provide should return the values that complete the input. The scriptblock must unroll the values using the pipeline (ForEach-Object, Where-Object, etc.), or another suitable method. Returning an array of values causes PowerShell to treat the entire array as one tab completion value.
.PARAMETER CommandName
Specifies the name of one or more commands to register the argument completer for. This parameter is mandatory for native commands.
#>
function Register-ArgumentCompleter { param([string]$ParameterName, [scriptblock]$ScriptBlock, [string[]]$CommandName) }

<#
.SYNOPSIS
Registers a custom argument completer.

`Register-ArgumentCompleter -ScriptBlock <scriptblock> [-NativeFallback] [<CommonParameters>]`
.PARAMETER ScriptBlock
Specifies the commands to run to perform tab completion. The scriptblock you provide should return the values that complete the input. The scriptblock must unroll the values using the pipeline (ForEach-Object, Where-Object, etc.), or another suitable method. Returning an array of values causes PowerShell to treat the entire array as one tab completion value.
.PARAMETER NativeFallback
When you use this parameter, PowerShell registers a cover-all argument completer for native commands. When a native command doesn't have a specific completer for it, it uses the cover-all completer. A cover-all completer allows a module like Microsoft.PowerShell.UnixTabCompletion to be registered to provide tab completion for many native commands on Linux and macOS systems.
#>
function Register-ArgumentCompleter { param([scriptblock]$ScriptBlock, [switch]$NativeFallback) }

<#
.SYNOPSIS
Creates and registers a new session configuration.

`Register-PSSessionConfiguration [-ProcessorArchitecture <String>] [-Name] <String> [-ApplicationBase <String>] [-RunAsCredential <PSCredential>] [-ThreadApartmentState <ApartmentState>] [-ThreadOptions <PSThreadOptions>] [-AccessMode <PSSessionConfigurationAccessMode>] [-UseSharedProcess] [-StartupScript <String>] [-MaximumReceivedDataSizePerCommandMB <Double>] [-MaximumReceivedObjectSizeMB <Double>] [-SecurityDescriptorSddl <String>] [-ShowSecurityDescriptorUI] [-Force] [-NoServiceRestart] [-PSVersion <Version>] [-SessionTypeOption <PSSessionTypeOption>] [-TransportOption <PSTransportOption>] [-ModulesToImport <Object[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ProcessorArchitecture
Determines whether a 32-bit or 64-bit version of the PowerShell process is started in sessions that use this session configuration. The acceptable values for this parameter are: x86 (32-bit) and AMD64 (64-bit). The default value is determined by the processor architecture of the computer that hosts the session configuration.
.PARAMETER Name
Specifies a name for the session configuration. This parameter is required.
.PARAMETER ApplicationBase
Specifies the path of the assembly file (*.dll) that's specified in the value of the AssemblyName parameter. Use this parameter when the value of the AssemblyName parameter doesn't include a path. The default is the current directory.
.PARAMETER RunAsCredential
Specifies credentials for commands in the session. By default, commands run with the permissions of the current user.
.PARAMETER ThreadApartmentState
Specifies the apartment state of the threading module to be used. Acceptable values are:
.PARAMETER ThreadOptions
Specifies how threads are created and used when a command runs in the session. The acceptable values for this parameter are:
.PARAMETER AccessMode
Enables and disables the session configuration and determines whether it can be used for remote or local sessions on the computer. The acceptable values for this parameter are:
.PARAMETER UseSharedProcess
Use only one process to host all sessions that are started by the same user and use the same session configuration. By default, each session is hosted in its own process.
.PARAMETER StartupScript
Specifies the fully qualified path of a PowerShell script. The specified script runs in the new session that uses the session configuration.
.PARAMETER MaximumReceivedDataSizePerCommandMB
Specifies a limit for the amount of data that can be sent to this computer in any single remote command. Enter the data size in megabytes (MB). The default is 50 MB.
.PARAMETER MaximumReceivedObjectSizeMB
Specifies a limit for the amount of data that can be sent to this computer in any single object. Enter the data size in megabytes. The default is 10 MB.
.PARAMETER SecurityDescriptorSddl
Specifies a Security Descriptor Definition Language (SDDL) string for the configuration.
.PARAMETER ShowSecurityDescriptorUI
Indicates that this cmdlet displays a property sheet that helps you create the SDDL for the session configuration. The property sheet appears after you enter the Register-PSSessionConfiguration command and then restart the WinRM service.
.PARAMETER Force
Suppresses all user prompts and restarts the WinRM service without prompting. Restarting the service makes the configuration change effective.
.PARAMETER NoServiceRestart
Doesn't restart the WinRM service, and suppresses the prompt to restart the service.
.PARAMETER PSVersion
Specifies the version of PowerShell in sessions that use this session configuration.
.PARAMETER SessionTypeOption
Specifies type-specific options for the session configuration. Enter a session type options object, such as the PSWorkflowExecutionOption object that the New-PSWorkflowExecutionOption cmdlet returns.
.PARAMETER TransportOption
Specifies the transport option.
.PARAMETER ModulesToImport
Specifies the modules that are automatically imported into sessions that use the session configuration.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Register-PSSessionConfiguration { param([String]$ProcessorArchitecture, [String]$Name, [String]$ApplicationBase, [PSCredential]$RunAsCredential, [ApartmentState]$ThreadApartmentState, [PSThreadOptions]$ThreadOptions, [PSSessionConfigurationAccessMode]$AccessMode, [switch]$UseSharedProcess, [String]$StartupScript, [Double]$MaximumReceivedDataSizePerCommandMB, [Double]$MaximumReceivedObjectSizeMB, [String]$SecurityDescriptorSddl, [switch]$ShowSecurityDescriptorUI, [switch]$Force, [switch]$NoServiceRestart, [Version]$PSVersion, [PSSessionTypeOption]$SessionTypeOption, [PSTransportOption]$TransportOption, [Object[]]$ModulesToImport, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates and registers a new session configuration.

`Register-PSSessionConfiguration [-ProcessorArchitecture <String>] [-Name] <String> [-AssemblyName] <String> [-ApplicationBase <String>] [-ConfigurationTypeName] <String> [-RunAsCredential <PSCredential>] [-ThreadApartmentState <ApartmentState>] [-ThreadOptions <PSThreadOptions>] [-AccessMode <PSSessionConfigurationAccessMode>] [-UseSharedProcess] [-StartupScript <String>] [-MaximumReceivedDataSizePerCommandMB <Double>] [-MaximumReceivedObjectSizeMB <Double>] [-SecurityDescriptorSddl <String>] [-ShowSecurityDescriptorUI] [-Force] [-NoServiceRestart] [-PSVersion <Version>] [-SessionTypeOption <PSSessionTypeOption>] [-TransportOption <PSTransportOption>] [-ModulesToImport <Object[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ProcessorArchitecture
Determines whether a 32-bit or 64-bit version of the PowerShell process is started in sessions that use this session configuration. The acceptable values for this parameter are: x86 (32-bit) and AMD64 (64-bit). The default value is determined by the processor architecture of the computer that hosts the session configuration.
.PARAMETER Name
Specifies a name for the session configuration. This parameter is required.
.PARAMETER AssemblyName
Specifies the name of an assembly file (*.dll) in which the configuration type is defined. You can specify the path of the .dll in this parameter or in the value of the ApplicationBase parameter.
.PARAMETER ApplicationBase
Specifies the path of the assembly file (*.dll) that's specified in the value of the AssemblyName parameter. Use this parameter when the value of the AssemblyName parameter doesn't include a path. The default is the current directory.
.PARAMETER ConfigurationTypeName
Specifies the fully qualified name of the Microsoft .NET Framework type that's used for this configuration. The type that you specify must implement the System.Management.Automation.Remoting.PSSessionConfiguration class.
.PARAMETER RunAsCredential
Specifies credentials for commands in the session. By default, commands run with the permissions of the current user.
.PARAMETER ThreadApartmentState
Specifies the apartment state of the threading module to be used. Acceptable values are:
.PARAMETER ThreadOptions
Specifies how threads are created and used when a command runs in the session. The acceptable values for this parameter are:
.PARAMETER AccessMode
Enables and disables the session configuration and determines whether it can be used for remote or local sessions on the computer. The acceptable values for this parameter are:
.PARAMETER UseSharedProcess
Use only one process to host all sessions that are started by the same user and use the same session configuration. By default, each session is hosted in its own process.
.PARAMETER StartupScript
Specifies the fully qualified path of a PowerShell script. The specified script runs in the new session that uses the session configuration.
.PARAMETER MaximumReceivedDataSizePerCommandMB
Specifies a limit for the amount of data that can be sent to this computer in any single remote command. Enter the data size in megabytes (MB). The default is 50 MB.
.PARAMETER MaximumReceivedObjectSizeMB
Specifies a limit for the amount of data that can be sent to this computer in any single object. Enter the data size in megabytes. The default is 10 MB.
.PARAMETER SecurityDescriptorSddl
Specifies a Security Descriptor Definition Language (SDDL) string for the configuration.
.PARAMETER ShowSecurityDescriptorUI
Indicates that this cmdlet displays a property sheet that helps you create the SDDL for the session configuration. The property sheet appears after you enter the Register-PSSessionConfiguration command and then restart the WinRM service.
.PARAMETER Force
Suppresses all user prompts and restarts the WinRM service without prompting. Restarting the service makes the configuration change effective.
.PARAMETER NoServiceRestart
Doesn't restart the WinRM service, and suppresses the prompt to restart the service.
.PARAMETER PSVersion
Specifies the version of PowerShell in sessions that use this session configuration.
.PARAMETER SessionTypeOption
Specifies type-specific options for the session configuration. Enter a session type options object, such as the PSWorkflowExecutionOption object that the New-PSWorkflowExecutionOption cmdlet returns.
.PARAMETER TransportOption
Specifies the transport option.
.PARAMETER ModulesToImport
Specifies the modules that are automatically imported into sessions that use the session configuration.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Register-PSSessionConfiguration { param([String]$ProcessorArchitecture, [String]$Name, [String]$AssemblyName, [String]$ApplicationBase, [String]$ConfigurationTypeName, [PSCredential]$RunAsCredential, [ApartmentState]$ThreadApartmentState, [PSThreadOptions]$ThreadOptions, [PSSessionConfigurationAccessMode]$AccessMode, [switch]$UseSharedProcess, [String]$StartupScript, [Double]$MaximumReceivedDataSizePerCommandMB, [Double]$MaximumReceivedObjectSizeMB, [String]$SecurityDescriptorSddl, [switch]$ShowSecurityDescriptorUI, [switch]$Force, [switch]$NoServiceRestart, [Version]$PSVersion, [PSSessionTypeOption]$SessionTypeOption, [PSTransportOption]$TransportOption, [Object[]]$ModulesToImport, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates and registers a new session configuration.

`Register-PSSessionConfiguration [-ProcessorArchitecture <String>] [-Name] <String> [-RunAsCredential <PSCredential>] [-ThreadApartmentState <ApartmentState>] [-ThreadOptions <PSThreadOptions>] [-AccessMode <PSSessionConfigurationAccessMode>] [-UseSharedProcess] [-StartupScript <String>] [-MaximumReceivedDataSizePerCommandMB <Double>] [-MaximumReceivedObjectSizeMB <Double>] [-SecurityDescriptorSddl <String>] [-ShowSecurityDescriptorUI] [-Force] [-NoServiceRestart] [-TransportOption <PSTransportOption>] -Path <String> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ProcessorArchitecture
Determines whether a 32-bit or 64-bit version of the PowerShell process is started in sessions that use this session configuration. The acceptable values for this parameter are: x86 (32-bit) and AMD64 (64-bit). The default value is determined by the processor architecture of the computer that hosts the session configuration.
.PARAMETER Name
Specifies a name for the session configuration. This parameter is required.
.PARAMETER RunAsCredential
Specifies credentials for commands in the session. By default, commands run with the permissions of the current user.
.PARAMETER ThreadApartmentState
Specifies the apartment state of the threading module to be used. Acceptable values are:
.PARAMETER ThreadOptions
Specifies how threads are created and used when a command runs in the session. The acceptable values for this parameter are:
.PARAMETER AccessMode
Enables and disables the session configuration and determines whether it can be used for remote or local sessions on the computer. The acceptable values for this parameter are:
.PARAMETER UseSharedProcess
Use only one process to host all sessions that are started by the same user and use the same session configuration. By default, each session is hosted in its own process.
.PARAMETER StartupScript
Specifies the fully qualified path of a PowerShell script. The specified script runs in the new session that uses the session configuration.
.PARAMETER MaximumReceivedDataSizePerCommandMB
Specifies a limit for the amount of data that can be sent to this computer in any single remote command. Enter the data size in megabytes (MB). The default is 50 MB.
.PARAMETER MaximumReceivedObjectSizeMB
Specifies a limit for the amount of data that can be sent to this computer in any single object. Enter the data size in megabytes. The default is 10 MB.
.PARAMETER SecurityDescriptorSddl
Specifies a Security Descriptor Definition Language (SDDL) string for the configuration.
.PARAMETER ShowSecurityDescriptorUI
Indicates that this cmdlet displays a property sheet that helps you create the SDDL for the session configuration. The property sheet appears after you enter the Register-PSSessionConfiguration command and then restart the WinRM service.
.PARAMETER Force
Suppresses all user prompts and restarts the WinRM service without prompting. Restarting the service makes the configuration change effective.
.PARAMETER NoServiceRestart
Doesn't restart the WinRM service, and suppresses the prompt to restart the service.
.PARAMETER TransportOption
Specifies the transport option.
.PARAMETER Path
Specifies the path and filename of a session configuration file (.pssc), such as one created by New-PSSessionConfigurationFile. If you omit the path, the default is the current directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Register-PSSessionConfiguration { param([String]$ProcessorArchitecture, [String]$Name, [PSCredential]$RunAsCredential, [ApartmentState]$ThreadApartmentState, [PSThreadOptions]$ThreadOptions, [PSSessionConfigurationAccessMode]$AccessMode, [switch]$UseSharedProcess, [String]$StartupScript, [Double]$MaximumReceivedDataSizePerCommandMB, [Double]$MaximumReceivedObjectSizeMB, [String]$SecurityDescriptorSddl, [switch]$ShowSecurityDescriptorUI, [switch]$Force, [switch]$NoServiceRestart, [PSTransportOption]$TransportOption, [String]$Path, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes a PowerShell background job.

`Remove-Job [-Force] [-Id] <Int32[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Deletes a job even if the job's state is Running. If the Force parameter isn't specified, Remove-Job doesn't delete running jobs.
.PARAMETER Id
Deletes background jobs with the specified Id. You can enter a comma-separated array. The job's Id is a unique integer that identifies a job within the current session.
.PARAMETER WhatIf
Shows what would happen if Remove-Job runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before Remove-Job is run.
#>
function Remove-Job { param([switch]$Force, [Int32[]]$Id, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes a PowerShell background job.

`Remove-Job [-Job] <Job[]> [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Job
Specifies the jobs to be deleted. Enter a variable that contains the jobs or a command that gets the jobs. You can enter a comma-separated array.
.PARAMETER Force
Deletes a job even if the job's state is Running. If the Force parameter isn't specified, Remove-Job doesn't delete running jobs.
.PARAMETER WhatIf
Shows what would happen if Remove-Job runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before Remove-Job is run.
#>
function Remove-Job { param([Job[]]$Job, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes a PowerShell background job.

`Remove-Job [-Force] [-Name] <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Deletes a job even if the job's state is Running. If the Force parameter isn't specified, Remove-Job doesn't delete running jobs.
.PARAMETER Name
Only deletes jobs with the specified friendly name. Wildcards are permitted. You can enter a comma-separated array.
.PARAMETER WhatIf
Shows what would happen if Remove-Job runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before Remove-Job is run.
#>
function Remove-Job { param([switch]$Force, [String[]]$Name, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes a PowerShell background job.

`Remove-Job [-Force] [-InstanceId] <Guid[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Deletes a job even if the job's state is Running. If the Force parameter isn't specified, Remove-Job doesn't delete running jobs.
.PARAMETER InstanceId
Deletes jobs with the specified InstanceId. You can enter a comma-separated array. An InstanceId is a unique GUID that identifies a job.
.PARAMETER WhatIf
Shows what would happen if Remove-Job runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before Remove-Job is run.
#>
function Remove-Job { param([switch]$Force, [Guid[]]$InstanceId, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes a PowerShell background job.

`Remove-Job [-Force] [-Filter] <Hashtable> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Force
Deletes a job even if the job's state is Running. If the Force parameter isn't specified, Remove-Job doesn't delete running jobs.
.PARAMETER Filter
Deletes jobs that satisfy all the conditions established in the associated hash table. Enter a hash table where the keys are job properties and the values are job property values.
.PARAMETER WhatIf
Shows what would happen if Remove-Job runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before Remove-Job is run.
#>
function Remove-Job { param([switch]$Force, [Hashtable]$Filter, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes a PowerShell background job.

`Remove-Job [-State] <JobState> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER State
Only deletes jobs with the specified state. To delete jobs with a state of Running, use the Force parameter.
.PARAMETER WhatIf
Shows what would happen if Remove-Job runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before Remove-Job is run.
#>
function Remove-Job { param([JobState]$State, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Deletes a PowerShell background job.

`Remove-Job [-Command <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Command
Deletes jobs that include the specified words in the command. You can enter a comma-separated array.
.PARAMETER WhatIf
Shows what would happen if Remove-Job runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before Remove-Job is run.
#>
function Remove-Job { param([String[]]$Command, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes modules from the current session.

`Remove-Module [-Name] <String[]> [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the names of modules to remove. Wildcard characters are permitted. You can also pipe name strings to Remove-Module.
.PARAMETER Force
Indicates that this cmdlet removes read-only modules. By default, Remove-Module removes only read-write modules.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-Module { param([String[]]$Name, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes modules from the current session.

`Remove-Module [-FullyQualifiedName] <ModuleSpecification[]> [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER FullyQualifiedName
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER Force
Indicates that this cmdlet removes read-only modules. By default, Remove-Module removes only read-write modules.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-Module { param([ModuleSpecification[]]$FullyQualifiedName, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Removes modules from the current session.

`Remove-Module [-ModuleInfo] <PSModuleInfo[]> [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ModuleInfo
Specifies the module objects to remove. Enter a variable that contains a PSModuleInfo object or a command that gets a module object, such as a Get-Module command. You can also pipe module objects to Remove-Module.
.PARAMETER Force
Indicates that this cmdlet removes read-only modules. By default, Remove-Module removes only read-write modules.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-Module { param([PSModuleInfo[]]$ModuleInfo, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Closes one or more PowerShell sessions (PSSessions).

`Remove-PSSession [-Id] <Int32[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Id
Specifies an array of IDs of sessions. This cmdlet closes the PSSessions with the specified IDs. Type one or more IDs, separated by commas, or use the range operator (..) to specify a range of IDs.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-PSSession { param([Int32[]]$Id, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Closes one or more PowerShell sessions (PSSessions).

`Remove-PSSession [-Session] <PSSession[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Session
Specifies the session objects of the PSSessions to close. Enter a variable that contains the PSSessions or a command that creates or gets the PSSessions, such as a New-PSSession or Get-PSSession command. You can also pipe one or more session objects to Remove-PSSession.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-PSSession { param([PSSession[]]$Session, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Closes one or more PowerShell sessions (PSSessions).

`Remove-PSSession -ContainerId <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ContainerId
Specifies an array of IDs of containers. This cmdlet removes sessions for each of the specified containers. Use the docker ps command to get a list of container IDs. For more information, see the help for the docker ps command.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-PSSession { param([String[]]$ContainerId, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Closes one or more PowerShell sessions (PSSessions).

`Remove-PSSession -VMId <Guid[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER VMId
Specifies an array of ID of virtual machines. This cmdlet starts an interactive session with each of the specified virtual machines. To see the virtual machines that are available to you, use the following command:
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-PSSession { param([Guid[]]$VMId, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Closes one or more PowerShell sessions (PSSessions).

`Remove-PSSession -VMName <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER VMName
Specifies an array of names of virtual machines. This cmdlet starts an interactive session with each of the specified virtual machines. To see the virtual machines that are available to you, use the Get-VM cmdlet.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-PSSession { param([String[]]$VMName, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Closes one or more PowerShell sessions (PSSessions).

`Remove-PSSession -InstanceId <Guid[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InstanceId
Specifies an array of instance IDs. This cmdlet closes the PSSessions that have the specified instance IDs.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-PSSession { param([Guid[]]$InstanceId, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Closes one or more PowerShell sessions (PSSessions).

`Remove-PSSession -Name <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies an array of friendly names of sessions. This cmdlet closes the PSSessions that have the specified friendly names. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-PSSession { param([String[]]$Name, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Closes one or more PowerShell sessions (PSSessions).

`Remove-PSSession [-ComputerName] <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ComputerName
Specifies an array of names of computers. This cmdlet closes the PSSessions that are connected to the specified computers. Wildcard characters are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Remove-PSSession { param([String[]]$ComputerName, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Downloads and saves the newest help files to a file system directory.

`Save-Help [-DestinationPath] <String[]> [[-Module] <PSModuleInfo[]>] [-FullyQualifiedModule <ModuleSpecification[]>] [[-UICulture] <CultureInfo[]>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-Force] [-Scope <UpdateHelpScope>] [<CommonParameters>]`
.PARAMETER DestinationPath
Specifies the path of the folder in which the help files are saved. Don't specify a filename or filename extension.
.PARAMETER Module
Specifies modules for which this cmdlet downloads help. Enter one or more module names or name patterns in a comma-separated list or in a file that has one module name on each line. Wildcard characters are permitted. You can also pipe module objects from the Get-Module cmdlet to Save-Help.
.PARAMETER FullyQualifiedModule
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER UICulture
Specifies UI culture values for which this cmdlet gets updated help files. Enter one or more language codes, such as es-ES, a variable that contains culture objects, or a command that gets culture objects, such as a Get-Culture or Get-UICulture command. Wildcard characters aren't permitted.
.PARAMETER Credential
Specifies a user credential. This cmdlet runs the command by using credentials of a user who has permission to access the file system location specified by the DestinationPath parameter. This parameter is valid only when the DestinationPath or LiteralPath parameter is used in the command.
.PARAMETER UseDefaultCredentials
Indicates that this cmdlet runs the command, including the web download, with the credentials of the current user. By default, the command runs without explicit credentials.
.PARAMETER Force
Indicates that this cmdlet doesn't follow the once-per-day limitation, skips version checking, and downloads files that exceed the 1 GB limit.
.PARAMETER Scope
This parameter does nothing in this cmdlet.
#>
function Save-Help { param([String[]]$DestinationPath, [PSModuleInfo[]]$Module, [ModuleSpecification[]]$FullyQualifiedModule, [CultureInfo[]]$UICulture, [PSCredential]$Credential, [switch]$UseDefaultCredentials, [switch]$Force, [UpdateHelpScope]$Scope) }

<#
.SYNOPSIS
Downloads and saves the newest help files to a file system directory.

`Save-Help -LiteralPath <String[]> [[-Module] <PSModuleInfo[]>] [-FullyQualifiedModule <ModuleSpecification[]>] [[-UICulture] <CultureInfo[]>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-Force] [-Scope <UpdateHelpScope>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a path of the destination folder. Unlike the value of the DestinationPath parameter, the value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcard characters. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Module
Specifies modules for which this cmdlet downloads help. Enter one or more module names or name patterns in a comma-separated list or in a file that has one module name on each line. Wildcard characters are permitted. You can also pipe module objects from the Get-Module cmdlet to Save-Help.
.PARAMETER FullyQualifiedModule
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER UICulture
Specifies UI culture values for which this cmdlet gets updated help files. Enter one or more language codes, such as es-ES, a variable that contains culture objects, or a command that gets culture objects, such as a Get-Culture or Get-UICulture command. Wildcard characters aren't permitted.
.PARAMETER Credential
Specifies a user credential. This cmdlet runs the command by using credentials of a user who has permission to access the file system location specified by the DestinationPath parameter. This parameter is valid only when the DestinationPath or LiteralPath parameter is used in the command.
.PARAMETER UseDefaultCredentials
Indicates that this cmdlet runs the command, including the web download, with the credentials of the current user. By default, the command runs without explicit credentials.
.PARAMETER Force
Indicates that this cmdlet doesn't follow the once-per-day limitation, skips version checking, and downloads files that exceed the 1 GB limit.
.PARAMETER Scope
This parameter does nothing in this cmdlet.
#>
function Save-Help { param([String[]]$LiteralPath, [PSModuleInfo[]]$Module, [ModuleSpecification[]]$FullyQualifiedModule, [CultureInfo[]]$UICulture, [PSCredential]$Credential, [switch]$UseDefaultCredentials, [switch]$Force, [UpdateHelpScope]$Scope) }

<#
.SYNOPSIS
Turns script debugging features on and off, sets the trace level, and toggles strict mode.

`Set-PSDebug [-Trace <Int32>] [-Step] [-Strict] [<CommonParameters>]`
.PARAMETER Trace
Specifies the trace level for each line in a script. Each line is traced as it's run.
.PARAMETER Step
Turns on script stepping. Before each line runs, PowerShell prompts you to stop, continue, or enter a new interpreter level to inspect the state of the script.
.PARAMETER Strict
Specifies that variables must be assigned a value before being referenced in a script. If a variable is referenced before a value is assigned, PowerShell returns an exception error. This is equivalent to Set-StrictMode -Version 1. For more information, see Set-StrictMode.
#>
function Set-PSDebug { param([Int32]$Trace, [switch]$Step, [switch]$Strict) }

<#
.SYNOPSIS
Turns script debugging features on and off, sets the trace level, and toggles strict mode.

`Set-PSDebug [-Off] [<CommonParameters>]`
.PARAMETER Off
Turns off all script debugging features.
#>
function Set-PSDebug { param([switch]$Off) }

<#
.SYNOPSIS
Changes the properties of a registered session configuration.

`Set-PSSessionConfiguration [-Name] <String> [-ApplicationBase <String>] [-RunAsCredential <PSCredential>] [-ThreadApartmentState <ApartmentState>] [-ThreadOptions <PSThreadOptions>] [-AccessMode <PSSessionConfigurationAccessMode>] [-UseSharedProcess] [-StartupScript <String>] [-MaximumReceivedDataSizePerCommandMB <Double>] [-MaximumReceivedObjectSizeMB <Double>] [-SecurityDescriptorSddl <String>] [-ShowSecurityDescriptorUI] [-Force] [-NoServiceRestart] [-PSVersion <Version>] [-SessionTypeOption <PSSessionTypeOption>] [-TransportOption <PSTransportOption>] [-ModulesToImport <Object[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of the session configuration that you want to change.
.PARAMETER ApplicationBase
Specifies the path of the assembly file (*.dll) that is specified in the value of the AssemblyName parameter.
.PARAMETER RunAsCredential
Specifies credentials for commands in the session. By default, commands run with the permissions of the current user.
.PARAMETER ThreadApartmentState
Specifies the apartment state of the threading module to be used. Acceptable values are:
.PARAMETER ThreadOptions
Specifies the thread options setting in the configuration. This setting defines how threads are created and used when a command is executed in the session. The acceptable values for this parameter are:
.PARAMETER AccessMode
Enables and disables the session configuration and determines whether it can be used for remote or local sessions on the computer. The acceptable values for this parameter are:
.PARAMETER UseSharedProcess
Use only one process to host all sessions that are started by the same user and use the same session configuration. By default, each session is hosted in its own process.
.PARAMETER StartupScript
Specifies the startup script for the configuration. Enter the fully qualified path of a PowerShell script. The specified script runs in the new session that uses the session configuration.
.PARAMETER MaximumReceivedDataSizePerCommandMB
Specifies the limit on the amount of data that can be sent to this computer in any single remote command. Enter the data size in megabytes (MB). The default is 50.
.PARAMETER MaximumReceivedObjectSizeMB
Specifies the limits on the amount of data that can be sent to this computer in any single object. Enter the data size in megabytes. The default is 10.
.PARAMETER SecurityDescriptorSddl
Specifies a different Security Descriptor Definition Language (SDDL) string for the configuration.
.PARAMETER ShowSecurityDescriptorUI
When this parameter is used the cmdlet opens a property sheet that helps you create a new SDDL for the session configuration. The property sheet appears after you run the Set-PSSessionConfiguration command and then restart the WinRM service.
.PARAMETER Force
Suppresses all user prompts, and restarts the WinRM service without prompting. Restarting the service makes the configuration change effective.
.PARAMETER NoServiceRestart
Does not restart the WinRM service, and suppresses the prompt to restart the service.
.PARAMETER PSVersion
Specifies the version of PowerShell in sessions that use this session configuration.
.PARAMETER SessionTypeOption
Specifies type-specific options for the session configuration. Enter a session type options object, such as the PSWorkflowExecutionOption object that the New-PSWorkflowExecutionOption cmdlet returns.
.PARAMETER TransportOption
Specifies the transport options for the session configuration. Enter a transport options object, such as the WSManConfigurationOption object that the New-PSTransportOption cmdlet returns.
.PARAMETER ModulesToImport
Specifies the modules and snap-ins that are automatically imported into sessions that use the session configuration. Enter the module and snap-in names.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-PSSessionConfiguration { param([String]$Name, [String]$ApplicationBase, [PSCredential]$RunAsCredential, [ApartmentState]$ThreadApartmentState, [PSThreadOptions]$ThreadOptions, [PSSessionConfigurationAccessMode]$AccessMode, [switch]$UseSharedProcess, [String]$StartupScript, [Double]$MaximumReceivedDataSizePerCommandMB, [Double]$MaximumReceivedObjectSizeMB, [String]$SecurityDescriptorSddl, [switch]$ShowSecurityDescriptorUI, [switch]$Force, [switch]$NoServiceRestart, [Version]$PSVersion, [PSSessionTypeOption]$SessionTypeOption, [PSTransportOption]$TransportOption, [Object[]]$ModulesToImport, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Changes the properties of a registered session configuration.

`Set-PSSessionConfiguration [-Name] <String> [-AssemblyName] <String> [-ApplicationBase <String>] [-ConfigurationTypeName] <String> [-RunAsCredential <PSCredential>] [-ThreadApartmentState <ApartmentState>] [-ThreadOptions <PSThreadOptions>] [-AccessMode <PSSessionConfigurationAccessMode>] [-UseSharedProcess] [-StartupScript <String>] [-MaximumReceivedDataSizePerCommandMB <Double>] [-MaximumReceivedObjectSizeMB <Double>] [-SecurityDescriptorSddl <String>] [-ShowSecurityDescriptorUI] [-Force] [-NoServiceRestart] [-PSVersion <Version>] [-SessionTypeOption <PSSessionTypeOption>] [-TransportOption <PSTransportOption>] [-ModulesToImport <Object[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of the session configuration that you want to change.
.PARAMETER AssemblyName
Specifies the assembly name. This cmdlet creates a session configuration based on a class that is defined in an assembly.
.PARAMETER ApplicationBase
Specifies the path of the assembly file (*.dll) that is specified in the value of the AssemblyName parameter.
.PARAMETER ConfigurationTypeName
Specifies the type of the session configuration that is defined in the assembly in the AssemblyName parameter. The type that you specify must implement the System.Management.Automation.Remoting.PSSessionConfiguration class.
.PARAMETER RunAsCredential
Specifies credentials for commands in the session. By default, commands run with the permissions of the current user.
.PARAMETER ThreadApartmentState
Specifies the apartment state of the threading module to be used. Acceptable values are:
.PARAMETER ThreadOptions
Specifies the thread options setting in the configuration. This setting defines how threads are created and used when a command is executed in the session. The acceptable values for this parameter are:
.PARAMETER AccessMode
Enables and disables the session configuration and determines whether it can be used for remote or local sessions on the computer. The acceptable values for this parameter are:
.PARAMETER UseSharedProcess
Use only one process to host all sessions that are started by the same user and use the same session configuration. By default, each session is hosted in its own process.
.PARAMETER StartupScript
Specifies the startup script for the configuration. Enter the fully qualified path of a PowerShell script. The specified script runs in the new session that uses the session configuration.
.PARAMETER MaximumReceivedDataSizePerCommandMB
Specifies the limit on the amount of data that can be sent to this computer in any single remote command. Enter the data size in megabytes (MB). The default is 50.
.PARAMETER MaximumReceivedObjectSizeMB
Specifies the limits on the amount of data that can be sent to this computer in any single object. Enter the data size in megabytes. The default is 10.
.PARAMETER SecurityDescriptorSddl
Specifies a different Security Descriptor Definition Language (SDDL) string for the configuration.
.PARAMETER ShowSecurityDescriptorUI
When this parameter is used the cmdlet opens a property sheet that helps you create a new SDDL for the session configuration. The property sheet appears after you run the Set-PSSessionConfiguration command and then restart the WinRM service.
.PARAMETER Force
Suppresses all user prompts, and restarts the WinRM service without prompting. Restarting the service makes the configuration change effective.
.PARAMETER NoServiceRestart
Does not restart the WinRM service, and suppresses the prompt to restart the service.
.PARAMETER PSVersion
Specifies the version of PowerShell in sessions that use this session configuration.
.PARAMETER SessionTypeOption
Specifies type-specific options for the session configuration. Enter a session type options object, such as the PSWorkflowExecutionOption object that the New-PSWorkflowExecutionOption cmdlet returns.
.PARAMETER TransportOption
Specifies the transport options for the session configuration. Enter a transport options object, such as the WSManConfigurationOption object that the New-PSTransportOption cmdlet returns.
.PARAMETER ModulesToImport
Specifies the modules and snap-ins that are automatically imported into sessions that use the session configuration. Enter the module and snap-in names.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-PSSessionConfiguration { param([String]$Name, [String]$AssemblyName, [String]$ApplicationBase, [String]$ConfigurationTypeName, [PSCredential]$RunAsCredential, [ApartmentState]$ThreadApartmentState, [PSThreadOptions]$ThreadOptions, [PSSessionConfigurationAccessMode]$AccessMode, [switch]$UseSharedProcess, [String]$StartupScript, [Double]$MaximumReceivedDataSizePerCommandMB, [Double]$MaximumReceivedObjectSizeMB, [String]$SecurityDescriptorSddl, [switch]$ShowSecurityDescriptorUI, [switch]$Force, [switch]$NoServiceRestart, [Version]$PSVersion, [PSSessionTypeOption]$SessionTypeOption, [PSTransportOption]$TransportOption, [Object[]]$ModulesToImport, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Changes the properties of a registered session configuration.

`Set-PSSessionConfiguration [-Name] <String> [-RunAsCredential <PSCredential>] [-ThreadApartmentState <ApartmentState>] [-ThreadOptions <PSThreadOptions>] [-AccessMode <PSSessionConfigurationAccessMode>] [-UseSharedProcess] [-StartupScript <String>] [-MaximumReceivedDataSizePerCommandMB <Double>] [-MaximumReceivedObjectSizeMB <Double>] [-SecurityDescriptorSddl <String>] [-ShowSecurityDescriptorUI] [-Force] [-NoServiceRestart] [-TransportOption <PSTransportOption>] -Path <String> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the name of the session configuration that you want to change.
.PARAMETER RunAsCredential
Specifies credentials for commands in the session. By default, commands run with the permissions of the current user.
.PARAMETER ThreadApartmentState
Specifies the apartment state of the threading module to be used. Acceptable values are:
.PARAMETER ThreadOptions
Specifies the thread options setting in the configuration. This setting defines how threads are created and used when a command is executed in the session. The acceptable values for this parameter are:
.PARAMETER AccessMode
Enables and disables the session configuration and determines whether it can be used for remote or local sessions on the computer. The acceptable values for this parameter are:
.PARAMETER UseSharedProcess
Use only one process to host all sessions that are started by the same user and use the same session configuration. By default, each session is hosted in its own process.
.PARAMETER StartupScript
Specifies the startup script for the configuration. Enter the fully qualified path of a PowerShell script. The specified script runs in the new session that uses the session configuration.
.PARAMETER MaximumReceivedDataSizePerCommandMB
Specifies the limit on the amount of data that can be sent to this computer in any single remote command. Enter the data size in megabytes (MB). The default is 50.
.PARAMETER MaximumReceivedObjectSizeMB
Specifies the limits on the amount of data that can be sent to this computer in any single object. Enter the data size in megabytes. The default is 10.
.PARAMETER SecurityDescriptorSddl
Specifies a different Security Descriptor Definition Language (SDDL) string for the configuration.
.PARAMETER ShowSecurityDescriptorUI
When this parameter is used the cmdlet opens a property sheet that helps you create a new SDDL for the session configuration. The property sheet appears after you run the Set-PSSessionConfiguration command and then restart the WinRM service.
.PARAMETER Force
Suppresses all user prompts, and restarts the WinRM service without prompting. Restarting the service makes the configuration change effective.
.PARAMETER NoServiceRestart
Does not restart the WinRM service, and suppresses the prompt to restart the service.
.PARAMETER TransportOption
Specifies the transport options for the session configuration. Enter a transport options object, such as the WSManConfigurationOption object that the New-PSTransportOption cmdlet returns.
.PARAMETER Path
Specifies the path of a session configuration file (.pssc), such as one created by the New-PSSessionConfigurationFile cmdlet. If you omit the path, the default is the current directory.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-PSSessionConfiguration { param([String]$Name, [PSCredential]$RunAsCredential, [ApartmentState]$ThreadApartmentState, [PSThreadOptions]$ThreadOptions, [PSSessionConfigurationAccessMode]$AccessMode, [switch]$UseSharedProcess, [String]$StartupScript, [Double]$MaximumReceivedDataSizePerCommandMB, [Double]$MaximumReceivedObjectSizeMB, [String]$SecurityDescriptorSddl, [switch]$ShowSecurityDescriptorUI, [switch]$Force, [switch]$NoServiceRestart, [PSTransportOption]$TransportOption, [String]$Path, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Establishes and enforces coding rules in expressions, scripts, and scriptblocks.

`Set-StrictMode -Version <Version> [<CommonParameters>]`
.PARAMETER Version
Specifies the conditions that cause an error in strict mode. This parameter accepts any valid PowerShell version number. Any number higher than 3 is treated as Latest. The value supplied must be the string Latest or a string that can be converted to a System.Version type. The version must match a valid release version of PowerShell.
#>
function Set-StrictMode { param([Version]$Version) }

<#
.SYNOPSIS
Establishes and enforces coding rules in expressions, scripts, and scriptblocks.

`Set-StrictMode [-Off] [<CommonParameters>]`
.PARAMETER Off
Indicates that this cmdlet turns strict mode off for the current scope and all child scopes.
#>
function Set-StrictMode { param([switch]$Off) }

<#
.SYNOPSIS
Starts a PowerShell background job.

`Start-Job [-Name <String>] [-ScriptBlock] <ScriptBlock> [-Credential <PSCredential>] [-Authentication <AuthenticationMechanism>] [[-InitializationScript] <ScriptBlock>] [-WorkingDirectory <String>] [-RunAs32] [-PSVersion <Version>] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies a friendly name for the new job. You can use the name to identify the job to other job cmdlets, such as the Stop-Job cmdlet.
.PARAMETER ScriptBlock
Specifies the commands to run in the background job. To create a scriptblock, enclose the commands in curly braces ({}). Use the $input automatic variable to access the value of the InputObject parameter. This parameter is required.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. If the Credential parameter isn't specified, the command uses the current user's credentials.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate user credentials.
.PARAMETER InitializationScript
Specifies commands that run before the job starts. To create a scriptblock, enclose the commands in curly braces ({}).
.PARAMETER WorkingDirectory
Specifies the initial working directory of the background job. If the parameter isn't specified, the job runs from the default location. The default location is the current working directory of the caller that started the job.
.PARAMETER RunAs32
Beginning with PowerShell 7, the RunAs32 parameter doesn't work on 64-bit PowerShell (pwsh). If RunAs32 is specified in 64-bit PowerShell, Start-Job throws a terminating exception error. To start a 32-bit PowerShell (pwsh) process with RunAs32, you need to have the 32-bit PowerShell installed.
.PARAMETER PSVersion
Specifies a version of PowerShell to use for running the job. When the value of PSVersion is 5.1 The job is run in a Windows PowerShell 5.1 session. For any other value, the job is run using the current version of PowerShell.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects, or type a command or expression that generates the objects.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, for the script that is specified by the FilePath parameter or a command specified with the ScriptBlock parameter.
#>
function Start-Job { param([String]$Name, [ScriptBlock]$ScriptBlock, [PSCredential]$Credential, [AuthenticationMechanism]$Authentication, [ScriptBlock]$InitializationScript, [String]$WorkingDirectory, [switch]$RunAs32, [Version]$PSVersion, [PSObject]$InputObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Starts a PowerShell background job.

`Start-Job [-DefinitionName] <String> [[-DefinitionPath] <String>] [[-Type] <String>] [-WorkingDirectory <String>] [<CommonParameters>]`
.PARAMETER DefinitionName
Specifies the definition name of the job that this cmdlet starts. Use this parameter to start custom job types that have a definition name, such as scheduled jobs.
.PARAMETER DefinitionPath
Specifies path of the definition for the job that this cmdlet starts. Enter the definition path. The concatenation of the values of the DefinitionPath and DefinitionName parameters is the fully qualified path of the job definition. Use this parameter to start custom job types that have a definition path, such as scheduled jobs.
.PARAMETER Type
Specifies the custom type for jobs started by Start-Job. Enter a custom job type name, such as PSScheduledJob for scheduled jobs or PSWorkflowJob for workflows jobs. This parameter isn't valid for standard background jobs.
.PARAMETER WorkingDirectory
Specifies the initial working directory of the background job. If the parameter isn't specified, the job runs from the default location. The default location is the current working directory of the caller that started the job.
#>
function Start-Job { param([String]$DefinitionName, [String]$DefinitionPath, [String]$Type, [String]$WorkingDirectory) }

<#
.SYNOPSIS
Starts a PowerShell background job.

`Start-Job [-Name <String>] [-Credential <PSCredential>] [-FilePath] <String> [-Authentication <AuthenticationMechanism>] [[-InitializationScript] <ScriptBlock>] [-WorkingDirectory <String>] [-RunAs32] [-PSVersion <Version>] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies a friendly name for the new job. You can use the name to identify the job to other job cmdlets, such as the Stop-Job cmdlet.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. If the Credential parameter isn't specified, the command uses the current user's credentials.
.PARAMETER FilePath
Specifies a local script that Start-Job runs as a background job. Enter the path and file name of the script or use the pipeline to send a script path to Start-Job. The script must be on the local computer or in a folder that the local computer can access.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate user credentials.
.PARAMETER InitializationScript
Specifies commands that run before the job starts. To create a scriptblock, enclose the commands in curly braces ({}).
.PARAMETER WorkingDirectory
Specifies the initial working directory of the background job. If the parameter isn't specified, the job runs from the default location. The default location is the current working directory of the caller that started the job.
.PARAMETER RunAs32
Beginning with PowerShell 7, the RunAs32 parameter doesn't work on 64-bit PowerShell (pwsh). If RunAs32 is specified in 64-bit PowerShell, Start-Job throws a terminating exception error. To start a 32-bit PowerShell (pwsh) process with RunAs32, you need to have the 32-bit PowerShell installed.
.PARAMETER PSVersion
Specifies a version of PowerShell to use for running the job. When the value of PSVersion is 5.1 The job is run in a Windows PowerShell 5.1 session. For any other value, the job is run using the current version of PowerShell.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects, or type a command or expression that generates the objects.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, for the script that is specified by the FilePath parameter or a command specified with the ScriptBlock parameter.
#>
function Start-Job { param([String]$Name, [PSCredential]$Credential, [String]$FilePath, [AuthenticationMechanism]$Authentication, [ScriptBlock]$InitializationScript, [String]$WorkingDirectory, [switch]$RunAs32, [Version]$PSVersion, [PSObject]$InputObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Starts a PowerShell background job.

`Start-Job [-Name <String>] [-Credential <PSCredential>] -LiteralPath <String> [-Authentication <AuthenticationMechanism>] [[-InitializationScript] <ScriptBlock>] [-WorkingDirectory <String>] [-RunAs32] [-PSVersion <Version>] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [<CommonParameters>]`
.PARAMETER Name
Specifies a friendly name for the new job. You can use the name to identify the job to other job cmdlets, such as the Stop-Job cmdlet.
.PARAMETER Credential
Specifies a user account that has permission to perform this action. If the Credential parameter isn't specified, the command uses the current user's credentials.
.PARAMETER LiteralPath
Specifies a local script that this cmdlet runs as a background job. Enter the path of a script on the local computer.
.PARAMETER Authentication
Specifies the mechanism that is used to authenticate user credentials.
.PARAMETER InitializationScript
Specifies commands that run before the job starts. To create a scriptblock, enclose the commands in curly braces ({}).
.PARAMETER WorkingDirectory
Specifies the initial working directory of the background job. If the parameter isn't specified, the job runs from the default location. The default location is the current working directory of the caller that started the job.
.PARAMETER RunAs32
Beginning with PowerShell 7, the RunAs32 parameter doesn't work on 64-bit PowerShell (pwsh). If RunAs32 is specified in 64-bit PowerShell, Start-Job throws a terminating exception error. To start a 32-bit PowerShell (pwsh) process with RunAs32, you need to have the 32-bit PowerShell installed.
.PARAMETER PSVersion
Specifies a version of PowerShell to use for running the job. When the value of PSVersion is 5.1 The job is run in a Windows PowerShell 5.1 session. For any other value, the job is run using the current version of PowerShell.
.PARAMETER InputObject
Specifies input to the command. Enter a variable that contains the objects, or type a command or expression that generates the objects.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, for the script that is specified by the FilePath parameter or a command specified with the ScriptBlock parameter.
#>
function Start-Job { param([String]$Name, [PSCredential]$Credential, [String]$LiteralPath, [AuthenticationMechanism]$Authentication, [ScriptBlock]$InitializationScript, [String]$WorkingDirectory, [switch]$RunAs32, [Version]$PSVersion, [PSObject]$InputObject, [Object[]]$ArgumentList) }

<#
.SYNOPSIS
Stops a PowerShell background job.

`Stop-Job [-PassThru] [-Id] <Int32[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Id
Specifies the IDs of jobs that this cmdlet stops. The default is all jobs in the current session.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Job { param([switch]$PassThru, [Int32[]]$Id, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops a PowerShell background job.

`Stop-Job [-Job] <Job[]> [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Job
Specifies the jobs that this cmdlet stops. Enter a variable that contains the jobs or a command that gets the jobs. You can also use a pipeline operator to submit jobs to the Stop-Job cmdlet. By default, Stop-Job deletes all jobs that were started in the current session.
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Job { param([Job[]]$Job, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops a PowerShell background job.

`Stop-Job [-PassThru] [-Name] <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Name
Specifies friendly names of jobs that this cmdlet stops. Enter the job names in a comma-separated list or use wildcard characters (*) to enter a job name pattern. By default, Stop-Job stops all jobs created in the current session.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Job { param([switch]$PassThru, [String[]]$Name, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops a PowerShell background job.

`Stop-Job [-PassThru] [-InstanceId] <Guid[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER InstanceId
Specifies the instance IDs of jobs that this cmdlet stops. The default is all jobs.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Job { param([switch]$PassThru, [Guid[]]$InstanceId, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops a PowerShell background job.

`Stop-Job [-PassThru] [-State] <JobState> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER State
Specifies a job state. This cmdlet stops only jobs in the specified state. The acceptable values for this parameter are:
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Job { param([switch]$PassThru, [JobState]$State, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops a PowerShell background job.

`Stop-Job [-PassThru] [-Filter] <Hashtable> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER PassThru
Returns an object representing the item with which you are working. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a hash table of conditions. This cmdlet stops jobs that satisfy every condition. Enter a hash table where the keys are job properties and the values are job property values.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Job { param([switch]$PassThru, [Hashtable]$Filter, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
On Linux and macOS, the cmdlet calls the execv() function to provide similar behavior as POSIX shells.

`Switch-Process [[-WithCommand] <String[]>] [<CommonParameters>]`
.PARAMETER WithCommand
Specifies the native executable (and any parameters) to be run. All additional values passed as arguments are passed as an array of strings to be executed with the first command.
#>
function Switch-Process { param([String[]]$WithCommand) }

<#
.SYNOPSIS
Verifies that a module manifest file accurately describes the contents of a module.

`Test-ModuleManifest [-Path] <String> [<CommonParameters>]`
.PARAMETER Path
Specifies a path and file name for the manifest file. Enter an optional path and name of the module manifest file that has the .psd1 file name extension. The default location is the current directory. Wildcard characters are supported, but must resolve to a single module manifest file. This parameter is required. You can also pipe a path to Test-ModuleManifest.
#>
function Test-ModuleManifest { param([String]$Path) }

<#
.SYNOPSIS
Verifies the keys and values in a session configuration file.

`Test-PSSessionConfigurationFile [-Path] <String> [<CommonParameters>]`
.PARAMETER Path
Specifies the path and filename of a session configuration file (.pssc). If you omit the path, the default is the current folder. Wildcard characters are supported, but they must resolve to a single file. You can also pipe a session configuration file path to Test-PSSessionConfigurationFile.
#>
function Test-PSSessionConfigurationFile { param([String]$Path) }

<#
.SYNOPSIS
Deletes registered session configurations from the computer.

`Unregister-PSSessionConfiguration [-Name] <String> [-Force] [-NoServiceRestart] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Name
Specifies the names of the session configurations to delete. Enter one session configuration name or a configuration name pattern. Wildcard characters are permitted. This parameter is required.
.PARAMETER Force
Indicates that the cmdlet does not prompt you for confirmation, and restarts the WinRM service without prompting. Restarting the service makes the configuration change effective.
.PARAMETER NoServiceRestart
Indicates that this cmdlet does not restart the WinRM service, and suppresses the prompt to restart the service.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Unregister-PSSessionConfiguration { param([String]$Name, [switch]$Force, [switch]$NoServiceRestart, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Downloads and installs the newest help files on your computer.

`Update-Help [[-Module] <String[]>] [-FullyQualifiedModule <ModuleSpecification[]>] [[-SourcePath] <String[]>] [-Recurse] [[-UICulture] <CultureInfo[]>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-Force] [-Scope <UpdateHelpScope>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Module
Updates help for the specified modules. Enter one or more module names or name patterns in a comma-separated list, or specify a file that lists one module name on each line. Wildcard characters are permitted. You can pipeline modules from the Get-Module cmdlet to the Update-Help cmdlet.
.PARAMETER FullyQualifiedModule
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER SourcePath
Specifies a file system folder where Update-Help gets updated help files, instead of downloading them from the internet. Enter the path of a folder. Don't specify a file name or file name extension. You can pipeline a folder, such as one from the Get-Item or Get-ChildItem cmdlets, to Update-Help.
.PARAMETER Recurse
Performs a recursive search for help files in the specified directory. This parameter is valid only when the command uses the SourcePath parameter.
.PARAMETER UICulture
Specifies UI culture values for which this cmdlet gets updated help files. Enter one or more language codes, such as es-ES, a variable that contains culture objects, or a command that gets culture objects, such as a Get-Culture or Get-UICulture command. Wildcard characters are not permitted.
.PARAMETER Credential
Specifies credentials of a user who has permission to access the file system location specified by SourcePath. This parameter is valid only when the SourcePath or LiteralPath parameter is used in the command.
.PARAMETER UseDefaultCredentials
Indicates that Update-Help runs the command, including the internet download, using the credentials of the current user. By default, the command runs without explicit credentials.
.PARAMETER Force
Indicates that this cmdlet doesn't follow the once-per-day limitation, skips version checking, and downloads files that exceed the 1 GB limit.
.PARAMETER Scope
Specifies the system scope where help is updated. Updates at the AllUsers scope require administrative privileges on Windows systems. The -Scope parameter was introduced in PowerShell Core version 6.1.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Update-Help { param([String[]]$Module, [ModuleSpecification[]]$FullyQualifiedModule, [String[]]$SourcePath, [switch]$Recurse, [CultureInfo[]]$UICulture, [PSCredential]$Credential, [switch]$UseDefaultCredentials, [switch]$Force, [UpdateHelpScope]$Scope, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Downloads and installs the newest help files on your computer.

`Update-Help [[-Module] <String[]>] [-FullyQualifiedModule <ModuleSpecification[]>] [-LiteralPath <String[]>] [-Recurse] [[-UICulture] <CultureInfo[]>] [-Credential <PSCredential>] [-UseDefaultCredentials] [-Force] [-Scope <UpdateHelpScope>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Module
Updates help for the specified modules. Enter one or more module names or name patterns in a comma-separated list, or specify a file that lists one module name on each line. Wildcard characters are permitted. You can pipeline modules from the Get-Module cmdlet to the Update-Help cmdlet.
.PARAMETER FullyQualifiedModule
The value can be a module name, a full module specification, or a path to a module file.
.PARAMETER LiteralPath
Specifies the folder for updated help files instead of downloading them from the internet. Use this parameter or SourcePath if you've used the Save-Help cmdlet to download help files to a directory.
.PARAMETER Recurse
Performs a recursive search for help files in the specified directory. This parameter is valid only when the command uses the SourcePath parameter.
.PARAMETER UICulture
Specifies UI culture values for which this cmdlet gets updated help files. Enter one or more language codes, such as es-ES, a variable that contains culture objects, or a command that gets culture objects, such as a Get-Culture or Get-UICulture command. Wildcard characters are not permitted.
.PARAMETER Credential
Specifies credentials of a user who has permission to access the file system location specified by SourcePath. This parameter is valid only when the SourcePath or LiteralPath parameter is used in the command.
.PARAMETER UseDefaultCredentials
Indicates that Update-Help runs the command, including the internet download, using the credentials of the current user. By default, the command runs without explicit credentials.
.PARAMETER Force
Indicates that this cmdlet doesn't follow the once-per-day limitation, skips version checking, and downloads files that exceed the 1 GB limit.
.PARAMETER Scope
Specifies the system scope where help is updated. Updates at the AllUsers scope require administrative privileges on Windows systems. The -Scope parameter was introduced in PowerShell Core version 6.1.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Update-Help { param([String[]]$Module, [ModuleSpecification[]]$FullyQualifiedModule, [String[]]$LiteralPath, [switch]$Recurse, [CultureInfo[]]$UICulture, [PSCredential]$Credential, [switch]$UseDefaultCredentials, [switch]$Force, [UpdateHelpScope]$Scope, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Waits until one or all of the PowerShell jobs running in the session are in a terminating state.

`Wait-Job [-Any] [-Timeout <Int32>] [-Force] [-Id] <Int32[]> [<CommonParameters>]`
.PARAMETER Any
Indicates that this cmdlet returns the job object and continues execution when any job finishes. By default, Wait-Job waits until all of the specified jobs are complete before it displays the prompt.
.PARAMETER Timeout
Specifies the maximum wait time for each job, in seconds. The default value, -1, indicates that the cmdlet waits until the job finishes. The timing starts when you submit the Wait-Job command, not the Start-Job command.
.PARAMETER Force
Indicates that this cmdlet continues to wait for jobs in the Suspended or Disconnected state. By default, Wait-Job returns, or ends the wait, when jobs are in one of the following states:
.PARAMETER Id
Specifies an array of IDs of jobs for which this cmdlet waits.
#>
function Wait-Job { param([switch]$Any, [Int32]$Timeout, [switch]$Force, [Int32[]]$Id) }

<#
.SYNOPSIS
Waits until one or all of the PowerShell jobs running in the session are in a terminating state.

`Wait-Job [-Job] <Job[]> [-Any] [-Timeout <Int32>] [-Force] [<CommonParameters>]`
.PARAMETER Job
Specifies the jobs for which this cmdlet waits. Enter a variable that contains the job objects or a command that gets the job objects. You can also use a pipeline operator to send job objects to the Wait-Job cmdlet. By default, Wait-Job waits for all jobs created in the current session.
.PARAMETER Any
Indicates that this cmdlet returns the job object and continues execution when any job finishes. By default, Wait-Job waits until all of the specified jobs are complete before it displays the prompt.
.PARAMETER Timeout
Specifies the maximum wait time for each job, in seconds. The default value, -1, indicates that the cmdlet waits until the job finishes. The timing starts when you submit the Wait-Job command, not the Start-Job command.
.PARAMETER Force
Indicates that this cmdlet continues to wait for jobs in the Suspended or Disconnected state. By default, Wait-Job returns, or ends the wait, when jobs are in one of the following states:
#>
function Wait-Job { param([Job[]]$Job, [switch]$Any, [Int32]$Timeout, [switch]$Force) }

<#
.SYNOPSIS
Waits until one or all of the PowerShell jobs running in the session are in a terminating state.

`Wait-Job [-Any] [-Timeout <Int32>] [-Force] [-Name] <String[]> [<CommonParameters>]`
.PARAMETER Any
Indicates that this cmdlet returns the job object and continues execution when any job finishes. By default, Wait-Job waits until all of the specified jobs are complete before it displays the prompt.
.PARAMETER Timeout
Specifies the maximum wait time for each job, in seconds. The default value, -1, indicates that the cmdlet waits until the job finishes. The timing starts when you submit the Wait-Job command, not the Start-Job command.
.PARAMETER Force
Indicates that this cmdlet continues to wait for jobs in the Suspended or Disconnected state. By default, Wait-Job returns, or ends the wait, when jobs are in one of the following states:
.PARAMETER Name
Specifies friendly names of jobs for which this cmdlet waits.
#>
function Wait-Job { param([switch]$Any, [Int32]$Timeout, [switch]$Force, [String[]]$Name) }

<#
.SYNOPSIS
Waits until one or all of the PowerShell jobs running in the session are in a terminating state.

`Wait-Job [-Any] [-Timeout <Int32>] [-Force] [-InstanceId] <Guid[]> [<CommonParameters>]`
.PARAMETER Any
Indicates that this cmdlet returns the job object and continues execution when any job finishes. By default, Wait-Job waits until all of the specified jobs are complete before it displays the prompt.
.PARAMETER Timeout
Specifies the maximum wait time for each job, in seconds. The default value, -1, indicates that the cmdlet waits until the job finishes. The timing starts when you submit the Wait-Job command, not the Start-Job command.
.PARAMETER Force
Indicates that this cmdlet continues to wait for jobs in the Suspended or Disconnected state. By default, Wait-Job returns, or ends the wait, when jobs are in one of the following states:
.PARAMETER InstanceId
Specifies an array of instance IDs of jobs for which this cmdlet waits. The default is all jobs.
#>
function Wait-Job { param([switch]$Any, [Int32]$Timeout, [switch]$Force, [Guid[]]$InstanceId) }

<#
.SYNOPSIS
Waits until one or all of the PowerShell jobs running in the session are in a terminating state.

`Wait-Job [-Any] [-Timeout <Int32>] [-Force] [-State] <JobState> [<CommonParameters>]`
.PARAMETER Any
Indicates that this cmdlet returns the job object and continues execution when any job finishes. By default, Wait-Job waits until all of the specified jobs are complete before it displays the prompt.
.PARAMETER Timeout
Specifies the maximum wait time for each job, in seconds. The default value, -1, indicates that the cmdlet waits until the job finishes. The timing starts when you submit the Wait-Job command, not the Start-Job command.
.PARAMETER Force
Indicates that this cmdlet continues to wait for jobs in the Suspended or Disconnected state. By default, Wait-Job returns, or ends the wait, when jobs are in one of the following states:
.PARAMETER State
Specifies a job state. This cmdlet waits only for jobs in the specified state. The acceptable values for this parameter are:
#>
function Wait-Job { param([switch]$Any, [Int32]$Timeout, [switch]$Force, [JobState]$State) }

<#
.SYNOPSIS
Waits until one or all of the PowerShell jobs running in the session are in a terminating state.

`Wait-Job [-Any] [-Timeout <Int32>] [-Force] [-Filter] <Hashtable> [<CommonParameters>]`
.PARAMETER Any
Indicates that this cmdlet returns the job object and continues execution when any job finishes. By default, Wait-Job waits until all of the specified jobs are complete before it displays the prompt.
.PARAMETER Timeout
Specifies the maximum wait time for each job, in seconds. The default value, -1, indicates that the cmdlet waits until the job finishes. The timing starts when you submit the Wait-Job command, not the Start-Job command.
.PARAMETER Force
Indicates that this cmdlet continues to wait for jobs in the Suspended or Disconnected state. By default, Wait-Job returns, or ends the wait, when jobs are in one of the following states:
.PARAMETER Filter
Specifies a hash table of conditions. This cmdlet waits for jobs that satisfy all of the conditions in the hash table. Enter a hash table where the keys are job properties and the values are job property values.
#>
function Wait-Job { param([switch]$Any, [Int32]$Timeout, [switch]$Force, [Hashtable]$Filter) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] [-EQ] [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER EQ
Indicates that this cmdlet gets objects if the property value is the same as the specified value.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$EQ) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-FilterScript] <ScriptBlock> [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER FilterScript
Specifies the scriptblock that's used to filter the objects. Enclose the scriptblock in braces ({}).
#>
function Where-Object { param([PSObject]$InputObject, [ScriptBlock]$FilterScript) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -Match [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER Match
Indicates that this cmdlet gets objects if the property value matches the specified regular expression. When the input is a single object, the matched value is saved in the $Matches automatic variable.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$Match) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CEQ [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CEQ
Indicates that this cmdlet gets objects if the property value is the same as the specified value. This operation is case-sensitive.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CEQ) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -NE [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER NE
Indicates that this cmdlet gets objects if the property value is different than the specified value.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$NE) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CNE [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CNE
Indicates that this cmdlet gets objects if the property value is different than the specified value. This operation is case-sensitive.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CNE) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -GT [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER GT
Indicates that this cmdlet gets objects if the property value is greater than the specified value.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$GT) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CGT [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CGT
Indicates that this cmdlet gets objects if the property value is greater than the specified value. This operation is case-sensitive.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CGT) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -LT [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER LT
Indicates that this cmdlet gets objects if the property value is less than the specified value.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$LT) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CLT [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CLT
Indicates that this cmdlet gets objects if the property value is less-than the specified value. This operation is case-sensitive.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CLT) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -GE [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER GE
Indicates that this cmdlet gets objects if the property value is greater than or equal to the specified value.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$GE) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CGE [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CGE
Indicates that this cmdlet gets objects if the property value is greater than or equal to the specified value. This operation is case-sensitive.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CGE) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -LE [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER LE
Indicates that this cmdlet gets objects if the property value is less than or equal to the specified value.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$LE) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CLE [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CLE
Indicates that this cmdlet gets objects if the property value is less-than or equal to the specified value. This operation is case-sensitive.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CLE) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -Like [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER Like
Indicates that this cmdlet gets objects if the property value matches a value that includes wildcard characters (*).
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$Like) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CLike [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CLike
Indicates that this cmdlet gets objects if the property value matches a value that includes wildcard characters (*). This operation is case-sensitive.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CLike) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -NotLike [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER NotLike
Indicates that this cmdlet gets objects if the property value doesn't match a value that includes wildcard characters (*).
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$NotLike) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CNotLike [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CNotLike
Indicates that this cmdlet gets objects if the property value doesn't match a value that includes wildcard characters. This operation is case-sensitive.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CNotLike) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CMatch [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CMatch
Indicates that this cmdlet gets objects if the property value matches the specified regular expression. This operation is case-sensitive. When the input is a single object, the matched value is saved in the $Matches automatic variable.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CMatch) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -NotMatch [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER NotMatch
Indicates that this cmdlet gets objects when the property value doesn't match the specified regular expression. When the input is a single object, the matched value is saved in the $Matches automatic variable.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$NotMatch) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CNotMatch [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CNotMatch
Indicates that this cmdlet gets objects if the property value doesn't match the specified regular expression. This operation is case-sensitive. When the input is a single object, the matched value is saved in the $Matches automatic variable.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CNotMatch) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -Contains [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER Contains
Indicates that this cmdlet gets objects if any item in the property value of the object is an exact match for the specified value.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$Contains) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CContains [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CContains
Indicates that this cmdlet gets objects from a collection if the property value of the object is an exact match for the specified value. This operation is case-sensitive.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CContains) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -NotContains [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER NotContains
Indicates that this cmdlet gets objects if none of the items in the property value is an exact match for the specified value.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$NotContains) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CNotContains [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CNotContains
Indicates that this cmdlet gets objects if the property value of the object isn't an exact match for the specified value. This operation is case-sensitive.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CNotContains) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -In [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER In
Indicates that this cmdlet gets objects if the property value matches any of the specified values. For example:
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$In) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CIn [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CIn
Indicates that this cmdlet gets objects if the property value includes the specified value. This operation is case-sensitive.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CIn) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -NotIn [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER NotIn
Indicates that this cmdlet gets objects if the property value isn't an exact match for any of the specified values.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$NotIn) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -CNotIn [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER CNotIn
Indicates that this cmdlet gets objects if the property value isn't an exact match for the specified value. This operation is case-sensitive.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$CNotIn) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -Is [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER Is
Indicates that this cmdlet gets objects if the property value is an instance of the specified .NET type. Enclose the type name in square brackets.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$Is) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> [[-Value] <Object>] -IsNot [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Value
Specifies a property value. The parameter name, Value, is optional. This parameter accepts wildcard characters when used with the following comparison parameters:
.PARAMETER IsNot
Indicates that this cmdlet gets objects if the property value isn't an instance of the specified .NET type.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [Object]$Value, [switch]$IsNot) }

<#
.SYNOPSIS
Selects objects from a collection based on their property values.

`Where-Object [-InputObject <PSObject>] [-Property] <String> -Not [<CommonParameters>]`
.PARAMETER InputObject
Specifies the objects to filter. You can also pipe the objects to Where-Object.
.PARAMETER Property
Specifies the name of a property of the input object. The property must be an instance property, not a static property. This is a positional parameter, so the name, Property, is optional.
.PARAMETER Not
Indicates that this cmdlet gets objects if the property doesn't exist or has a value of $null or $false.
#>
function Where-Object { param([PSObject]$InputObject, [String]$Property, [switch]$Not) }
