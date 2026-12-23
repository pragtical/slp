<#
.SYNOPSIS
Creates a record of all or part of a PowerShell session to a text file.

`Start-Transcript [[-Path] <String>] [-Append] [-Force] [-NoClobber] [-IncludeInvocationHeader] [-UseMinimalHeader] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies a location to the transcript file. Enter a path to a .txt file. Wildcards aren't permitted. If any of the directories in the path don't exist, the command fails.
.PARAMETER Append
Indicates that this cmdlet adds the new transcript to the end of an existing file. Use the Path parameter to specify the file.
.PARAMETER Force
Allows the cmdlet to append the transcript to an existing read-only file. When used on a read-only file, the cmdlet changes the file permission to read-write. The cmdlet can't override security restrictions when this parameter is used.
.PARAMETER NoClobber
Indicates that this cmdlet doesn't overwrite an existing file. By default, if a transcript file exists in the specified path, Start-Transcript overwrites the file without warning.
.PARAMETER IncludeInvocationHeader
Indicates that this cmdlet logs the time stamp when commands are run.
.PARAMETER UseMinimalHeader
Prepend a short header to the transcript, instead of the detailed header included by default. This parameter was added in PowerShell 6.2.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Start-Transcript { param([String]$Path, [switch]$Append, [switch]$Force, [switch]$NoClobber, [switch]$IncludeInvocationHeader, [switch]$UseMinimalHeader, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a record of all or part of a PowerShell session to a text file.

`Start-Transcript [[-LiteralPath] <String>] [-Append] [-Force] [-NoClobber] [-IncludeInvocationHeader] [-UseMinimalHeader] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies a location to the transcript file. Unlike the Path parameter, the value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks inform PowerShell not to interpret any characters as escape sequences.
.PARAMETER Append
Indicates that this cmdlet adds the new transcript to the end of an existing file. Use the Path parameter to specify the file.
.PARAMETER Force
Allows the cmdlet to append the transcript to an existing read-only file. When used on a read-only file, the cmdlet changes the file permission to read-write. The cmdlet can't override security restrictions when this parameter is used.
.PARAMETER NoClobber
Indicates that this cmdlet doesn't overwrite an existing file. By default, if a transcript file exists in the specified path, Start-Transcript overwrites the file without warning.
.PARAMETER IncludeInvocationHeader
Indicates that this cmdlet logs the time stamp when commands are run.
.PARAMETER UseMinimalHeader
Prepend a short header to the transcript, instead of the detailed header included by default. This parameter was added in PowerShell 6.2.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Start-Transcript { param([String]$LiteralPath, [switch]$Append, [switch]$Force, [switch]$NoClobber, [switch]$IncludeInvocationHeader, [switch]$UseMinimalHeader, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a record of all or part of a PowerShell session to a text file.

`Start-Transcript [[-OutputDirectory] <String>] [-Append] [-Force] [-NoClobber] [-IncludeInvocationHeader] [-UseMinimalHeader] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER OutputDirectory
Specifies a specific path and folder in which to save a transcript. PowerShell automatically assigns the transcript name. If you use a relative path, the path is relative to your Documents directory on Windows. On Linux and macOS, the path is relative to your home directory.
.PARAMETER Append
Indicates that this cmdlet adds the new transcript to the end of an existing file. Use the Path parameter to specify the file.
.PARAMETER Force
Allows the cmdlet to append the transcript to an existing read-only file. When used on a read-only file, the cmdlet changes the file permission to read-write. The cmdlet can't override security restrictions when this parameter is used.
.PARAMETER NoClobber
Indicates that this cmdlet doesn't overwrite an existing file. By default, if a transcript file exists in the specified path, Start-Transcript overwrites the file without warning.
.PARAMETER IncludeInvocationHeader
Indicates that this cmdlet logs the time stamp when commands are run.
.PARAMETER UseMinimalHeader
Prepend a short header to the transcript, instead of the detailed header included by default. This parameter was added in PowerShell 6.2.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Start-Transcript { param([String]$OutputDirectory, [switch]$Append, [switch]$Force, [switch]$NoClobber, [switch]$IncludeInvocationHeader, [switch]$UseMinimalHeader, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Stops a transcript.

`Stop-Transcript [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Stop-Transcript { param([switch]$WhatIf, [switch]$Confirm) }
