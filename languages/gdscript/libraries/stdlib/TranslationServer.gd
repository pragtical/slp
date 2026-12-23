## The server responsible for language translations.
class TranslationServer extends Object:

  ## Adds a translation to the main translation domain.
  func add_translation(translation: Translation) -> void: pass

  ## Removes all translations from the main translation domain.
  func clear() -> void: pass

  ## Compares two locales and returns a similarity score between `0` (no match) and `10` (full match).
  func compare_locales(locale_a: String, locale_b: String) -> int: pass

  ## Returns the `Translation` instances in the main translation domain that match `locale` (see `compare_locales`). If `exact` is `true`, only instances whose locale exactly equals `locale` will be returned.
  func find_translations(locale: String, exact: bool) -> Translation[]: pass

  ## Converts a number from Western Arabic (0..9) to the numeral system used in the given `locale`.
  func format_number(number: String, locale: String) -> String: pass

  ## Returns an array of known country codes.
  func get_all_countries() -> PackedStringArray: pass

  ## Returns array of known language codes.
  func get_all_languages() -> PackedStringArray: pass

  ## Returns an array of known script codes.
  func get_all_scripts() -> PackedStringArray: pass

  ## Returns a readable country name for the `country` code.
  func get_country_name(country: String) -> String: pass

  ## Returns a readable language name for the `language` code.
  func get_language_name(language: String) -> String: pass

  ## Returns an array of all loaded locales of the project.
  func get_loaded_locales() -> PackedStringArray: pass

  ## Returns the current locale of the project.
  func get_locale() -> String: pass

  ## Returns a locale's language and its variant (e.g. `"en_US"` would return `"English (United States)"`).
  func get_locale_name(locale: String) -> String: pass

  ## Returns the translation domain with the specified name. An empty translation domain will be created and added if it does not exist.
  func get_or_add_domain(domain: StringName) -> TranslationDomain: pass

  ## Returns the percent sign used in the given `locale`.
  func get_percent_sign(locale: String) -> String: pass

  ## Returns the default plural rules for the `locale`.
  func get_plural_rules(locale: String) -> String: pass

  ## Returns a readable script name for the `script` code.
  func get_script_name(script: String) -> String: pass

  ## Returns the current locale of the editor.
  func get_tool_locale() -> String: pass

  ## Returns the `Translation` instance that best matches `locale` in the main translation domain. Returns `null` if there are no matches.
  func get_translation_object(locale: String) -> Translation: pass

  ## Returns all available `Translation` instances in the main translation domain as added by `add_translation`.
  func get_translations() -> Translation[]: pass

  ## Returns `true` if a translation domain with the specified name exists.
  func has_domain(domain: StringName) -> bool: pass

  ## Returns `true` if the main translation domain contains the given `translation`.
  func has_translation(translation: Translation) -> bool: pass

  ## Returns `true` if there are any `Translation` instances in the main translation domain that match `locale` (see `compare_locales`). If `exact` is `true`, only instances whose locale exactly equals `locale` are considered.
  func has_translation_for_locale(locale: String, exact: bool) -> bool: pass

  ## Converts `number` from the numeral system used in the given `locale` to Western Arabic (0..9).
  func parse_number(number: String, locale: String) -> String: pass

  ## Returns the pseudolocalized string based on the `message` passed in.
  func pseudolocalize(message: StringName) -> StringName: pass

  ## Reparses the pseudolocalization options and reloads the translation for the main translation domain.
  func reload_pseudolocalization() -> void: pass

  ## Removes the translation domain with the specified name.
  func remove_domain(domain: StringName) -> void: pass

  ## Removes the given translation from the main translation domain.
  func remove_translation(translation: Translation) -> void: pass

  ## Sets the locale of the project. The `locale` string will be standardized to match known locales (e.g. `en-US` would be matched to `en_US`).
  func set_locale(locale: String) -> void: pass

  ## Returns a `locale` string standardized to match known locales (e.g. `en-US` would be matched to `en_US`). If `add_defaults` is `true`, the locale may have a default script or country added.
  func standardize_locale(locale: String, add_defaults: bool = false) -> String: pass

  ## Returns the current locale's translation for the given message and context.
  func translate(message: StringName, context: StringName = &"") -> StringName: pass

  ## Returns the current locale's translation for the given message, plural message and context.
  func translate_plural(message: StringName, plural_message: StringName, n: int, context: StringName = &"") -> StringName: pass

  ## If `true`, enables the use of pseudolocalization on the main translation domain. See [member ProjectSettings.internationalization/pseudolocalization/use_pseudolocalization] for details.
  var pseudolocalization_enabled: bool
