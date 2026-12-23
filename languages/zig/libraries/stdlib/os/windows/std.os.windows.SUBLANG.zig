const std = @import("std");

/// Access `std.os.windows.SUBLANG` after `const std = @import("std");`.
pub const SUBLANG = struct {

  /// Use `std.os.windows.SUBLANG.NEUTRAL` from `std.os.windows.SUBLANG`. Defined as `0x00`.
  pub const NEUTRAL = 0x00;

  /// Use `std.os.windows.SUBLANG.DEFAULT` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const DEFAULT = 0x01;

  /// Use `std.os.windows.SUBLANG.SYS_DEFAULT` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const SYS_DEFAULT = 0x02;

  /// Use `std.os.windows.SUBLANG.CUSTOM_DEFAULT` from `std.os.windows.SUBLANG`. Defined as `0x03`.
  pub const CUSTOM_DEFAULT = 0x03;

  /// Use `std.os.windows.SUBLANG.CUSTOM_UNSPECIFIED` from `std.os.windows.SUBLANG`. Defined as `0x04`.
  pub const CUSTOM_UNSPECIFIED = 0x04;

  /// Use `std.os.windows.SUBLANG.UI_CUSTOM_DEFAULT` from `std.os.windows.SUBLANG`. Defined as `0x05`.
  pub const UI_CUSTOM_DEFAULT = 0x05;

  /// Use `std.os.windows.SUBLANG.AFRIKAANS_SOUTH_AFRICA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const AFRIKAANS_SOUTH_AFRICA = 0x01;

  /// Use `std.os.windows.SUBLANG.ALBANIAN_ALBANIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ALBANIAN_ALBANIA = 0x01;

  /// Use `std.os.windows.SUBLANG.ALSATIAN_FRANCE` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ALSATIAN_FRANCE = 0x01;

  /// Use `std.os.windows.SUBLANG.AMHARIC_ETHIOPIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const AMHARIC_ETHIOPIA = 0x01;

  /// Use `std.os.windows.SUBLANG.ARABIC_SAUDI_ARABIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ARABIC_SAUDI_ARABIA = 0x01;

  /// Use `std.os.windows.SUBLANG.ARABIC_IRAQ` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const ARABIC_IRAQ = 0x02;

  /// Use `std.os.windows.SUBLANG.ARABIC_EGYPT` from `std.os.windows.SUBLANG`. Defined as `0x03`.
  pub const ARABIC_EGYPT = 0x03;

  /// Use `std.os.windows.SUBLANG.ARABIC_LIBYA` from `std.os.windows.SUBLANG`. Defined as `0x04`.
  pub const ARABIC_LIBYA = 0x04;

  /// Use `std.os.windows.SUBLANG.ARABIC_ALGERIA` from `std.os.windows.SUBLANG`. Defined as `0x05`.
  pub const ARABIC_ALGERIA = 0x05;

  /// Use `std.os.windows.SUBLANG.ARABIC_MOROCCO` from `std.os.windows.SUBLANG`. Defined as `0x06`.
  pub const ARABIC_MOROCCO = 0x06;

  /// Use `std.os.windows.SUBLANG.ARABIC_TUNISIA` from `std.os.windows.SUBLANG`. Defined as `0x07`.
  pub const ARABIC_TUNISIA = 0x07;

  /// Use `std.os.windows.SUBLANG.ARABIC_OMAN` from `std.os.windows.SUBLANG`. Defined as `0x08`.
  pub const ARABIC_OMAN = 0x08;

  /// Use `std.os.windows.SUBLANG.ARABIC_YEMEN` from `std.os.windows.SUBLANG`. Defined as `0x09`.
  pub const ARABIC_YEMEN = 0x09;

  /// Use `std.os.windows.SUBLANG.ARABIC_SYRIA` from `std.os.windows.SUBLANG`. Defined as `0x0a`.
  pub const ARABIC_SYRIA = 0x0a;

  /// Use `std.os.windows.SUBLANG.ARABIC_JORDAN` from `std.os.windows.SUBLANG`. Defined as `0x0b`.
  pub const ARABIC_JORDAN = 0x0b;

  /// Use `std.os.windows.SUBLANG.ARABIC_LEBANON` from `std.os.windows.SUBLANG`. Defined as `0x0c`.
  pub const ARABIC_LEBANON = 0x0c;

  /// Use `std.os.windows.SUBLANG.ARABIC_KUWAIT` from `std.os.windows.SUBLANG`. Defined as `0x0d`.
  pub const ARABIC_KUWAIT = 0x0d;

  /// Use `std.os.windows.SUBLANG.ARABIC_UAE` from `std.os.windows.SUBLANG`. Defined as `0x0e`.
  pub const ARABIC_UAE = 0x0e;

  /// Use `std.os.windows.SUBLANG.ARABIC_BAHRAIN` from `std.os.windows.SUBLANG`. Defined as `0x0f`.
  pub const ARABIC_BAHRAIN = 0x0f;

  /// Use `std.os.windows.SUBLANG.ARABIC_QATAR` from `std.os.windows.SUBLANG`. Defined as `0x10`.
  pub const ARABIC_QATAR = 0x10;

  /// Use `std.os.windows.SUBLANG.ARMENIAN_ARMENIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ARMENIAN_ARMENIA = 0x01;

  /// Use `std.os.windows.SUBLANG.ASSAMESE_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ASSAMESE_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.AZERI_LATIN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const AZERI_LATIN = 0x01;

  /// Use `std.os.windows.SUBLANG.AZERI_CYRILLIC` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const AZERI_CYRILLIC = 0x02;

  /// Use `std.os.windows.SUBLANG.AZERBAIJANI_AZERBAIJAN_LATIN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const AZERBAIJANI_AZERBAIJAN_LATIN = 0x01;

  /// Use `std.os.windows.SUBLANG.AZERBAIJANI_AZERBAIJAN_CYRILLIC` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const AZERBAIJANI_AZERBAIJAN_CYRILLIC = 0x02;

  /// Use `std.os.windows.SUBLANG.BANGLA_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const BANGLA_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.BANGLA_BANGLADESH` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const BANGLA_BANGLADESH = 0x02;

  /// Use `std.os.windows.SUBLANG.BASHKIR_RUSSIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const BASHKIR_RUSSIA = 0x01;

  /// Use `std.os.windows.SUBLANG.BASQUE_BASQUE` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const BASQUE_BASQUE = 0x01;

  /// Use `std.os.windows.SUBLANG.BELARUSIAN_BELARUS` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const BELARUSIAN_BELARUS = 0x01;

  /// Use `std.os.windows.SUBLANG.BENGALI_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const BENGALI_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.BENGALI_BANGLADESH` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const BENGALI_BANGLADESH = 0x02;

  /// Use `std.os.windows.SUBLANG.BOSNIAN_BOSNIA_HERZEGOVINA_LATIN` from `std.os.windows.SUBLANG`. Defined as `0x05`.
  pub const BOSNIAN_BOSNIA_HERZEGOVINA_LATIN = 0x05;

  /// Use `std.os.windows.SUBLANG.BOSNIAN_BOSNIA_HERZEGOVINA_CYRILLIC` from `std.os.windows.SUBLANG`. Defined as `0x08`.
  pub const BOSNIAN_BOSNIA_HERZEGOVINA_CYRILLIC = 0x08;

  /// Use `std.os.windows.SUBLANG.BRETON_FRANCE` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const BRETON_FRANCE = 0x01;

  /// Use `std.os.windows.SUBLANG.BULGARIAN_BULGARIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const BULGARIAN_BULGARIA = 0x01;

  /// Use `std.os.windows.SUBLANG.CATALAN_CATALAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const CATALAN_CATALAN = 0x01;

  /// Use `std.os.windows.SUBLANG.CENTRAL_KURDISH_IRAQ` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const CENTRAL_KURDISH_IRAQ = 0x01;

  /// Use `std.os.windows.SUBLANG.CHEROKEE_CHEROKEE` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const CHEROKEE_CHEROKEE = 0x01;

  /// Use `std.os.windows.SUBLANG.CHINESE_TRADITIONAL` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const CHINESE_TRADITIONAL = 0x01;

  /// Use `std.os.windows.SUBLANG.CHINESE_SIMPLIFIED` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const CHINESE_SIMPLIFIED = 0x02;

  /// Use `std.os.windows.SUBLANG.CHINESE_HONGKONG` from `std.os.windows.SUBLANG`. Defined as `0x03`.
  pub const CHINESE_HONGKONG = 0x03;

  /// Use `std.os.windows.SUBLANG.CHINESE_SINGAPORE` from `std.os.windows.SUBLANG`. Defined as `0x04`.
  pub const CHINESE_SINGAPORE = 0x04;

  /// Use `std.os.windows.SUBLANG.CHINESE_MACAU` from `std.os.windows.SUBLANG`. Defined as `0x05`.
  pub const CHINESE_MACAU = 0x05;

  /// Use `std.os.windows.SUBLANG.CORSICAN_FRANCE` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const CORSICAN_FRANCE = 0x01;

  /// Use `std.os.windows.SUBLANG.CZECH_CZECH_REPUBLIC` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const CZECH_CZECH_REPUBLIC = 0x01;

  /// Use `std.os.windows.SUBLANG.CROATIAN_CROATIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const CROATIAN_CROATIA = 0x01;

  /// Use `std.os.windows.SUBLANG.CROATIAN_BOSNIA_HERZEGOVINA_LATIN` from `std.os.windows.SUBLANG`. Defined as `0x04`.
  pub const CROATIAN_BOSNIA_HERZEGOVINA_LATIN = 0x04;

  /// Use `std.os.windows.SUBLANG.DANISH_DENMARK` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const DANISH_DENMARK = 0x01;

  /// Use `std.os.windows.SUBLANG.DARI_AFGHANISTAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const DARI_AFGHANISTAN = 0x01;

  /// Use `std.os.windows.SUBLANG.DIVEHI_MALDIVES` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const DIVEHI_MALDIVES = 0x01;

  /// Use `std.os.windows.SUBLANG.DUTCH` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const DUTCH = 0x01;

  /// Use `std.os.windows.SUBLANG.DUTCH_BELGIAN` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const DUTCH_BELGIAN = 0x02;

  /// Use `std.os.windows.SUBLANG.ENGLISH_US` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ENGLISH_US = 0x01;

  /// Use `std.os.windows.SUBLANG.ENGLISH_UK` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const ENGLISH_UK = 0x02;

  /// Use `std.os.windows.SUBLANG.ENGLISH_AUS` from `std.os.windows.SUBLANG`. Defined as `0x03`.
  pub const ENGLISH_AUS = 0x03;

  /// Use `std.os.windows.SUBLANG.ENGLISH_CAN` from `std.os.windows.SUBLANG`. Defined as `0x04`.
  pub const ENGLISH_CAN = 0x04;

  /// Use `std.os.windows.SUBLANG.ENGLISH_NZ` from `std.os.windows.SUBLANG`. Defined as `0x05`.
  pub const ENGLISH_NZ = 0x05;

  /// Use `std.os.windows.SUBLANG.ENGLISH_EIRE` from `std.os.windows.SUBLANG`. Defined as `0x06`.
  pub const ENGLISH_EIRE = 0x06;

  /// Use `std.os.windows.SUBLANG.ENGLISH_SOUTH_AFRICA` from `std.os.windows.SUBLANG`. Defined as `0x07`.
  pub const ENGLISH_SOUTH_AFRICA = 0x07;

  /// Use `std.os.windows.SUBLANG.ENGLISH_JAMAICA` from `std.os.windows.SUBLANG`. Defined as `0x08`.
  pub const ENGLISH_JAMAICA = 0x08;

  /// Use `std.os.windows.SUBLANG.ENGLISH_CARIBBEAN` from `std.os.windows.SUBLANG`. Defined as `0x09`.
  pub const ENGLISH_CARIBBEAN = 0x09;

  /// Use `std.os.windows.SUBLANG.ENGLISH_BELIZE` from `std.os.windows.SUBLANG`. Defined as `0x0a`.
  pub const ENGLISH_BELIZE = 0x0a;

  /// Use `std.os.windows.SUBLANG.ENGLISH_TRINIDAD` from `std.os.windows.SUBLANG`. Defined as `0x0b`.
  pub const ENGLISH_TRINIDAD = 0x0b;

  /// Use `std.os.windows.SUBLANG.ENGLISH_ZIMBABWE` from `std.os.windows.SUBLANG`. Defined as `0x0c`.
  pub const ENGLISH_ZIMBABWE = 0x0c;

  /// Use `std.os.windows.SUBLANG.ENGLISH_PHILIPPINES` from `std.os.windows.SUBLANG`. Defined as `0x0d`.
  pub const ENGLISH_PHILIPPINES = 0x0d;

  /// Use `std.os.windows.SUBLANG.ENGLISH_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x10`.
  pub const ENGLISH_INDIA = 0x10;

  /// Use `std.os.windows.SUBLANG.ENGLISH_MALAYSIA` from `std.os.windows.SUBLANG`. Defined as `0x11`.
  pub const ENGLISH_MALAYSIA = 0x11;

  /// Use `std.os.windows.SUBLANG.ENGLISH_SINGAPORE` from `std.os.windows.SUBLANG`. Defined as `0x12`.
  pub const ENGLISH_SINGAPORE = 0x12;

  /// Use `std.os.windows.SUBLANG.ESTONIAN_ESTONIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ESTONIAN_ESTONIA = 0x01;

  /// Use `std.os.windows.SUBLANG.FAEROESE_FAROE_ISLANDS` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const FAEROESE_FAROE_ISLANDS = 0x01;

  /// Use `std.os.windows.SUBLANG.FILIPINO_PHILIPPINES` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const FILIPINO_PHILIPPINES = 0x01;

  /// Use `std.os.windows.SUBLANG.FINNISH_FINLAND` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const FINNISH_FINLAND = 0x01;

  /// Use `std.os.windows.SUBLANG.FRENCH` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const FRENCH = 0x01;

  /// Use `std.os.windows.SUBLANG.FRENCH_BELGIAN` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const FRENCH_BELGIAN = 0x02;

  /// Use `std.os.windows.SUBLANG.FRENCH_CANADIAN` from `std.os.windows.SUBLANG`. Defined as `0x03`.
  pub const FRENCH_CANADIAN = 0x03;

  /// Use `std.os.windows.SUBLANG.FRENCH_SWISS` from `std.os.windows.SUBLANG`. Defined as `0x04`.
  pub const FRENCH_SWISS = 0x04;

  /// Use `std.os.windows.SUBLANG.FRENCH_LUXEMBOURG` from `std.os.windows.SUBLANG`. Defined as `0x05`.
  pub const FRENCH_LUXEMBOURG = 0x05;

  /// Use `std.os.windows.SUBLANG.FRENCH_MONACO` from `std.os.windows.SUBLANG`. Defined as `0x06`.
  pub const FRENCH_MONACO = 0x06;

  /// Use `std.os.windows.SUBLANG.FRISIAN_NETHERLANDS` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const FRISIAN_NETHERLANDS = 0x01;

  /// Use `std.os.windows.SUBLANG.FULAH_SENEGAL` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const FULAH_SENEGAL = 0x02;

  /// Use `std.os.windows.SUBLANG.GALICIAN_GALICIAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const GALICIAN_GALICIAN = 0x01;

  /// Use `std.os.windows.SUBLANG.GEORGIAN_GEORGIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const GEORGIAN_GEORGIA = 0x01;

  /// Use `std.os.windows.SUBLANG.GERMAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const GERMAN = 0x01;

  /// Use `std.os.windows.SUBLANG.GERMAN_SWISS` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const GERMAN_SWISS = 0x02;

  /// Use `std.os.windows.SUBLANG.GERMAN_AUSTRIAN` from `std.os.windows.SUBLANG`. Defined as `0x03`.
  pub const GERMAN_AUSTRIAN = 0x03;

  /// Use `std.os.windows.SUBLANG.GERMAN_LUXEMBOURG` from `std.os.windows.SUBLANG`. Defined as `0x04`.
  pub const GERMAN_LUXEMBOURG = 0x04;

  /// Use `std.os.windows.SUBLANG.GERMAN_LIECHTENSTEIN` from `std.os.windows.SUBLANG`. Defined as `0x05`.
  pub const GERMAN_LIECHTENSTEIN = 0x05;

  /// Use `std.os.windows.SUBLANG.GREEK_GREECE` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const GREEK_GREECE = 0x01;

  /// Use `std.os.windows.SUBLANG.GREENLANDIC_GREENLAND` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const GREENLANDIC_GREENLAND = 0x01;

  /// Use `std.os.windows.SUBLANG.GUJARATI_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const GUJARATI_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.HAUSA_NIGERIA_LATIN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const HAUSA_NIGERIA_LATIN = 0x01;

  /// Use `std.os.windows.SUBLANG.HAWAIIAN_US` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const HAWAIIAN_US = 0x01;

  /// Use `std.os.windows.SUBLANG.HEBREW_ISRAEL` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const HEBREW_ISRAEL = 0x01;

  /// Use `std.os.windows.SUBLANG.HINDI_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const HINDI_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.HUNGARIAN_HUNGARY` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const HUNGARIAN_HUNGARY = 0x01;

  /// Use `std.os.windows.SUBLANG.ICELANDIC_ICELAND` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ICELANDIC_ICELAND = 0x01;

  /// Use `std.os.windows.SUBLANG.IGBO_NIGERIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const IGBO_NIGERIA = 0x01;

  /// Use `std.os.windows.SUBLANG.INDONESIAN_INDONESIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const INDONESIAN_INDONESIA = 0x01;

  /// Use `std.os.windows.SUBLANG.INUKTITUT_CANADA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const INUKTITUT_CANADA = 0x01;

  /// Use `std.os.windows.SUBLANG.INUKTITUT_CANADA_LATIN` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const INUKTITUT_CANADA_LATIN = 0x02;

  /// Use `std.os.windows.SUBLANG.IRISH_IRELAND` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const IRISH_IRELAND = 0x02;

  /// Use `std.os.windows.SUBLANG.ITALIAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ITALIAN = 0x01;

  /// Use `std.os.windows.SUBLANG.ITALIAN_SWISS` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const ITALIAN_SWISS = 0x02;

  /// Use `std.os.windows.SUBLANG.JAPANESE_JAPAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const JAPANESE_JAPAN = 0x01;

  /// Use `std.os.windows.SUBLANG.KANNADA_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const KANNADA_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.KASHMIRI_SASIA` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const KASHMIRI_SASIA = 0x02;

  /// Use `std.os.windows.SUBLANG.KASHMIRI_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const KASHMIRI_INDIA = 0x02;

  /// Use `std.os.windows.SUBLANG.KAZAK_KAZAKHSTAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const KAZAK_KAZAKHSTAN = 0x01;

  /// Use `std.os.windows.SUBLANG.KHMER_CAMBODIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const KHMER_CAMBODIA = 0x01;

  /// Use `std.os.windows.SUBLANG.KICHE_GUATEMALA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const KICHE_GUATEMALA = 0x01;

  /// Use `std.os.windows.SUBLANG.KINYARWANDA_RWANDA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const KINYARWANDA_RWANDA = 0x01;

  /// Use `std.os.windows.SUBLANG.KONKANI_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const KONKANI_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.KOREAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const KOREAN = 0x01;

  /// Use `std.os.windows.SUBLANG.KYRGYZ_KYRGYZSTAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const KYRGYZ_KYRGYZSTAN = 0x01;

  /// Use `std.os.windows.SUBLANG.LAO_LAO` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const LAO_LAO = 0x01;

  /// Use `std.os.windows.SUBLANG.LATVIAN_LATVIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const LATVIAN_LATVIA = 0x01;

  /// Use `std.os.windows.SUBLANG.LITHUANIAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const LITHUANIAN = 0x01;

  /// Use `std.os.windows.SUBLANG.LOWER_SORBIAN_GERMANY` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const LOWER_SORBIAN_GERMANY = 0x02;

  /// Use `std.os.windows.SUBLANG.LUXEMBOURGISH_LUXEMBOURG` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const LUXEMBOURGISH_LUXEMBOURG = 0x01;

  /// Use `std.os.windows.SUBLANG.MACEDONIAN_MACEDONIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const MACEDONIAN_MACEDONIA = 0x01;

  /// Use `std.os.windows.SUBLANG.MALAY_MALAYSIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const MALAY_MALAYSIA = 0x01;

  /// Use `std.os.windows.SUBLANG.MALAY_BRUNEI_DARUSSALAM` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const MALAY_BRUNEI_DARUSSALAM = 0x02;

  /// Use `std.os.windows.SUBLANG.MALAYALAM_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const MALAYALAM_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.MALTESE_MALTA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const MALTESE_MALTA = 0x01;

  /// Use `std.os.windows.SUBLANG.MAORI_NEW_ZEALAND` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const MAORI_NEW_ZEALAND = 0x01;

  /// Use `std.os.windows.SUBLANG.MAPUDUNGUN_CHILE` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const MAPUDUNGUN_CHILE = 0x01;

  /// Use `std.os.windows.SUBLANG.MARATHI_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const MARATHI_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.MOHAWK_MOHAWK` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const MOHAWK_MOHAWK = 0x01;

  /// Use `std.os.windows.SUBLANG.MONGOLIAN_CYRILLIC_MONGOLIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const MONGOLIAN_CYRILLIC_MONGOLIA = 0x01;

  /// Use `std.os.windows.SUBLANG.MONGOLIAN_PRC` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const MONGOLIAN_PRC = 0x02;

  /// Use `std.os.windows.SUBLANG.NEPALI_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const NEPALI_INDIA = 0x02;

  /// Use `std.os.windows.SUBLANG.NEPALI_NEPAL` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const NEPALI_NEPAL = 0x01;

  /// Use `std.os.windows.SUBLANG.NORWEGIAN_BOKMAL` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const NORWEGIAN_BOKMAL = 0x01;

  /// Use `std.os.windows.SUBLANG.NORWEGIAN_NYNORSK` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const NORWEGIAN_NYNORSK = 0x02;

  /// Use `std.os.windows.SUBLANG.OCCITAN_FRANCE` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const OCCITAN_FRANCE = 0x01;

  /// Use `std.os.windows.SUBLANG.ODIA_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ODIA_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.ORIYA_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ORIYA_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.PASHTO_AFGHANISTAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const PASHTO_AFGHANISTAN = 0x01;

  /// Use `std.os.windows.SUBLANG.PERSIAN_IRAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const PERSIAN_IRAN = 0x01;

  /// Use `std.os.windows.SUBLANG.POLISH_POLAND` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const POLISH_POLAND = 0x01;

  /// Use `std.os.windows.SUBLANG.PORTUGUESE` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const PORTUGUESE = 0x02;

  /// Use `std.os.windows.SUBLANG.PORTUGUESE_BRAZILIAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const PORTUGUESE_BRAZILIAN = 0x01;

  /// Use `std.os.windows.SUBLANG.PULAR_SENEGAL` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const PULAR_SENEGAL = 0x02;

  /// Use `std.os.windows.SUBLANG.PUNJABI_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const PUNJABI_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.PUNJABI_PAKISTAN` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const PUNJABI_PAKISTAN = 0x02;

  /// Use `std.os.windows.SUBLANG.QUECHUA_BOLIVIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const QUECHUA_BOLIVIA = 0x01;

  /// Use `std.os.windows.SUBLANG.QUECHUA_ECUADOR` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const QUECHUA_ECUADOR = 0x02;

  /// Use `std.os.windows.SUBLANG.QUECHUA_PERU` from `std.os.windows.SUBLANG`. Defined as `0x03`.
  pub const QUECHUA_PERU = 0x03;

  /// Use `std.os.windows.SUBLANG.ROMANIAN_ROMANIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ROMANIAN_ROMANIA = 0x01;

  /// Use `std.os.windows.SUBLANG.ROMANSH_SWITZERLAND` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ROMANSH_SWITZERLAND = 0x01;

  /// Use `std.os.windows.SUBLANG.RUSSIAN_RUSSIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const RUSSIAN_RUSSIA = 0x01;

  /// Use `std.os.windows.SUBLANG.SAKHA_RUSSIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SAKHA_RUSSIA = 0x01;

  /// Use `std.os.windows.SUBLANG.SAMI_NORTHERN_NORWAY` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SAMI_NORTHERN_NORWAY = 0x01;

  /// Use `std.os.windows.SUBLANG.SAMI_NORTHERN_SWEDEN` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const SAMI_NORTHERN_SWEDEN = 0x02;

  /// Use `std.os.windows.SUBLANG.SAMI_NORTHERN_FINLAND` from `std.os.windows.SUBLANG`. Defined as `0x03`.
  pub const SAMI_NORTHERN_FINLAND = 0x03;

  /// Use `std.os.windows.SUBLANG.SAMI_LULE_NORWAY` from `std.os.windows.SUBLANG`. Defined as `0x04`.
  pub const SAMI_LULE_NORWAY = 0x04;

  /// Use `std.os.windows.SUBLANG.SAMI_LULE_SWEDEN` from `std.os.windows.SUBLANG`. Defined as `0x05`.
  pub const SAMI_LULE_SWEDEN = 0x05;

  /// Use `std.os.windows.SUBLANG.SAMI_SOUTHERN_NORWAY` from `std.os.windows.SUBLANG`. Defined as `0x06`.
  pub const SAMI_SOUTHERN_NORWAY = 0x06;

  /// Use `std.os.windows.SUBLANG.SAMI_SOUTHERN_SWEDEN` from `std.os.windows.SUBLANG`. Defined as `0x07`.
  pub const SAMI_SOUTHERN_SWEDEN = 0x07;

  /// Use `std.os.windows.SUBLANG.SAMI_SKOLT_FINLAND` from `std.os.windows.SUBLANG`. Defined as `0x08`.
  pub const SAMI_SKOLT_FINLAND = 0x08;

  /// Use `std.os.windows.SUBLANG.SAMI_INARI_FINLAND` from `std.os.windows.SUBLANG`. Defined as `0x09`.
  pub const SAMI_INARI_FINLAND = 0x09;

  /// Use `std.os.windows.SUBLANG.SANSKRIT_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SANSKRIT_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.SCOTTISH_GAELIC` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SCOTTISH_GAELIC = 0x01;

  /// Use `std.os.windows.SUBLANG.SERBIAN_BOSNIA_HERZEGOVINA_LATIN` from `std.os.windows.SUBLANG`. Defined as `0x06`.
  pub const SERBIAN_BOSNIA_HERZEGOVINA_LATIN = 0x06;

  /// Use `std.os.windows.SUBLANG.SERBIAN_BOSNIA_HERZEGOVINA_CYRILLIC` from `std.os.windows.SUBLANG`. Defined as `0x07`.
  pub const SERBIAN_BOSNIA_HERZEGOVINA_CYRILLIC = 0x07;

  /// Use `std.os.windows.SUBLANG.SERBIAN_MONTENEGRO_LATIN` from `std.os.windows.SUBLANG`. Defined as `0x0b`.
  pub const SERBIAN_MONTENEGRO_LATIN = 0x0b;

  /// Use `std.os.windows.SUBLANG.SERBIAN_MONTENEGRO_CYRILLIC` from `std.os.windows.SUBLANG`. Defined as `0x0c`.
  pub const SERBIAN_MONTENEGRO_CYRILLIC = 0x0c;

  /// Use `std.os.windows.SUBLANG.SERBIAN_SERBIA_LATIN` from `std.os.windows.SUBLANG`. Defined as `0x09`.
  pub const SERBIAN_SERBIA_LATIN = 0x09;

  /// Use `std.os.windows.SUBLANG.SERBIAN_SERBIA_CYRILLIC` from `std.os.windows.SUBLANG`. Defined as `0x0a`.
  pub const SERBIAN_SERBIA_CYRILLIC = 0x0a;

  /// Use `std.os.windows.SUBLANG.SERBIAN_CROATIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SERBIAN_CROATIA = 0x01;

  /// Use `std.os.windows.SUBLANG.SERBIAN_LATIN` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const SERBIAN_LATIN = 0x02;

  /// Use `std.os.windows.SUBLANG.SERBIAN_CYRILLIC` from `std.os.windows.SUBLANG`. Defined as `0x03`.
  pub const SERBIAN_CYRILLIC = 0x03;

  /// Use `std.os.windows.SUBLANG.SINDHI_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SINDHI_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.SINDHI_PAKISTAN` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const SINDHI_PAKISTAN = 0x02;

  /// Use `std.os.windows.SUBLANG.SINDHI_AFGHANISTAN` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const SINDHI_AFGHANISTAN = 0x02;

  /// Use `std.os.windows.SUBLANG.SINHALESE_SRI_LANKA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SINHALESE_SRI_LANKA = 0x01;

  /// Use `std.os.windows.SUBLANG.SOTHO_NORTHERN_SOUTH_AFRICA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SOTHO_NORTHERN_SOUTH_AFRICA = 0x01;

  /// Use `std.os.windows.SUBLANG.SLOVAK_SLOVAKIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SLOVAK_SLOVAKIA = 0x01;

  /// Use `std.os.windows.SUBLANG.SLOVENIAN_SLOVENIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SLOVENIAN_SLOVENIA = 0x01;

  /// Use `std.os.windows.SUBLANG.SPANISH` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SPANISH = 0x01;

  /// Use `std.os.windows.SUBLANG.SPANISH_MEXICAN` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const SPANISH_MEXICAN = 0x02;

  /// Use `std.os.windows.SUBLANG.SPANISH_MODERN` from `std.os.windows.SUBLANG`. Defined as `0x03`.
  pub const SPANISH_MODERN = 0x03;

  /// Use `std.os.windows.SUBLANG.SPANISH_GUATEMALA` from `std.os.windows.SUBLANG`. Defined as `0x04`.
  pub const SPANISH_GUATEMALA = 0x04;

  /// Use `std.os.windows.SUBLANG.SPANISH_COSTA_RICA` from `std.os.windows.SUBLANG`. Defined as `0x05`.
  pub const SPANISH_COSTA_RICA = 0x05;

  /// Use `std.os.windows.SUBLANG.SPANISH_PANAMA` from `std.os.windows.SUBLANG`. Defined as `0x06`.
  pub const SPANISH_PANAMA = 0x06;

  /// Use `std.os.windows.SUBLANG.SPANISH_DOMINICAN_REPUBLIC` from `std.os.windows.SUBLANG`. Defined as `0x07`.
  pub const SPANISH_DOMINICAN_REPUBLIC = 0x07;

  /// Use `std.os.windows.SUBLANG.SPANISH_VENEZUELA` from `std.os.windows.SUBLANG`. Defined as `0x08`.
  pub const SPANISH_VENEZUELA = 0x08;

  /// Use `std.os.windows.SUBLANG.SPANISH_COLOMBIA` from `std.os.windows.SUBLANG`. Defined as `0x09`.
  pub const SPANISH_COLOMBIA = 0x09;

  /// Use `std.os.windows.SUBLANG.SPANISH_PERU` from `std.os.windows.SUBLANG`. Defined as `0x0a`.
  pub const SPANISH_PERU = 0x0a;

  /// Use `std.os.windows.SUBLANG.SPANISH_ARGENTINA` from `std.os.windows.SUBLANG`. Defined as `0x0b`.
  pub const SPANISH_ARGENTINA = 0x0b;

  /// Use `std.os.windows.SUBLANG.SPANISH_ECUADOR` from `std.os.windows.SUBLANG`. Defined as `0x0c`.
  pub const SPANISH_ECUADOR = 0x0c;

  /// Use `std.os.windows.SUBLANG.SPANISH_CHILE` from `std.os.windows.SUBLANG`. Defined as `0x0d`.
  pub const SPANISH_CHILE = 0x0d;

  /// Use `std.os.windows.SUBLANG.SPANISH_URUGUAY` from `std.os.windows.SUBLANG`. Defined as `0x0e`.
  pub const SPANISH_URUGUAY = 0x0e;

  /// Use `std.os.windows.SUBLANG.SPANISH_PARAGUAY` from `std.os.windows.SUBLANG`. Defined as `0x0f`.
  pub const SPANISH_PARAGUAY = 0x0f;

  /// Use `std.os.windows.SUBLANG.SPANISH_BOLIVIA` from `std.os.windows.SUBLANG`. Defined as `0x10`.
  pub const SPANISH_BOLIVIA = 0x10;

  /// Use `std.os.windows.SUBLANG.SPANISH_EL_SALVADOR` from `std.os.windows.SUBLANG`. Defined as `0x11`.
  pub const SPANISH_EL_SALVADOR = 0x11;

  /// Use `std.os.windows.SUBLANG.SPANISH_HONDURAS` from `std.os.windows.SUBLANG`. Defined as `0x12`.
  pub const SPANISH_HONDURAS = 0x12;

  /// Use `std.os.windows.SUBLANG.SPANISH_NICARAGUA` from `std.os.windows.SUBLANG`. Defined as `0x13`.
  pub const SPANISH_NICARAGUA = 0x13;

  /// Use `std.os.windows.SUBLANG.SPANISH_PUERTO_RICO` from `std.os.windows.SUBLANG`. Defined as `0x14`.
  pub const SPANISH_PUERTO_RICO = 0x14;

  /// Use `std.os.windows.SUBLANG.SPANISH_US` from `std.os.windows.SUBLANG`. Defined as `0x15`.
  pub const SPANISH_US = 0x15;

  /// Use `std.os.windows.SUBLANG.SWAHILI_KENYA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SWAHILI_KENYA = 0x01;

  /// Use `std.os.windows.SUBLANG.SWEDISH` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SWEDISH = 0x01;

  /// Use `std.os.windows.SUBLANG.SWEDISH_FINLAND` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const SWEDISH_FINLAND = 0x02;

  /// Use `std.os.windows.SUBLANG.SYRIAC_SYRIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const SYRIAC_SYRIA = 0x01;

  /// Use `std.os.windows.SUBLANG.TAJIK_TAJIKISTAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const TAJIK_TAJIKISTAN = 0x01;

  /// Use `std.os.windows.SUBLANG.TAMAZIGHT_ALGERIA_LATIN` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const TAMAZIGHT_ALGERIA_LATIN = 0x02;

  /// Use `std.os.windows.SUBLANG.TAMAZIGHT_MOROCCO_TIFINAGH` from `std.os.windows.SUBLANG`. Defined as `0x04`.
  pub const TAMAZIGHT_MOROCCO_TIFINAGH = 0x04;

  /// Use `std.os.windows.SUBLANG.TAMIL_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const TAMIL_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.TAMIL_SRI_LANKA` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const TAMIL_SRI_LANKA = 0x02;

  /// Use `std.os.windows.SUBLANG.TATAR_RUSSIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const TATAR_RUSSIA = 0x01;

  /// Use `std.os.windows.SUBLANG.TELUGU_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const TELUGU_INDIA = 0x01;

  /// Use `std.os.windows.SUBLANG.THAI_THAILAND` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const THAI_THAILAND = 0x01;

  /// Use `std.os.windows.SUBLANG.TIBETAN_PRC` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const TIBETAN_PRC = 0x01;

  /// Use `std.os.windows.SUBLANG.TIGRIGNA_ERITREA` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const TIGRIGNA_ERITREA = 0x02;

  /// Use `std.os.windows.SUBLANG.TIGRINYA_ERITREA` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const TIGRINYA_ERITREA = 0x02;

  /// Use `std.os.windows.SUBLANG.TIGRINYA_ETHIOPIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const TIGRINYA_ETHIOPIA = 0x01;

  /// Use `std.os.windows.SUBLANG.TSWANA_BOTSWANA` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const TSWANA_BOTSWANA = 0x02;

  /// Use `std.os.windows.SUBLANG.TSWANA_SOUTH_AFRICA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const TSWANA_SOUTH_AFRICA = 0x01;

  /// Use `std.os.windows.SUBLANG.TURKISH_TURKEY` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const TURKISH_TURKEY = 0x01;

  /// Use `std.os.windows.SUBLANG.TURKMEN_TURKMENISTAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const TURKMEN_TURKMENISTAN = 0x01;

  /// Use `std.os.windows.SUBLANG.UIGHUR_PRC` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const UIGHUR_PRC = 0x01;

  /// Use `std.os.windows.SUBLANG.UKRAINIAN_UKRAINE` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const UKRAINIAN_UKRAINE = 0x01;

  /// Use `std.os.windows.SUBLANG.UPPER_SORBIAN_GERMANY` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const UPPER_SORBIAN_GERMANY = 0x01;

  /// Use `std.os.windows.SUBLANG.URDU_PAKISTAN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const URDU_PAKISTAN = 0x01;

  /// Use `std.os.windows.SUBLANG.URDU_INDIA` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const URDU_INDIA = 0x02;

  /// Use `std.os.windows.SUBLANG.UZBEK_LATIN` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const UZBEK_LATIN = 0x01;

  /// Use `std.os.windows.SUBLANG.UZBEK_CYRILLIC` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const UZBEK_CYRILLIC = 0x02;

  /// Use `std.os.windows.SUBLANG.VALENCIAN_VALENCIA` from `std.os.windows.SUBLANG`. Defined as `0x02`.
  pub const VALENCIAN_VALENCIA = 0x02;

  /// Use `std.os.windows.SUBLANG.VIETNAMESE_VIETNAM` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const VIETNAMESE_VIETNAM = 0x01;

  /// Use `std.os.windows.SUBLANG.WELSH_UNITED_KINGDOM` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const WELSH_UNITED_KINGDOM = 0x01;

  /// Use `std.os.windows.SUBLANG.WOLOF_SENEGAL` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const WOLOF_SENEGAL = 0x01;

  /// Use `std.os.windows.SUBLANG.XHOSA_SOUTH_AFRICA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const XHOSA_SOUTH_AFRICA = 0x01;

  /// Use `std.os.windows.SUBLANG.YAKUT_RUSSIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const YAKUT_RUSSIA = 0x01;

  /// Use `std.os.windows.SUBLANG.YI_PRC` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const YI_PRC = 0x01;

  /// Use `std.os.windows.SUBLANG.YORUBA_NIGERIA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const YORUBA_NIGERIA = 0x01;

  /// Use `std.os.windows.SUBLANG.ZULU_SOUTH_AFRICA` from `std.os.windows.SUBLANG`. Defined as `0x01`.
  pub const ZULU_SOUTH_AFRICA = 0x01;
};
