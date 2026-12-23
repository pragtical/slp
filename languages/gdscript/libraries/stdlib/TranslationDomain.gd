## A self-contained collection of `Translation` resources.
class TranslationDomain extends RefCounted:

  ## Adds a translation.
  func add_translation(translation: Translation) -> void: pass

  ## Removes all translations.
  func clear() -> void: pass

  ## Returns the `Translation` instances that match `locale` (see `TranslationServer.compare_locales`). If `exact` is `true`, only instances whose locale exactly equals `locale` will be returned.
  func find_translations(locale: String, exact: bool) -> Translation[]: pass

  ## Returns the locale override of the domain. Returns an empty string if locale override is disabled.
  func get_locale_override() -> String: pass

  ## Returns the `Translation` instance that best matches `locale`. Returns `null` if there are no matches.
  func get_translation_object(locale: String) -> Translation: pass

  ## Returns all available `Translation` instances as added by `add_translation`.
  func get_translations() -> Translation[]: pass

  ## Returns `true` if this translation domain contains the given `translation`.
  func has_translation(translation: Translation) -> bool: pass

  ## Returns `true` if there are any `Translation` instances that match `locale` (see `TranslationServer.compare_locales`). If `exact` is `true`, only instances whose locale exactly equals `locale` are considered.
  func has_translation_for_locale(locale: String, exact: bool) -> bool: pass

  ## Returns the pseudolocalized string based on the `message` passed in.
  func pseudolocalize(message: StringName) -> StringName: pass

  ## Removes the given translation.
  func remove_translation(translation: Translation) -> void: pass

  ## Sets the locale override of the domain.
  func set_locale_override(locale: String) -> void: pass

  ## Returns the current locale's translation for the given message and context.
  func translate(message: StringName, context: StringName = &"") -> StringName: pass

  ## Returns the current locale's translation for the given message, plural message and context.
  func translate_plural(message: StringName, message_plural: StringName, n: int, context: StringName = &"") -> StringName: pass

  ## If `true`, translation is enabled. Otherwise, `translate` and `translate_plural` will return the input message unchanged regardless of the current locale.
  var enabled: bool

  ## Replace all characters with their accented variants during pseudolocalization.
  var pseudolocalization_accents_enabled: bool

  ## Double vowels in strings during pseudolocalization to simulate the lengthening of text due to localization.
  var pseudolocalization_double_vowels_enabled: bool

  ## If `true`, enables pseudolocalization for the project. This can be used to spot untranslatable strings or layout issues that may occur once the project is localized to languages that have longer strings than the source language.
  var pseudolocalization_enabled: bool

  ## The expansion ratio to use during pseudolocalization. A value of `0.3` is sufficient for most practical purposes, and will increase the length of each string by 30%.
  var pseudolocalization_expansion_ratio: float

  ## If `true`, emulate bidirectional (right-to-left) text when pseudolocalization is enabled. This can be used to spot issues with RTL layout and UI mirroring that will crop up if the project is localized to RTL languages such as Arabic or Hebrew.
  var pseudolocalization_fake_bidi_enabled: bool

  ## Replace all characters in the string with `*`. Useful for finding non-localizable strings.
  var pseudolocalization_override_enabled: bool

  ## Prefix that will be prepended to the pseudolocalized string.
  var pseudolocalization_prefix: String

  ## Skip placeholders for string formatting like `%s` or `%f` during pseudolocalization. Useful to identify strings which need additional control characters to display correctly.
  var pseudolocalization_skip_placeholders_enabled: bool

  ## Suffix that will be appended to the pseudolocalized string.
  var pseudolocalization_suffix: String
