import std/compilesettings

## This module allows querying the compiler about diverse configuration settings. See also `compileOption`.
module compilesettings
  ## Can be used to get a string compile-time option.
  proc querySetting*(setting: SingleValueSetting): string
  ## Can be used to get a multi-string compile-time option.
  proc querySettingSeq*(setting: MultipleValueSetting): seq[string]
