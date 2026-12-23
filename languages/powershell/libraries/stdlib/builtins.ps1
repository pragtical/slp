<#
.SYNOPSIS
List directory or provider entries. Use `-File` to omit directories and `-Recurse` for nested entries.
.OUTPUTS
FileSystemInfo
#>
function Get-ChildItem { param([-Path] String[], -Filter String, -Recurse, -File) }

<#
.SYNOPSIS
Read a file as lines. Supply `-Raw` to return its contents as one string.
.OUTPUTS
String
#>
function Get-Content { param([-Path] String[], -Raw, -Encoding Encoding) }

<#
.SYNOPSIS
Replace file contents. Use `Add-Content` to append instead.
.OUTPUTS
void
#>
function Set-Content { param([-Path] String[], [-Value] Object[]) }

<#
.SYNOPSIS
Filter pipeline input with a script block. `$_` refers to the current object.
.OUTPUTS
Object
#>
function Where-Object { param([-FilterScript] ScriptBlock) }

<#
.SYNOPSIS
Invoke a script block once per input object and pass its output down the pipeline.
.OUTPUTS
Object
#>
function ForEach-Object { param([-Process] ScriptBlock[]) }

<#
.SYNOPSIS
Choose properties or limit results using `-First` and `-Last`.
.OUTPUTS
PSObject
#>
function Select-Object { param([-Property] Object[], -First Int32) }

<#
.SYNOPSIS
Send text to the host display. Use `Write-Output` for values consumed by later commands.
.OUTPUTS
void
#>
function Write-Host { param([-Object] Object, -NoNewline) }

<#
.SYNOPSIS
Send values to the success stream so later pipeline stages can consume them.
.OUTPUTS
PSObject
#>
function Write-Output { param([-InputObject] PSObject[]) }

<#
.SYNOPSIS
Check whether a path exists. Use `-PathType Leaf` to test for a file.
.OUTPUTS
Boolean
#>
function Test-Path { param([-Path] String[]) }

<#
.SYNOPSIS
Combine a provider path and child name with the correct separator.
.OUTPUTS
String
#>
function Join-Path { param([-Path] String[], [-ChildPath] String) }

<#
.SYNOPSIS
Parse JSON into objects. Read a file with `Get-Content -Raw` before piping it here.
.OUTPUTS
PSObject
#>
function ConvertFrom-Json { param([-InputObject] String) }
