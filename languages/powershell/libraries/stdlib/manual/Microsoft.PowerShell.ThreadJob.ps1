<#
.SYNOPSIS
Creates background jobs similar to the Start-Job cmdlet.

`Start-ThreadJob [-ScriptBlock] <ScriptBlock> [-Name <String>] [-InitializationScript <ScriptBlock>] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [-ThrottleLimit <Int32>] [-StreamingHost <PSHost>] [<CommonParameters>]`
.PARAMETER ScriptBlock
Specifies the commands to run in the background job. Enclose the commands in braces ({}) to create a scriptblock. Use the $input automatic variable to access the value of the InputObject parameter. This parameter is required.
.PARAMETER Name
Specifies a friendly name for the new job. You can use the name to identify the job to other job cmdlets, such as the Stop-Job cmdlet.
.PARAMETER InitializationScript
Specifies commands that run before the job starts. Enclose the commands in braces ({}) to create a scriptblock.
.PARAMETER InputObject
Specifies the objects used as input to the scriptblock. It also allows for pipeline input. Use the $input automatic variable in the scriptblock to access the input objects.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, for the script that is specified by the FilePath or ScriptBlock parameters.
.PARAMETER ThrottleLimit
This parameter limits the number of jobs running at one time. As jobs are started, they are queued and wait until a thread is available in the thread pool to run the job. The default limit is 5 threads.
.PARAMETER StreamingHost
This parameter provides a thread safe way to allow Write-Host output to go directly to the passed in PSHost object. Without it, Write-Host output goes to the job information data stream collection and doesn't appear in a host console until after the jobs finish running.
#>
function Start-ThreadJob { param([ScriptBlock]$ScriptBlock, [String]$Name, [ScriptBlock]$InitializationScript, [PSObject]$InputObject, [Object[]]$ArgumentList, [Int32]$ThrottleLimit, [PSHost]$StreamingHost) }

<#
.SYNOPSIS
Creates background jobs similar to the Start-Job cmdlet.

`Start-ThreadJob [-FilePath] <String> [-Name <String>] [-InitializationScript <ScriptBlock>] [-InputObject <PSObject>] [-ArgumentList <Object[]>] [-ThrottleLimit <Int32>] [-StreamingHost <PSHost>] [<CommonParameters>]`
.PARAMETER FilePath
Specifies a script file to run as a background job. Enter the path and filename of the script. The script must be on the local computer or in a folder that the local computer can access.
.PARAMETER Name
Specifies a friendly name for the new job. You can use the name to identify the job to other job cmdlets, such as the Stop-Job cmdlet.
.PARAMETER InitializationScript
Specifies commands that run before the job starts. Enclose the commands in braces ({}) to create a scriptblock.
.PARAMETER InputObject
Specifies the objects used as input to the scriptblock. It also allows for pipeline input. Use the $input automatic variable in the scriptblock to access the input objects.
.PARAMETER ArgumentList
Specifies an array of arguments, or parameter values, for the script that is specified by the FilePath or ScriptBlock parameters.
.PARAMETER ThrottleLimit
This parameter limits the number of jobs running at one time. As jobs are started, they are queued and wait until a thread is available in the thread pool to run the job. The default limit is 5 threads.
.PARAMETER StreamingHost
This parameter provides a thread safe way to allow Write-Host output to go directly to the passed in PSHost object. Without it, Write-Host output goes to the job information data stream collection and doesn't appear in a host console until after the jobs finish running.
#>
function Start-ThreadJob { param([String]$FilePath, [String]$Name, [ScriptBlock]$InitializationScript, [PSObject]$InputObject, [Object[]]$ArgumentList, [Int32]$ThrottleLimit, [PSHost]$StreamingHost) }
