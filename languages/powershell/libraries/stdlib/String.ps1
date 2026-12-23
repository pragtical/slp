<#
.SYNOPSIS
Immutable text. Use string methods for literal matching or PowerShell operators for pattern matching.
#>
class String {

  <#
  .SYNOPSIS
  Count UTF-16 code units in the string.
  #>
  [Int32] $Length

  <#
  .SYNOPSIS
  Test whether the specified value occurs in the receiver.
  #>
  [Boolean] Contains(String value) {}

  <#
  .SYNOPSIS
  Separate text into parts at matching delimiters.
  #>
  [String[]] Split(Char[] separator) {}

  <#
  .SYNOPSIS
  Remove leading and trailing whitespace.
  #>
  [String] Trim() {}

  <#
  .SYNOPSIS
  Convert letters to uppercase.
  #>
  [String] ToUpper() {}

  <#
  .SYNOPSIS
  Convert letters to lowercase.
  #>
  [String] ToLower() {}

  <#
  .SYNOPSIS
  Extract a range of text using the supplied indices.
  #>
  [String] Substring(Int32 startIndex, Int32 length) {}
}
