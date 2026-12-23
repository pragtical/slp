import "core:text/i18n"


// A flexible and easy way to add translations/internationalization (`i18n`) to applications.
package i18n

  // - destroy(), to clean up the currently active catalog catalog i18n.ACTIVE - destroy(catalog), to clean up a specific catalog.
  destroy :: proc(catalog: ^Translation = ACTIVE, allocator := context.allocator)

  // Returns the first translation string for the passed `key` in a specific section or context. It is also aliases with `get()`.
  get_by_section :: proc(section, key: string, catalog: ^Translation = ACTIVE) -> (value: string)

  // Returns the translation string for the passed `key` in a specific plural form (if present in the catalogue) in a specific section or context. It is also aliases with `get_n()`.
  get_by_section_with_quantity :: proc(section, key: string, quantity: int, catalog: ^Translation = ACTIVE) -> (value: string)

  // Two ways to use: - get_by_slot(key, slot), which returns the requested plural from the active catalog, or - get_by_slot(key, slot, catalog) to grab text from a specific one.
  get_by_slot_by_section :: proc(section, key: string, slot: int, catalog: ^Translation = ACTIVE) -> (value: string)

  // Two ways to use: - get_by_slot(key, slot), which returns the requested plural from the active catalogue, or - get_by_slot(key, slot, catalog) to grab text from a specific loaded catalogue.
  get_by_slot_single_section :: proc(key: string, slot: int, catalog: ^Translation = ACTIVE) -> (value: string)

  // Returns the first translation string for the passed `key`. It is also aliased with `get()`.
  get_single_section :: proc(key: string, catalog: ^Translation = ACTIVE) -> (value: string)

  // Returns the translation string for the passed `key` in a specific plural form (if present in the catalogue). It is also aliased with `get_n()`.
  get_single_section_with_quantity :: proc(key: string, quantity: int, catalog: ^Translation = ACTIVE) -> (value: string)
  // Consume mo file from the `text.i18n` input. Check the parse error before using the result. The allocator determines the lifetime of the returned storage.
  parse_mo_file :: proc(filename: string, options := DEFAULT_PARSE_OPTIONS, pluralizer: proc(int) -> int = nil, allocator := context.allocator) -> (translation: ^Translation, err: Error)
  // Consume mo from bytes from the `text.i18n` input. Check the parse error before using the result. The allocator determines the lifetime of the returned storage.
  parse_mo_from_bytes :: proc(data: []byte, options := DEFAULT_PARSE_OPTIONS, pluralizer: proc(int) -> int = nil, allocator := context.allocator) -> (translation: ^Translation, err: Error)
  // Consume qt linguist file from the `text.i18n` input. Check the parse error before using the result. The allocator determines the lifetime of the returned storage.
  parse_qt_linguist_file :: proc(filename: string, options := DEFAULT_PARSE_OPTIONS, pluralizer: proc(int) -> int = nil, allocator := context.allocator) -> (translation: ^Translation, err: Error)
  // Consume qt linguist from bytes from the `text.i18n` input. Check the parse error before using the result. The allocator determines the lifetime of the returned storage.
  parse_qt_linguist_from_bytes :: proc(data: []byte, options := DEFAULT_PARSE_OPTIONS, pluralizer: proc(int) -> int = nil, allocator := context.allocator) -> (translation: ^Translation, err: Error)
