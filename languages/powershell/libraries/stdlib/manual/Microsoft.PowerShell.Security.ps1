<#
.SYNOPSIS
Converts a secure string to an encrypted standard string.

`ConvertFrom-SecureString [-SecureString] <SecureString> [[-SecureKey] <SecureString>] [<CommonParameters>]`
.PARAMETER SecureString
Specifies the secure string to convert to an encrypted standard string.
.PARAMETER SecureKey
Specifies the encryption key as a secure string. The secure string value is converted to a byte array before being used as the key.
#>
function ConvertFrom-SecureString { param([SecureString]$SecureString, [SecureString]$SecureKey) }

<#
.SYNOPSIS
Converts a secure string to an encrypted standard string.

`ConvertFrom-SecureString [-SecureString] <SecureString> [-AsPlainText] [<CommonParameters>]`
.PARAMETER SecureString
Specifies the secure string to convert to an encrypted standard string.
.PARAMETER AsPlainText
When set, ConvertFrom-SecureString will convert secure strings to the decrypted plaintext string as output.
#>
function ConvertFrom-SecureString { param([SecureString]$SecureString, [switch]$AsPlainText) }

<#
.SYNOPSIS
Converts a secure string to an encrypted standard string.

`ConvertFrom-SecureString [-SecureString] <SecureString> [-Key <Byte[]>] [<CommonParameters>]`
.PARAMETER SecureString
Specifies the secure string to convert to an encrypted standard string.
.PARAMETER Key
Specifies the encryption key as a byte array.
#>
function ConvertFrom-SecureString { param([SecureString]$SecureString, [Byte[]]$Key) }

<#
.SYNOPSIS
Converts plain text or encrypted strings to secure strings.

`ConvertTo-SecureString [-String] <String> [[-SecureKey] <SecureString>] [<CommonParameters>]`
.PARAMETER String
Specifies the string to convert to a secure string.
.PARAMETER SecureKey
Specifies the encryption key used to convert the original secure string into the encrypted standard string. The key must be provided in the format of a secure string. The secure string will be converted to a byte array to be used as the key. Valid secure key lengths are 8, 12 and 16 code points.
#>
function ConvertTo-SecureString { param([String]$String, [SecureString]$SecureKey) }

<#
.SYNOPSIS
Converts plain text or encrypted strings to secure strings.

`ConvertTo-SecureString [-String] <String> [-AsPlainText] [-Force] [<CommonParameters>]`
.PARAMETER String
Specifies the string to convert to a secure string.
.PARAMETER AsPlainText
Specifies a plain text string to convert to a secure string. The secure string cmdlets help protect confidential text. The text is encrypted for privacy and is deleted from computer memory after it is used. If you use this parameter to provide plain text as input, the system cannot protect that input in this manner.
.PARAMETER Force
Beginning in PowerShell 7, The Force parameter is no longer required when using the AsPlainText parameter. While the parameter is not used, it was not removed to provide compatibility with earlier versions of PowerShell.
#>
function ConvertTo-SecureString { param([String]$String, [switch]$AsPlainText, [switch]$Force) }

<#
.SYNOPSIS
Converts plain text or encrypted strings to secure strings.

`ConvertTo-SecureString [-String] <String> [-Key <Byte[]>] [<CommonParameters>]`
.PARAMETER String
Specifies the string to convert to a secure string.
.PARAMETER Key
Specifies the encryption key used to convert the original secure string into the encrypted standard string. Valid key lengths are 16, 24 and 32 bytes.
#>
function ConvertTo-SecureString { param([String]$String, [Byte[]]$Key) }

<#
.SYNOPSIS
Gets the security descriptor for a resource, such as a file or registry key.

`Get-Acl [[-Path] <String[]>] [-Audit] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to a resource. Get-Acl gets the security descriptor of the resource indicated by the path. Wildcards are permitted. If you omit the Path parameter, Get-Acl gets the security descriptor of the current directory.
.PARAMETER Audit
Gets the audit data for the security descriptor from the system access control list (SACL).
.PARAMETER Filter
Specifies a filter in the provider's format or language. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcards, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when getting the objects, rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Gets only the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Omits the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
#>
function Get-Acl { param([String[]]$Path, [switch]$Audit, [String]$Filter, [String[]]$Include, [String[]]$Exclude) }

<#
.SYNOPSIS
Gets the security descriptor for a resource, such as a file or registry key.

`Get-Acl -InputObject <PSObject> [-Audit] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [<CommonParameters>]`
.PARAMETER InputObject
Gets the security descriptor for the specified object. Enter a variable that contains the object or a command that gets the object.
.PARAMETER Audit
Gets the audit data for the security descriptor from the system access control list (SACL).
.PARAMETER Filter
Specifies a filter in the provider's format or language. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcards, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when getting the objects, rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Gets only the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Omits the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
#>
function Get-Acl { param([PSObject]$InputObject, [switch]$Audit, [String]$Filter, [String[]]$Include, [String[]]$Exclude) }

<#
.SYNOPSIS
Gets the security descriptor for a resource, such as a file or registry key.

`Get-Acl [-LiteralPath <String[]>] [-Audit] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to a resource. Unlike Path, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Audit
Gets the audit data for the security descriptor from the system access control list (SACL).
.PARAMETER Filter
Specifies a filter in the provider's format or language. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcards, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when getting the objects, rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Gets only the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Omits the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
#>
function Get-Acl { param([String[]]$LiteralPath, [switch]$Audit, [String]$Filter, [String[]]$Include, [String[]]$Exclude) }

<#
.SYNOPSIS
Gets information about the Authenticode signature for a file.

`Get-AuthenticodeSignature [-FilePath] <String[]> [<CommonParameters>]`
.PARAMETER FilePath
Specifies the path to the file to examine. Wildcards are permitted, but they must lead to a single file. It is not necessary to type FilePath at the command line when you specify a value for this parameter.
#>
function Get-AuthenticodeSignature { param([String[]]$FilePath) }

<#
.SYNOPSIS
Gets information about the Authenticode signature for a file.

`Get-AuthenticodeSignature -LiteralPath <String[]> [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to the file being examined. Unlike FilePath, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes an escape character, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape characters.
#>
function Get-AuthenticodeSignature { param([String[]]$LiteralPath) }

<#
.SYNOPSIS
Gets information about the Authenticode signature for a file.

`Get-AuthenticodeSignature -SourcePathOrExtension <String[]> -Content <Byte[]> [<CommonParameters>]`
.PARAMETER SourcePathOrExtension
Path to the file or file type of the content for which the Authenticode signature is retrieved. This parameter is used with Content where file content is passed as a byte array.
.PARAMETER Content
Contents of a file as a byte array for which the Authenticode signature is retrieved. This parameter must be used with SourcePathOrExtension parameter. Prior to PowerShell 7.4, the contents of the file must be in Unicode (UTF-16LE) format.
#>
function Get-AuthenticodeSignature { param([String[]]$SourcePathOrExtension, [Byte[]]$Content) }

<#
.SYNOPSIS
Gets content that has been encrypted by using the Cryptographic Message Syntax format.

`Get-CmsMessage [-Content] <String> [<CommonParameters>]`
.PARAMETER Content
Specifies an encrypted string, or a variable containing an encrypted string.
#>
function Get-CmsMessage { param([String]$Content) }

<#
.SYNOPSIS
Gets content that has been encrypted by using the Cryptographic Message Syntax format.

`Get-CmsMessage [-Path] <String> [<CommonParameters>]`
.PARAMETER Path
Specifies the path to encrypted content that you want to decrypt.
#>
function Get-CmsMessage { param([String]$Path) }

<#
.SYNOPSIS
Gets content that has been encrypted by using the Cryptographic Message Syntax format.

`Get-CmsMessage [-LiteralPath] <String> [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to encrypted content that you want to get. Unlike Path, the value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcard characters. If the path includes escape characters, enclose each one in single quotation marks. Single quotation marks tell PowerShell not to interpret enclosed characters as escape characters.
#>
function Get-CmsMessage { param([String]$LiteralPath) }

<#
.SYNOPSIS
Gets a credential object based on a user name and password.

`Get-Credential [[-Credential] <PSCredential>] [<CommonParameters>]`
.PARAMETER Credential
Specifies a user name for the credential, such as User01 or Domain01\User01. The parameter name, -Credential, is optional.
#>
function Get-Credential { param([PSCredential]$Credential) }

<#
.SYNOPSIS
Gets a credential object based on a user name and password.

`Get-Credential [-Message <String>] [[-UserName] <String>] [-Title <String>] [<CommonParameters>]`
.PARAMETER Message
Specifies a message that appears in the authentication prompt. This parameter is designed for use in a function or script. You can use the message to explain to the user why you are requesting credentials and how they will be used.
.PARAMETER UserName
Specifies a user name. The authentication prompt requests a password for the user name. By default, the user name is blank and the authentication prompt requests both a user name and password.
.PARAMETER Title
Sets the text of the title line for the authentication prompt in the console.
#>
function Get-Credential { param([String]$Message, [String]$UserName, [String]$Title) }

<#
.SYNOPSIS
Gets the execution policies for the current session.

`Get-ExecutionPolicy [[-Scope] <ExecutionPolicyScope>] [-List] [<CommonParameters>]`
.PARAMETER Scope
Specifies the scope that is affected by an execution policy.
.PARAMETER List
Gets all execution policy values for the session. By default, Get-ExecutionPolicy gets only the effective execution policy.
#>
function Get-ExecutionPolicy { param([ExecutionPolicyScope]$Scope, [switch]$List) }

<#
.SYNOPSIS
Gets information about PFX certificate files on the computer.

`Get-PfxCertificate [-FilePath] <String[]> [-Password <SecureString>] [-NoPromptForPassword] [<CommonParameters>]`
.PARAMETER FilePath
Specifies the full path to the PFX file of the secured file. If you specify a value for this parameter, it is not necessary to type -FilePath at the command line.
.PARAMETER Password
Specifies a password required to access a .pfx certificate file.
.PARAMETER NoPromptForPassword
Suppresses prompting for a password.
#>
function Get-PfxCertificate { param([String[]]$FilePath, [SecureString]$Password, [switch]$NoPromptForPassword) }

<#
.SYNOPSIS
Gets information about PFX certificate files on the computer.

`Get-PfxCertificate -LiteralPath <String[]> [-Password <SecureString>] [-NoPromptForPassword] [<CommonParameters>]`
.PARAMETER LiteralPath
The full path to the PFX file of the secured file. Unlike FilePath, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER Password
Specifies a password required to access a .pfx certificate file.
.PARAMETER NoPromptForPassword
Suppresses prompting for a password.
#>
function Get-PfxCertificate { param([String[]]$LiteralPath, [SecureString]$Password, [switch]$NoPromptForPassword) }

<#
.SYNOPSIS
Creates a Windows catalog file containing cryptographic hashes for files and folders in the specified paths.

`New-FileCatalog [-CatalogVersion <Int32>] [-CatalogFilePath] <String> [[-Path] <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER CatalogVersion
Accepts 1.0 or 2.0 as possible values for specifying the catalog version. 1.0 should be avoided whenever possible because it uses the insecure SHA-1 hash algorithm. Version 2.0 uses the secure SHA-256 algorithm.
.PARAMETER CatalogFilePath
The location and name of the catalog file (.cat) you are creating. If you specify only a folder path, the command creates a file named catalog.cat in that location.
.PARAMETER Path
Accepts a path or array of paths to files or folders that should be included in the catalog file. When you specify a folder, the command enumerates the contents of the folder recursively to include all subfolders and their contents. The catalog file contains relative paths to the files included in the catalog.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function New-FileCatalog { param([Int32]$CatalogVersion, [String]$CatalogFilePath, [String[]]$Path, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Encrypts content by using the Cryptographic Message Syntax format.

`Protect-CmsMessage [-To] <CmsMessageRecipient[]> [-Content] <PSObject> [[-OutFile] <String>] [<CommonParameters>]`
.PARAMETER To
Specifies one or more CMS message recipients, identified in any of the following formats:
.PARAMETER Content
Specifies a PSObject that contains content that you want to encrypt. For example, you can encrypt the content of an event message, and then use the variable containing the message ($Event, in this example) as the value of the Content parameter: $event = Get-WinEvent -ProviderName "PowerShell" -MaxEvents 1. You can also use the Get-Content cmdlet to get the contents of a file, such as a Microsoft Word document, and save the content in a variable that you use as the value of the Content parameter.
.PARAMETER OutFile
Specifies the path and file name of a file to which you want to send the encrypted content.
#>
function Protect-CmsMessage { param([CmsMessageRecipient[]]$To, [PSObject]$Content, [String]$OutFile) }

<#
.SYNOPSIS
Encrypts content by using the Cryptographic Message Syntax format.

`Protect-CmsMessage [-To] <CmsMessageRecipient[]> [-Path] <String> [[-OutFile] <String>] [<CommonParameters>]`
.PARAMETER To
Specifies one or more CMS message recipients, identified in any of the following formats:
.PARAMETER Path
Specifies the path to content that you want to encrypt.
.PARAMETER OutFile
Specifies the path and file name of a file to which you want to send the encrypted content.
#>
function Protect-CmsMessage { param([CmsMessageRecipient[]]$To, [String]$Path, [String]$OutFile) }

<#
.SYNOPSIS
Encrypts content by using the Cryptographic Message Syntax format.

`Protect-CmsMessage [-To] <CmsMessageRecipient[]> [-LiteralPath] <String> [[-OutFile] <String>] [<CommonParameters>]`
.PARAMETER To
Specifies one or more CMS message recipients, identified in any of the following formats:
.PARAMETER LiteralPath
Specifies the path to content that you want to encrypt. Unlike Path, the value of LiteralPath is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER OutFile
Specifies the path and file name of a file to which you want to send the encrypted content.
#>
function Protect-CmsMessage { param([CmsMessageRecipient[]]$To, [String]$LiteralPath, [String]$OutFile) }

<#
.SYNOPSIS
Changes the security descriptor of a specified item, such as a file or a registry key.

`Set-Acl [-Path] <String[]> [-AclObject] <Object> [-ClearCentralAccessPolicy] [-PassThru] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Path
Changes the security descriptor of the specified item. Enter the path to an item, such as a path to a file or registry key. Wildcards are permitted.
.PARAMETER AclObject
Specifies an ACL with the desired property values. Set-Acl changes the ACL of item specified by the Path or InputObject parameter to match the values in the specified security object.
.PARAMETER ClearCentralAccessPolicy
Removes the central access policy from the specified item.
.PARAMETER PassThru
Returns an object that represents the security descriptor that was changed. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter in the provider's format or language. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcards, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when retrieving the objects, rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Changes only the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Omits the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-Acl { param([String[]]$Path, [Object]$AclObject, [switch]$ClearCentralAccessPolicy, [switch]$PassThru, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Changes the security descriptor of a specified item, such as a file or a registry key.

`Set-Acl [-InputObject] <PSObject> [-AclObject] <Object> [-PassThru] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER InputObject
Changes the security descriptor of the specified object. Enter a variable that contains the object or a command that gets the object.
.PARAMETER AclObject
Specifies an ACL with the desired property values. Set-Acl changes the ACL of item specified by the Path or InputObject parameter to match the values in the specified security object.
.PARAMETER PassThru
Returns an object that represents the security descriptor that was changed. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter in the provider's format or language. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcards, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when retrieving the objects, rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Changes only the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Omits the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-Acl { param([PSObject]$InputObject, [Object]$AclObject, [switch]$PassThru, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Changes the security descriptor of a specified item, such as a file or a registry key.

`Set-Acl -LiteralPath <String[]> [-AclObject] <Object> [-ClearCentralAccessPolicy] [-PassThru] [-Filter <String>] [-Include <String[]>] [-Exclude <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER LiteralPath
Changes the security descriptor of the specified item. Unlike Path, the value of the LiteralPath parameter is used exactly as it is typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks ('). Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER AclObject
Specifies an ACL with the desired property values. Set-Acl changes the ACL of item specified by the Path or InputObject parameter to match the values in the specified security object.
.PARAMETER ClearCentralAccessPolicy
Removes the central access policy from the specified item.
.PARAMETER PassThru
Returns an object that represents the security descriptor that was changed. By default, this cmdlet does not generate any output.
.PARAMETER Filter
Specifies a filter in the provider's format or language. The value of this parameter qualifies the Path parameter. The syntax of the filter, including the use of wildcards, depends on the provider. Filters are more efficient than other parameters, because the provider applies them when retrieving the objects, rather than having PowerShell filter the objects after they are retrieved.
.PARAMETER Include
Changes only the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER Exclude
Omits the specified items. The value of this parameter qualifies the Path parameter. Enter a path element or pattern, such as *.txt. Wildcards are permitted.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-Acl { param([String[]]$LiteralPath, [Object]$AclObject, [switch]$ClearCentralAccessPolicy, [switch]$PassThru, [String]$Filter, [String[]]$Include, [String[]]$Exclude, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Adds an Authenticode signature to a PowerShell script or other file.

`Set-AuthenticodeSignature [-Certificate] <X509Certificate2> [-IncludeChain <String>] [-TimestampServer <String>] [-HashAlgorithm <String>] [-Force] [-FilePath] <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Certificate
Specifies the certificate that will be used to sign the script or file. Enter a variable that stores an object representing the certificate or an expression that gets the certificate.
.PARAMETER IncludeChain
Determines which certificates in the certificate trust chain are included in the digital signature. NotRoot is the default.
.PARAMETER TimestampServer
Uses the specified time stamp server to add a time stamp to the signature. Type the URL of the time stamp server as a string. The URL must start with http://.
.PARAMETER HashAlgorithm
Specifies the hashing algorithm that Windows uses to compute the digital signature for the file.
.PARAMETER Force
Allows the cmdlet to append a signature to a read-only file. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER FilePath
Specifies the path to a file that's being signed.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-AuthenticodeSignature { param([X509Certificate2]$Certificate, [String]$IncludeChain, [String]$TimestampServer, [String]$HashAlgorithm, [switch]$Force, [String[]]$FilePath, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Adds an Authenticode signature to a PowerShell script or other file.

`Set-AuthenticodeSignature [-Certificate] <X509Certificate2> [-IncludeChain <String>] [-TimestampServer <String>] [-HashAlgorithm <String>] [-Force] -LiteralPath <String[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Certificate
Specifies the certificate that will be used to sign the script or file. Enter a variable that stores an object representing the certificate or an expression that gets the certificate.
.PARAMETER IncludeChain
Determines which certificates in the certificate trust chain are included in the digital signature. NotRoot is the default.
.PARAMETER TimestampServer
Uses the specified time stamp server to add a time stamp to the signature. Type the URL of the time stamp server as a string. The URL must start with http://.
.PARAMETER HashAlgorithm
Specifies the hashing algorithm that Windows uses to compute the digital signature for the file.
.PARAMETER Force
Allows the cmdlet to append a signature to a read-only file. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER LiteralPath
Specifies the path to a file that's being signed. Unlike FilePath, the value of the LiteralPath parameter is used exactly as it's typed. No characters are interpreted as wildcards. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-AuthenticodeSignature { param([X509Certificate2]$Certificate, [String]$IncludeChain, [String]$TimestampServer, [String]$HashAlgorithm, [switch]$Force, [String[]]$LiteralPath, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Adds an Authenticode signature to a PowerShell script or other file.

`Set-AuthenticodeSignature [-Certificate] <X509Certificate2> [-IncludeChain <String>] [-TimestampServer <String>] [-HashAlgorithm <String>] [-Force] -SourcePathOrExtension <String[]> -Content <Byte[]> [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Certificate
Specifies the certificate that will be used to sign the script or file. Enter a variable that stores an object representing the certificate or an expression that gets the certificate.
.PARAMETER IncludeChain
Determines which certificates in the certificate trust chain are included in the digital signature. NotRoot is the default.
.PARAMETER TimestampServer
Uses the specified time stamp server to add a time stamp to the signature. Type the URL of the time stamp server as a string. The URL must start with http://.
.PARAMETER HashAlgorithm
Specifies the hashing algorithm that Windows uses to compute the digital signature for the file.
.PARAMETER Force
Allows the cmdlet to append a signature to a read-only file. Even using the Force parameter, the cmdlet can't override security restrictions.
.PARAMETER SourcePathOrExtension
This parameter appears in the syntax listing because it's defined in the base class that Set-AuthenticodeSignature is derived from. However, support for this parameter isn't implemented in Set-AuthenticodeSignature.
.PARAMETER Content
This parameter appears in the syntax listing because it's defined in the base class that Set-AuthenticodeSignature is derived from. However, support for this parameter isn't implemented in Set-AuthenticodeSignature.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet isn't run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-AuthenticodeSignature { param([X509Certificate2]$Certificate, [String]$IncludeChain, [String]$TimestampServer, [String]$HashAlgorithm, [switch]$Force, [String[]]$SourcePathOrExtension, [Byte[]]$Content, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Sets the PowerShell execution policies for Windows computers.

`Set-ExecutionPolicy [-ExecutionPolicy] <ExecutionPolicy> [[-Scope] <ExecutionPolicyScope>] [-Force] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER ExecutionPolicy
Specifies the execution policy. If there are no Group Policies and each scope's execution policy is set to Undefined, then Restricted becomes the effective policy for all users.
.PARAMETER Scope
Specifies the scope that is affected by an execution policy. The default scope is LocalMachine.
.PARAMETER Force
Suppresses all the confirmation prompts. Use caution with this parameter to avoid unexpected results.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Set-ExecutionPolicy { param([ExecutionPolicy]$ExecutionPolicy, [ExecutionPolicyScope]$Scope, [switch]$Force, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Test-FileCatalog validates whether the hashes contained in a catalog file (.cat) matches the hashes of the actual files in order to validate their authenticity.

`Test-FileCatalog [-Detailed] [-FilesToSkip <String[]>] [-CatalogFilePath] <String> [[-Path] <String[]>] [-WhatIf] [-Confirm] [<CommonParameters>]`
.PARAMETER Detailed
Returns more information a more detailed CatalogInformation object that contains the files tested, their expected/actual hashes, and an Authenticode signature of the catalog file if it's signed.
.PARAMETER FilesToSkip
An array of paths that should not be tested as part of the validation.
.PARAMETER CatalogFilePath
A path to a catalog file (.cat) that contains the hashes to be used for validation.
.PARAMETER Path
A folder or array of files that should be validated against the catalog file.
.PARAMETER WhatIf
Shows what would happen if the cmdlet runs. The cmdlet is not run.
.PARAMETER Confirm
Prompts you for confirmation before running the cmdlet.
#>
function Test-FileCatalog { param([switch]$Detailed, [String[]]$FilesToSkip, [String]$CatalogFilePath, [String[]]$Path, [switch]$WhatIf, [switch]$Confirm) }

<#
.SYNOPSIS
Decrypts content that has been encrypted by using the Cryptographic Message Syntax format.

`Unprotect-CmsMessage [-EventLogRecord] <EventLogRecord> [[-To] <CmsMessageRecipient[]>] [-IncludeContext] [<CommonParameters>]`
.PARAMETER EventLogRecord
Specifies an event log record that contains a CMS encrypted message.
.PARAMETER To
Specifies one or more CMS message recipients, identified in any of the following formats:
.PARAMETER IncludeContext
Determines whether to include the decrypted content in its original context, rather than output the decrypted content only.
#>
function Unprotect-CmsMessage { param([EventLogRecord]$EventLogRecord, [CmsMessageRecipient[]]$To, [switch]$IncludeContext) }

<#
.SYNOPSIS
Decrypts content that has been encrypted by using the Cryptographic Message Syntax format.

`Unprotect-CmsMessage [-Content] <string> [[-To] <CmsMessageRecipient[]>] [-IncludeContext] [<CommonParameters>]`
.PARAMETER Content
Specifies an encrypted string, or a variable containing an encrypted string.
.PARAMETER To
Specifies one or more CMS message recipients, identified in any of the following formats:
.PARAMETER IncludeContext
Determines whether to include the decrypted content in its original context, rather than output the decrypted content only.
#>
function Unprotect-CmsMessage { param([string]$Content, [CmsMessageRecipient[]]$To, [switch]$IncludeContext) }

<#
.SYNOPSIS
Decrypts content that has been encrypted by using the Cryptographic Message Syntax format.

`Unprotect-CmsMessage [-Path] <string> [[-To] <CmsMessageRecipient[]>] [-IncludeContext] [<CommonParameters>]`
.PARAMETER Path
Specifies the path to encrypted content that you want to decrypt.
.PARAMETER To
Specifies one or more CMS message recipients, identified in any of the following formats:
.PARAMETER IncludeContext
Determines whether to include the decrypted content in its original context, rather than output the decrypted content only.
#>
function Unprotect-CmsMessage { param([string]$Path, [CmsMessageRecipient[]]$To, [switch]$IncludeContext) }

<#
.SYNOPSIS
Decrypts content that has been encrypted by using the Cryptographic Message Syntax format.

`Unprotect-CmsMessage [-LiteralPath] <string> [[-To] <CmsMessageRecipient[]>] [-IncludeContext] [<CommonParameters>]`
.PARAMETER LiteralPath
Specifies the path to encrypted content that you want to decrypt. Unlike Path, the value of LiteralPath is used exactly as it's typed. No characters are interpreted as wildcard characters. If the path includes escape characters, enclose it in single quotation marks. Single quotation marks tell PowerShell not to interpret any characters as escape sequences.
.PARAMETER To
Specifies one or more CMS message recipients, identified in any of the following formats:
.PARAMETER IncludeContext
Determines whether to include the decrypted content in its original context, rather than output the decrypted content only.
#>
function Unprotect-CmsMessage { param([string]$LiteralPath, [CmsMessageRecipient[]]$To, [switch]$IncludeContext) }
