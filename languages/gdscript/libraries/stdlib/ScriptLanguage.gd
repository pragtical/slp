## Script language implementation. Its engine interface includes `SCRIPT_NAME_CASING_AUTO`, `SCRIPT_NAME_CASING_PASCAL_CASE`, `SCRIPT_NAME_CASING_SNAKE_CASE` and `SCRIPT_NAME_CASING_KEBAB_CASE`.
class ScriptLanguage extends Object:

  ## Used by [member ProjectSettings.editor/naming/script_name_casing] to set the default script name casing to the script language's preferred casing.
  const SCRIPT_NAME_CASING_AUTO = 0

  ## Used by [member ProjectSettings.editor/naming/script_name_casing] to set the default script name casing to `PascalCase`.
  const SCRIPT_NAME_CASING_PASCAL_CASE = 1

  ## Used by [member ProjectSettings.editor/naming/script_name_casing] to set the default script name casing to `snake_case`.
  const SCRIPT_NAME_CASING_SNAKE_CASE = 2

  ## Used by [member ProjectSettings.editor/naming/script_name_casing] to set the default script name casing to `kebab-case`.
  const SCRIPT_NAME_CASING_KEBAB_CASE = 3

  ## Used by [member ProjectSettings.editor/naming/script_name_casing] to set the default script name casing to `camelCase`.
  const SCRIPT_NAME_CASING_CAMEL_CASE = 4
