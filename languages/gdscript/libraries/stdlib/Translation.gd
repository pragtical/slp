## A language translation that maps a collection of strings to their individual translations.
class Translation extends Resource:

  ## Virtual method to override `get_message`.
  func _get_message(src_message: StringName, context: StringName) -> StringName: pass

  ## Virtual method to override `get_plural_message`.
  func _get_plural_message(src_message: StringName, src_plural_message: StringName, n: int, context: StringName) -> StringName: pass

  ## Adds a message if nonexistent, followed by its translation.
  func add_message(src_message: StringName, xlated_message: StringName, context: StringName = &"") -> void: pass

  ## Adds a message involving plural translation if nonexistent, followed by its translation.
  func add_plural_message(src_message: StringName, xlated_messages: PackedStringArray, context: StringName = &"") -> void: pass

  ## Erases a message.
  func erase_message(src_message: StringName, context: StringName = &"") -> void: pass

  ## Returns a message's translation.
  func get_message(src_message: StringName, context: StringName = &"") -> StringName: pass

  ## Returns the number of existing messages.
  func get_message_count() -> int: pass

  ## Returns the keys of all messages, that is, the context and untranslated strings of each message.
  func get_message_list() -> PackedStringArray: pass

  ## Returns a message's translation involving plurals.
  func get_plural_message(src_message: StringName, src_plural_message: StringName, n: int, context: StringName = &"") -> StringName: pass

  ## Returns all the translated strings.
  func get_translated_message_list() -> PackedStringArray: pass

  ## The locale of the translation.
  var locale: String

  ## The plural rules string to enforce. See [url=https://www.gnu.org/software/gettext/manual/html_node/Plural-forms.html]GNU gettext[/url] for examples and more info.
  var plural_rules_override: String
