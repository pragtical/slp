<#
.SYNOPSIS
Creates a compressed archive, or zipped file, from specified files and directories.

`Compress-Archive [-Path] <String[]> [-DestinationPath] <String> [-CompressionLevel <String>] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path or paths to the files that you want to add to the archive zipped file. To specify multiple paths, and include files in multiple locations, use commas to separate the paths.
.PARAMETER DestinationPath
This parameter is required and specifies the path to the archive output file. The DestinationPath should include the name of the zipped file, and either the absolute or relative path to the zipped file.
.PARAMETER CompressionLevel
Specifies how much compression to apply when you're creating the archive file. Faster compression requires less time to create the file, but can result in larger file sizes.
.PARAMETER PassThru
Causes the cmdlet to output a file object representing the archive file created.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Compress-Archive { param([String[]]$Path, [String]$DestinationPath, [String]$CompressionLevel, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a compressed archive, or zipped file, from specified files and directories.

`Compress-Archive [-Path] <String[]> [-DestinationPath] <String> [-CompressionLevel <String>] -Update [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path or paths to the files that you want to add to the archive zipped file. To specify multiple paths, and include files in multiple locations, use commas to separate the paths.
.PARAMETER DestinationPath
This parameter is required and specifies the path to the archive output file. The DestinationPath should include the name of the zipped file, and either the absolute or relative path to the zipped file.
.PARAMETER CompressionLevel
Specifies how much compression to apply when you're creating the archive file. Faster compression requires less time to create the file, but can result in larger file sizes.
.PARAMETER Update
Updates the specified archive by replacing older file versions in the archive with newer file versions that have the same names. You can also add this parameter to add files to an existing archive.
.PARAMETER PassThru
Causes the cmdlet to output a file object representing the archive file created.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Compress-Archive { param([String[]]$Path, [String]$DestinationPath, [String]$CompressionLevel, [switch]$Update, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a compressed archive, or zipped file, from specified files and directories.

`Compress-Archive [-Path] <String[]> [-DestinationPath] <String> [-CompressionLevel <String>] -Force [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path or paths to the files that you want to add to the archive zipped file. To specify multiple paths, and include files in multiple locations, use commas to separate the paths.
.PARAMETER DestinationPath
This parameter is required and specifies the path to the archive output file. The DestinationPath should include the name of the zipped file, and either the absolute or relative path to the zipped file.
.PARAMETER CompressionLevel
Specifies how much compression to apply when you're creating the archive file. Faster compression requires less time to create the file, but can result in larger file sizes.
.PARAMETER Force
Use this parameter to overwrite an existing archive file.
.PARAMETER PassThru
Causes the cmdlet to output a file object representing the archive file created.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Compress-Archive { param([String[]]$Path, [String]$DestinationPath, [String]$CompressionLevel, [switch]$Force, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a compressed archive, or zipped file, from specified files and directories.

`Compress-Archive -LiteralPath <String[]> [-DestinationPath] <String> [-CompressionLevel <String>] -Update [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path or paths to the files that you want to add to the archive zipped file. Unlike the Path parameter, the value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose each escape character in single quotation marks, to instruct PowerShell not to interpret any characters as escape sequences. To specify multiple paths, and include files in multiple locations in your output zipped file, use commas to separate the paths.
.PARAMETER DestinationPath
This parameter is required and specifies the path to the archive output file. The DestinationPath should include the name of the zipped file, and either the absolute or relative path to the zipped file.
.PARAMETER CompressionLevel
Specifies how much compression to apply when you're creating the archive file. Faster compression requires less time to create the file, but can result in larger file sizes.
.PARAMETER Update
Updates the specified archive by replacing older file versions in the archive with newer file versions that have the same names. You can also add this parameter to add files to an existing archive.
.PARAMETER PassThru
Causes the cmdlet to output a file object representing the archive file created.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Compress-Archive { param([String[]]$LiteralPath, [String]$DestinationPath, [String]$CompressionLevel, [switch]$Update, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a compressed archive, or zipped file, from specified files and directories.

`Compress-Archive -LiteralPath <String[]> [-DestinationPath] <String> [-CompressionLevel <String>] -Force [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path or paths to the files that you want to add to the archive zipped file. Unlike the Path parameter, the value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose each escape character in single quotation marks, to instruct PowerShell not to interpret any characters as escape sequences. To specify multiple paths, and include files in multiple locations in your output zipped file, use commas to separate the paths.
.PARAMETER DestinationPath
This parameter is required and specifies the path to the archive output file. The DestinationPath should include the name of the zipped file, and either the absolute or relative path to the zipped file.
.PARAMETER CompressionLevel
Specifies how much compression to apply when you're creating the archive file. Faster compression requires less time to create the file, but can result in larger file sizes.
.PARAMETER Force
Use this parameter to overwrite an existing archive file.
.PARAMETER PassThru
Causes the cmdlet to output a file object representing the archive file created.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Compress-Archive { param([String[]]$LiteralPath, [String]$DestinationPath, [String]$CompressionLevel, [switch]$Force, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Creates a compressed archive, or zipped file, from specified files and directories.

`Compress-Archive -LiteralPath <String[]> [-DestinationPath] <String> [-CompressionLevel <String>] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path or paths to the files that you want to add to the archive zipped file. Unlike the Path parameter, the value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose each escape character in single quotation marks, to instruct PowerShell not to interpret any characters as escape sequences. To specify multiple paths, and include files in multiple locations in your output zipped file, use commas to separate the paths.
.PARAMETER DestinationPath
This parameter is required and specifies the path to the archive output file. The DestinationPath should include the name of the zipped file, and either the absolute or relative path to the zipped file.
.PARAMETER CompressionLevel
Specifies how much compression to apply when you're creating the archive file. Faster compression requires less time to create the file, but can result in larger file sizes.
.PARAMETER PassThru
Causes the cmdlet to output a file object representing the archive file created.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Compress-Archive { param([String[]]$LiteralPath, [String]$DestinationPath, [String]$CompressionLevel, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Extracts files from a specified archive (zipped) file.

`Expand-Archive [-Path] <String> [[-DestinationPath] <String>] [-Force] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to the archive file.
.PARAMETER DestinationPath
By default, Expand-Archive creates a folder in the current location that's the same name as the ZIP file. The parameter allows you to specify the path to a different folder. The target folder is created if it doesn't exist.
.PARAMETER Force
Use this parameter to overwrite existing files. By default, Expand-Archive doesn't overwrite.
.PARAMETER PassThru
Causes the cmdlet to output a list of the files expanded from the archive.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Expand-Archive { param([String]$Path, [String]$DestinationPath, [switch]$Force, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Extracts files from a specified archive (zipped) file.

`Expand-Archive -LiteralPath <String> [[-DestinationPath] <String>] [-Force] [-PassThru] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to an archive file. Unlike the Path parameter, the value of LiteralPath is used exactly as it's typed. Wildcard characters aren't supported. If the path includes escape characters, enclose each escape character in single quotation marks, to instruct PowerShell not to interpret any characters as escape sequences.
.PARAMETER DestinationPath
By default, Expand-Archive creates a folder in the current location that's the same name as the ZIP file. The parameter allows you to specify the path to a different folder. The target folder is created if it doesn't exist.
.PARAMETER Force
Use this parameter to overwrite existing files. By default, Expand-Archive doesn't overwrite.
.PARAMETER PassThru
Causes the cmdlet to output a list of the files expanded from the archive.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Expand-Archive { param([String]$LiteralPath, [String]$DestinationPath, [switch]$Force, [switch]$PassThru, [switch]$WhatIf, [switch]$Confirm) }
