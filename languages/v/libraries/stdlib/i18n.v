// `i18n` loads translations from a directory and looks them up by language and key.
module i18n
  // Default translations dir in `i18n`, defined as `'translations'`.
  pub const default_translations_dir

  // MissingKeyBehavior controls an Option lookup when no non-empty translation is available.
  pub enum MissingKeyBehavior

  // currency formats an amount in the given ISO currency code with that
  // currency's usual decimals: USD/EUR/GBP 2, JPY 0. Placement follows the
  // locale: '$1,234.50' (en), '1.234,50 €' (de). Unknown codes fall back to
  // the code itself with 2 decimals.
  pub fn (s Formatter) currency(x f64, code string) string

  // date formats a calendar date without time: 2024-03-05 -> '03/05/2024' (en),
  // '05.03.2024' (de), '05/03/2024' (fr).
  pub fn (s Formatter) date(t time.Time) string

  // number formats a float with decimals fractional digits and locale grouping
  // and decimal separator: 1234567.891 -> '1,234,567.89' (en, 2 decimals).
  // Rounding is half away from zero on the shortest decimal representation.
  // NaN and infinities pass through without grouping.
  pub fn (s Formatter) number(x f64, decimals int) string

  // number_int formats an integer with locale grouping: 1234567 -> '1,234,567'
  // (en), '1.234.567' (de), '1 234 567' (fr).
  pub fn (s Formatter) number_int(x T) string

  // percent formats a ratio: 0.123 -> '12.3%' (en), '12,3 %' (de/fr).
  pub fn (s Formatter) percent(x f64) string

  // compare_collated compares Latin strings with ASCII case and selected Latin
  // accent folding (ä sorts with a), ignoring U+0300..U+036F combining marks.
  // Original byte order breaks ties; this is not full Unicode locale collation.
  pub fn compare_collated(a string, b string) int

  // load_tr_map loads all .tr files from the default translations directory.
  pub fn load_tr_map() map[string]map[string]string

  // load_tr_map_from_dir loads all .tr and .json files from dir into a
  // lang -> key -> text map. A `.tr` entry wins when the same key is defined by both
  // formats, since `.tr` is the primary format.
  pub fn load_tr_map_from_dir(dir string) map[string]map[string]string

  // load_tr_map_from_embedded builds translations from files embedded in the program
  // with `$embed_file`, so it does not depend on a translations directory being
  // installed next to the executable:
  //
  // ```v ignore
  // const translations = i18n.load_tr_map_from_embedded('translations', [
  // 	$embed_file('translations/en.tr'),
  // 	$embed_file('translations/zh/dashboard.json'),
  // ])
  // ```
  //
  // dir is the translations directory, spelled the way the embedded paths spell it.
  // A file's path inside it decides its language and key prefix, as it does for
  // load_tr_map_from_dir. A file outside dir is read as if it were directly in it.
  //
  // Only a `-prod` build (or `-os cross` C output) puts the files' contents into the
  // executable. A development build keeps just their paths, to keep rebuilds cheap,
  // and reads the files from those paths when the translations are loaded. It works
  // where it was built, but panics where the files are missing, so build anything you
  // ship to other machines with `-prod`.
  pub fn load_tr_map_from_embedded(dir string, files []embed_file.EmbedFileData) map[string]map[string]string

  // load_tr_map_from_files builds translations from file contents instead of reading
  // them from disk. files maps each file's path inside the translations directory
  // (`en.tr`, `en.json`, `zh/dashboard.json`) to its text, and is read exactly as
  // load_tr_map_from_dir reads the same files from a directory. A path may use either
  // `/` or `\` between its parts, so one built with `os.join_path` works everywhere, and
  // its `.` and `..` parts are resolved before the language is taken from it.
  pub fn load_tr_map_from_files(files map[string]string) map[string]map[string]string

  // new_formatter creates a Formatter for a BCP-47-ish tag. Supported tags:
  // 'en', 'en-US', 'de', 'de-DE', 'fr', 'fr-FR'. Anything else is an error.
  pub fn new_formatter(tag string) !Formatter

  // sort_collated sorts strings in place using compare_collated.
  pub fn sort_collated(mut arr []string)

  // tr returns the translation for key from the default translations directory.
  pub fn tr(lang string, key string) string

  // tr_from_map returns the translation for key from translations.
  pub fn tr_from_map(translations map[string]map[string]string, lang string, key string) string

  // tr_from_map_opt returns a non-empty translation, checking the default language next.
  // Missing translations return none unless config selects the key or an empty string.
  pub fn tr_from_map_opt(translations map[string]map[string]string, lang string, key string, config LookupConfig) ?string

  // tr_opt returns a translation from the default directory, or none when it is missing.
  pub fn tr_opt(lang string, key string, config LookupConfig) ?string

  // tr_plural returns the pluralized translation for key from the default translations directory.
  pub fn tr_plural(lang string, key string, amount int) string

  // tr_plural_from_map returns the pluralized translation for key from translations.
  pub fn tr_plural_from_map(translations map[string]map[string]string, lang string, key string, amount int) string

  // tr_plural_from_map_opt returns a pluralized translation, with the same fallback
  // and missing-key policy as tr_from_map_opt.
  pub fn tr_plural_from_map_opt(translations map[string]map[string]string, lang string, key string, amount int, config LookupConfig) ?string

  // tr_plural_opt returns a pluralized translation from the default directory, or none.
  pub fn tr_plural_opt(lang string, key string, amount int, config LookupConfig) ?string

  // Formatter formats numbers, currency, percentages and dates for one locale,
  // and sorts strings in locale-insensitive collation order. It covers the
  // formatting half of Swift Foundation / java.text; message translation stays
  // in the tr_* functions.
  pub struct Formatter {
  }

  // LookupConfig configures Option lookups without changing the legacy string APIs.
  pub struct LookupConfig {
  pub:
    // Set default language when constructing `LookupConfig`. Example initializer: `default_language: 'en'`.
    default_language string
    // Set missing key behavior when constructing `LookupConfig`. Pass to `i18n.tr_from_map_opt()` and `i18n.tr_opt()`.
    missing_key_behavior MissingKeyBehavior
  }
