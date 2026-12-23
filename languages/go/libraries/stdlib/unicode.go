// Package unicode provides data and functions to test some properties of Unicode code points.
package unicode // import "unicode"

// Turkish case representation used by `unicode`. Use the package’s named type when exchanging values with this API.
var TurkishCase SpecialCase

// Azeri case representation used by `unicode`. Use the package’s named type when exchanging values with this API.
var AzeriCase SpecialCase

// IsDigit reports whether the rune is a decimal digit.
func IsDigit(r rune) bool

// GraphicRanges defines the set of graphic characters according to Unicode.
var GraphicRanges

// PrintRanges defines the set of printable characters according to Go. ASCII space, U+0020, is handled separately.
var PrintRanges

// IsGraphic reports whether the rune is defined as a Graphic by Unicode. Such characters include letters, marks, numbers, punctuation, symbols, and spaces, from categories [L], [M], [N], [P], [S], [Zs].
func IsGraphic(r rune) bool

// IsPrint reports whether the rune is defined as printable by Go. Such characters include letters, marks, numbers, punctuation, symbols, and the ASCII space character, from categories [L], [M], [N], [P], [S] and the ASCII space character. This categorization is the same as [IsGraphic] except that the only spacing character is ASCII space, U+0020.
func IsPrint(r rune) bool

// IsOneOf reports whether the rune is a member of one of the ranges. The function "In" provides a nicer signature and should be used in preference to IsOneOf.
func IsOneOf(ranges []*RangeTable, r rune) bool

// In reports whether the rune is a member of one of the ranges.
func In(r rune, ranges ...*RangeTable) bool

// IsControl reports whether the rune is a control character. The [C] ([Other]) Unicode category includes more code points such as surrogates; use [Is](C, r) to test for them.
func IsControl(r rune) bool

// IsLetter reports whether the rune is a letter (category [L]).
func IsLetter(r rune) bool

// IsMark reports whether the rune is a mark character (category [M]).
func IsMark(r rune) bool

// IsNumber reports whether the rune is a number (category [N]).
func IsNumber(r rune) bool

// IsPunct reports whether the rune is a Unicode punctuation character (category [P]).
func IsPunct(r rune) bool

// IsSpace reports whether the rune is a space character as defined by Unicode's White Space property; in the Latin-1 space this is
func IsSpace(r rune) bool

// IsSymbol reports whether the rune is a symbolic character.
func IsSymbol(r rune) bool

// Maximum valid Unicode code point.
const MaxRune

// Represents invalid code points.
const ReplacementChar

// maximum ASCII value.
const MaxASCII

// maximum Latin-1 value.
const MaxLatin1

// RangeTable defines a set of Unicode code points by listing the ranges of code points within the set. The ranges are listed in two slices to save space: a slice of 16-bit ranges and a slice of 32-bit ranges. The two slices must be in sorted order and non-overlapping. Also, R32 should contain only values >= 0x10000 (1<<16).
type RangeTable struct{}

  // R16 recorded by `RangeTable`. The slice preserves the order of the entries.
  R16 []Range16

  // R32 recorded by `RangeTable`. The slice preserves the order of the entries.
  R32 []Range32

  // number of entries in R16 with Hi <= MaxLatin1
  LatinOffset int

// Range16 represents of a range of 16-bit Unicode code points. The range runs from Lo to Hi inclusive and has the specified stride.
type Range16 struct{}

  // Lo recorded by `Range16`. Access this field on the unicode package’s `Range16` value.
  Lo uint16

  // Hi recorded by `Range16`. Access this field on the unicode package’s `Range16` value.
  Hi uint16

  // Stride recorded by `Range16`. Access this field on the unicode package’s `Range16` value.
  Stride uint16

// Range32 represents of a range of Unicode code points and is used when one or more of the values will not fit in 16 bits. The range runs from Lo to Hi inclusive and has the specified stride. Lo and Hi must always be >= 1<<16.
type Range32 struct{}

  // Lo recorded by `Range32`. Access this field on the unicode package’s `Range32` value.
  Lo uint32

  // Hi recorded by `Range32`. Access this field on the unicode package’s `Range32` value.
  Hi uint32

  // Stride recorded by `Range32`. Access this field on the unicode package’s `Range32` value.
  Stride uint32

// CaseRange represents a range of Unicode code points for simple (one code point to one code point) case conversion. The range runs from Lo to Hi inclusive, with a fixed stride of 1. Deltas are the number to add to the code point to reach the code point for a different case for that character. They may be negative. If zero, it means the character is in the corresponding case. There is a special case representing sequences of alternating corresponding Upper and Lower pairs. It appears with a fixed Delta of
type CaseRange struct{}

  // Lo recorded by `CaseRange`. Access this field on the unicode package’s `CaseRange` value.
  Lo uint32

  // Hi recorded by `CaseRange`. Access this field on the unicode package’s `CaseRange` value.
  Hi uint32

  // Delta recorded by `CaseRange`. Access this field on the unicode package’s `CaseRange` value.
  Delta d

// SpecialCase represents language-specific case mappings such as Turkish. Methods of SpecialCase customize (by overriding) the standard mappings.
type SpecialCase struct{}

  // ToUpper maps the rune to upper case giving priority to the special mapping.
  func (v SpecialCase) ToUpper(r rune) rune

  // ToTitle maps the rune to title case giving priority to the special mapping.
  func (v SpecialCase) ToTitle(r rune) rune

  // ToLower maps the rune to lower case giving priority to the special mapping.
  func (v SpecialCase) ToLower(r rune) rune

// Indices into the Delta arrays inside CaseRanges for case mapping.
const UpperCase

// Indices into the Delta arrays inside CaseRanges for case mapping.
const LowerCase

// Indices into the Delta arrays inside CaseRanges for case mapping.
const TitleCase

// Indices into the Delta arrays inside CaseRanges for case mapping.
const MaxCase

// (Cannot be a valid delta.)
const UpperLower

// Is reports whether the rune is in the specified table of ranges.
func Is(rangeTab *RangeTable, r rune) bool

// IsUpper reports whether the rune is an upper case letter.
func IsUpper(r rune) bool

// IsLower reports whether the rune is a lower case letter.
func IsLower(r rune) bool

// IsTitle reports whether the rune is a title case letter.
func IsTitle(r rune) bool

// To maps the rune to the specified case: [UpperCase], [LowerCase], or [TitleCase].
func To(_case int, r rune) rune

// ToUpper maps the rune to upper case.
func ToUpper(r rune) rune

// ToLower maps the rune to lower case.
func ToLower(r rune) rune

// ToTitle maps the rune to title case.
func ToTitle(r rune) rune

// SimpleFold iterates over Unicode code points equivalent under the Unicode-defined simple case folding. Among the code points equivalent to rune (including rune itself), SimpleFold returns the smallest rune > r if one exists, or else the smallest rune >= 0. If r is not a valid Unicode code point, SimpleFold(r) returns r.
func SimpleFold(r rune) rune

// Version is the Unicode edition from which the tables are derived.
const Version

// Categories is the set of Unicode category tables.
var Categories

// CategoryAliases maps category aliases to standard category names.
var CategoryAliases

// Cc is the set of Unicode characters in category Cc (Other, control).
var Cc

// Cf is the set of Unicode characters in category Cf (Other, format).
var Cf

// Cn is the set of Unicode characters in category Cn (Other, not assigned).
var Cn

// Co is the set of Unicode characters in category Co (Other, private use).
var Co

// Cs is the set of Unicode characters in category Cs (Other, surrogate).
var Cs

// Digit is the set of Unicode characters with the "decimal digit" property.
var Digit

// Nd is the set of Unicode characters in category Nd (Number, decimal digit).
var Nd

// LC is the set of Unicode characters in category LC (Letter, cased: Ll | Lt | Lu).
var LC

// Letter/L is the set of Unicode letters, category L.
var Letter

// These variables have type *RangeTable.
var L

// Lm is the set of Unicode characters in category Lm (Letter, modifier).
var Lm

// Lo is the set of Unicode characters in category Lo (Letter, other).
var Lo

// Lower is the set of Unicode lower case letters.
var Lower

// Ll is the set of Unicode characters in category Ll (Letter, lowercase).
var Ll

// Mark/M is the set of Unicode mark characters, category M.
var Mark

// These variables have type *RangeTable.
var M

// Mc is the set of Unicode characters in category Mc (Mark, spacing combining).
var Mc

// Me is the set of Unicode characters in category Me (Mark, enclosing).
var Me

// Mn is the set of Unicode characters in category Mn (Mark, nonspacing).
var Mn

// Nl is the set of Unicode characters in category Nl (Number, letter).
var Nl

// No is the set of Unicode characters in category No (Number, other).
var No

// Number/N is the set of Unicode number characters, category N.
var Number

// These variables have type *RangeTable.
var N

// Other/C is the set of Unicode control, special, and unassigned code points, category C.
var Other

// These variables have type *RangeTable.
var C

// Pc is the set of Unicode characters in category Pc (Punctuation, connector).
var Pc

// Pd is the set of Unicode characters in category Pd (Punctuation, dash).
var Pd

// Pe is the set of Unicode characters in category Pe (Punctuation, close).
var Pe

// Pf is the set of Unicode characters in category Pf (Punctuation, final quote).
var Pf

// Pi is the set of Unicode characters in category Pi (Punctuation, initial quote).
var Pi

// Po is the set of Unicode characters in category Po (Punctuation, other).
var Po

// Ps is the set of Unicode characters in category Ps (Punctuation, open).
var Ps

// Punct/P is the set of Unicode punctuation characters, category P.
var Punct

// These variables have type *RangeTable.
var P

// Sc is the set of Unicode characters in category Sc (Symbol, currency).
var Sc

// Sk is the set of Unicode characters in category Sk (Symbol, modifier).
var Sk

// Sm is the set of Unicode characters in category Sm (Symbol, math).
var Sm

// So is the set of Unicode characters in category So (Symbol, other).
var So

// Space/Z is the set of Unicode space characters, category Z.
var Space

// These variables have type *RangeTable.
var Z

// Symbol/S is the set of Unicode symbol characters, category S.
var Symbol

// These variables have type *RangeTable.
var S

// Title is the set of Unicode title case letters.
var Title

// Lt is the set of Unicode characters in category Lt (Letter, titlecase).
var Lt

// Upper is the set of Unicode upper case letters.
var Upper

// Lu is the set of Unicode characters in category Lu (Letter, uppercase).
var Lu

// Zl is the set of Unicode characters in category Zl (Separator, line).
var Zl

// Zp is the set of Unicode characters in category Zp (Separator, paragraph).
var Zp

// Zs is the set of Unicode characters in category Zs (Separator, space).
var Zs

// Scripts is the set of Unicode script tables.
var Scripts

// Adlam is the set of Unicode characters in script Adlam.
var Adlam

// Ahom is the set of Unicode characters in script Ahom.
var Ahom

// Anatolian_Hieroglyphs is the set of Unicode characters in script Anatolian_Hieroglyphs.
var Anatolian_Hieroglyphs

// Arabic is the set of Unicode characters in script Arabic.
var Arabic

// Armenian is the set of Unicode characters in script Armenian.
var Armenian

// Avestan is the set of Unicode characters in script Avestan.
var Avestan

// Balinese is the set of Unicode characters in script Balinese.
var Balinese

// Bamum is the set of Unicode characters in script Bamum.
var Bamum

// Bassa_Vah is the set of Unicode characters in script Bassa_Vah.
var Bassa_Vah

// Batak is the set of Unicode characters in script Batak.
var Batak

// Bengali is the set of Unicode characters in script Bengali.
var Bengali

// Beria_Erfe is the set of Unicode characters in script Beria_Erfe.
var Beria_Erfe

// Bhaiksuki is the set of Unicode characters in script Bhaiksuki.
var Bhaiksuki

// Bopomofo is the set of Unicode characters in script Bopomofo.
var Bopomofo

// Brahmi is the set of Unicode characters in script Brahmi.
var Brahmi

// Braille is the set of Unicode characters in script Braille.
var Braille

// Buginese is the set of Unicode characters in script Buginese.
var Buginese

// Buhid is the set of Unicode characters in script Buhid.
var Buhid

// Canadian_Aboriginal is the set of Unicode characters in script Canadian_Aboriginal.
var Canadian_Aboriginal

// Carian is the set of Unicode characters in script Carian.
var Carian

// Caucasian_Albanian is the set of Unicode characters in script Caucasian_Albanian.
var Caucasian_Albanian

// Chakma is the set of Unicode characters in script Chakma.
var Chakma

// Cham is the set of Unicode characters in script Cham.
var Cham

// Cherokee is the set of Unicode characters in script Cherokee.
var Cherokee

// Chorasmian is the set of Unicode characters in script Chorasmian.
var Chorasmian

// Common is the set of Unicode characters in script Common.
var Common

// Coptic is the set of Unicode characters in script Coptic.
var Coptic

// Cuneiform is the set of Unicode characters in script Cuneiform.
var Cuneiform

// Cypriot is the set of Unicode characters in script Cypriot.
var Cypriot

// Cypro_Minoan is the set of Unicode characters in script Cypro_Minoan.
var Cypro_Minoan

// Cyrillic is the set of Unicode characters in script Cyrillic.
var Cyrillic

// Deseret is the set of Unicode characters in script Deseret.
var Deseret

// Devanagari is the set of Unicode characters in script Devanagari.
var Devanagari

// Dives_Akuru is the set of Unicode characters in script Dives_Akuru.
var Dives_Akuru

// Dogra is the set of Unicode characters in script Dogra.
var Dogra

// Duployan is the set of Unicode characters in script Duployan.
var Duployan

// Egyptian_Hieroglyphs is the set of Unicode characters in script Egyptian_Hieroglyphs.
var Egyptian_Hieroglyphs

// Elbasan is the set of Unicode characters in script Elbasan.
var Elbasan

// Elymaic is the set of Unicode characters in script Elymaic.
var Elymaic

// Ethiopic is the set of Unicode characters in script Ethiopic.
var Ethiopic

// Garay is the set of Unicode characters in script Garay.
var Garay

// Georgian is the set of Unicode characters in script Georgian.
var Georgian

// Glagolitic is the set of Unicode characters in script Glagolitic.
var Glagolitic

// Gothic is the set of Unicode characters in script Gothic.
var Gothic

// Grantha is the set of Unicode characters in script Grantha.
var Grantha

// Greek is the set of Unicode characters in script Greek.
var Greek

// Gujarati is the set of Unicode characters in script Gujarati.
var Gujarati

// Gunjala_Gondi is the set of Unicode characters in script Gunjala_Gondi.
var Gunjala_Gondi

// Gurmukhi is the set of Unicode characters in script Gurmukhi.
var Gurmukhi

// Gurung_Khema is the set of Unicode characters in script Gurung_Khema.
var Gurung_Khema

// Han is the set of Unicode characters in script Han.
var Han

// Hangul is the set of Unicode characters in script Hangul.
var Hangul

// Hanifi_Rohingya is the set of Unicode characters in script Hanifi_Rohingya.
var Hanifi_Rohingya

// Hanunoo is the set of Unicode characters in script Hanunoo.
var Hanunoo

// Hatran is the set of Unicode characters in script Hatran.
var Hatran

// Hebrew is the set of Unicode characters in script Hebrew.
var Hebrew

// Hiragana is the set of Unicode characters in script Hiragana.
var Hiragana

// Imperial_Aramaic is the set of Unicode characters in script Imperial_Aramaic.
var Imperial_Aramaic

// Inherited is the set of Unicode characters in script Inherited.
var Inherited

// Inscriptional_Pahlavi is the set of Unicode characters in script Inscriptional_Pahlavi.
var Inscriptional_Pahlavi

// Inscriptional_Parthian is the set of Unicode characters in script Inscriptional_Parthian.
var Inscriptional_Parthian

// Javanese is the set of Unicode characters in script Javanese.
var Javanese

// Kaithi is the set of Unicode characters in script Kaithi.
var Kaithi

// Kannada is the set of Unicode characters in script Kannada.
var Kannada

// Katakana is the set of Unicode characters in script Katakana.
var Katakana

// Kawi is the set of Unicode characters in script Kawi.
var Kawi

// Kayah_Li is the set of Unicode characters in script Kayah_Li.
var Kayah_Li

// Kharoshthi is the set of Unicode characters in script Kharoshthi.
var Kharoshthi

// Khitan_Small_Script is the set of Unicode characters in script Khitan_Small_Script.
var Khitan_Small_Script

// Khmer is the set of Unicode characters in script Khmer.
var Khmer

// Khojki is the set of Unicode characters in script Khojki.
var Khojki

// Khudawadi is the set of Unicode characters in script Khudawadi.
var Khudawadi

// Kirat_Rai is the set of Unicode characters in script Kirat_Rai.
var Kirat_Rai

// Lao is the set of Unicode characters in script Lao.
var Lao

// Latin is the set of Unicode characters in script Latin.
var Latin

// Lepcha is the set of Unicode characters in script Lepcha.
var Lepcha

// Limbu is the set of Unicode characters in script Limbu.
var Limbu

// Linear_A is the set of Unicode characters in script Linear_A.
var Linear_A

// Linear_B is the set of Unicode characters in script Linear_B.
var Linear_B

// Lisu is the set of Unicode characters in script Lisu.
var Lisu

// Lycian is the set of Unicode characters in script Lycian.
var Lycian

// Lydian is the set of Unicode characters in script Lydian.
var Lydian

// Mahajani is the set of Unicode characters in script Mahajani.
var Mahajani

// Makasar is the set of Unicode characters in script Makasar.
var Makasar

// Malayalam is the set of Unicode characters in script Malayalam.
var Malayalam

// Mandaic is the set of Unicode characters in script Mandaic.
var Mandaic

// Manichaean is the set of Unicode characters in script Manichaean.
var Manichaean

// Marchen is the set of Unicode characters in script Marchen.
var Marchen

// Masaram_Gondi is the set of Unicode characters in script Masaram_Gondi.
var Masaram_Gondi

// Medefaidrin is the set of Unicode characters in script Medefaidrin.
var Medefaidrin

// Meetei_Mayek is the set of Unicode characters in script Meetei_Mayek.
var Meetei_Mayek

// Mende_Kikakui is the set of Unicode characters in script Mende_Kikakui.
var Mende_Kikakui

// Meroitic_Cursive is the set of Unicode characters in script Meroitic_Cursive.
var Meroitic_Cursive

// Meroitic_Hieroglyphs is the set of Unicode characters in script Meroitic_Hieroglyphs.
var Meroitic_Hieroglyphs

// Miao is the set of Unicode characters in script Miao.
var Miao

// Modi is the set of Unicode characters in script Modi.
var Modi

// Mongolian is the set of Unicode characters in script Mongolian.
var Mongolian

// Mro is the set of Unicode characters in script Mro.
var Mro

// Multani is the set of Unicode characters in script Multani.
var Multani

// Myanmar is the set of Unicode characters in script Myanmar.
var Myanmar

// Nabataean is the set of Unicode characters in script Nabataean.
var Nabataean

// Nag_Mundari is the set of Unicode characters in script Nag_Mundari.
var Nag_Mundari

// Nandinagari is the set of Unicode characters in script Nandinagari.
var Nandinagari

// New_Tai_Lue is the set of Unicode characters in script New_Tai_Lue.
var New_Tai_Lue

// Newa is the set of Unicode characters in script Newa.
var Newa

// Nko is the set of Unicode characters in script Nko.
var Nko

// Nushu is the set of Unicode characters in script Nushu.
var Nushu

// Nyiakeng_Puachue_Hmong is the set of Unicode characters in script Nyiakeng_Puachue_Hmong.
var Nyiakeng_Puachue_Hmong

// Ogham is the set of Unicode characters in script Ogham.
var Ogham

// Ol_Chiki is the set of Unicode characters in script Ol_Chiki.
var Ol_Chiki

// Ol_Onal is the set of Unicode characters in script Ol_Onal.
var Ol_Onal

// Old_Hungarian is the set of Unicode characters in script Old_Hungarian.
var Old_Hungarian

// Old_Italic is the set of Unicode characters in script Old_Italic.
var Old_Italic

// Old_North_Arabian is the set of Unicode characters in script Old_North_Arabian.
var Old_North_Arabian

// Old_Permic is the set of Unicode characters in script Old_Permic.
var Old_Permic

// Old_Persian is the set of Unicode characters in script Old_Persian.
var Old_Persian

// Old_Sogdian is the set of Unicode characters in script Old_Sogdian.
var Old_Sogdian

// Old_South_Arabian is the set of Unicode characters in script Old_South_Arabian.
var Old_South_Arabian

// Old_Turkic is the set of Unicode characters in script Old_Turkic.
var Old_Turkic

// Old_Uyghur is the set of Unicode characters in script Old_Uyghur.
var Old_Uyghur

// Oriya is the set of Unicode characters in script Oriya.
var Oriya

// Osage is the set of Unicode characters in script Osage.
var Osage

// Osmanya is the set of Unicode characters in script Osmanya.
var Osmanya

// Pahawh_Hmong is the set of Unicode characters in script Pahawh_Hmong.
var Pahawh_Hmong

// Palmyrene is the set of Unicode characters in script Palmyrene.
var Palmyrene

// Pau_Cin_Hau is the set of Unicode characters in script Pau_Cin_Hau.
var Pau_Cin_Hau

// Phags_Pa is the set of Unicode characters in script Phags_Pa.
var Phags_Pa

// Phoenician is the set of Unicode characters in script Phoenician.
var Phoenician

// Psalter_Pahlavi is the set of Unicode characters in script Psalter_Pahlavi.
var Psalter_Pahlavi

// Rejang is the set of Unicode characters in script Rejang.
var Rejang

// Runic is the set of Unicode characters in script Runic.
var Runic

// Samaritan is the set of Unicode characters in script Samaritan.
var Samaritan

// Saurashtra is the set of Unicode characters in script Saurashtra.
var Saurashtra

// Sharada is the set of Unicode characters in script Sharada.
var Sharada

// Shavian is the set of Unicode characters in script Shavian.
var Shavian

// Siddham is the set of Unicode characters in script Siddham.
var Siddham

// Sidetic is the set of Unicode characters in script Sidetic.
var Sidetic

// SignWriting is the set of Unicode characters in script SignWriting.
var SignWriting

// Sinhala is the set of Unicode characters in script Sinhala.
var Sinhala

// Sogdian is the set of Unicode characters in script Sogdian.
var Sogdian

// Sora_Sompeng is the set of Unicode characters in script Sora_Sompeng.
var Sora_Sompeng

// Soyombo is the set of Unicode characters in script Soyombo.
var Soyombo

// Sundanese is the set of Unicode characters in script Sundanese.
var Sundanese

// Sunuwar is the set of Unicode characters in script Sunuwar.
var Sunuwar

// Syloti_Nagri is the set of Unicode characters in script Syloti_Nagri.
var Syloti_Nagri

// Syriac is the set of Unicode characters in script Syriac.
var Syriac

// Tagalog is the set of Unicode characters in script Tagalog.
var Tagalog

// Tagbanwa is the set of Unicode characters in script Tagbanwa.
var Tagbanwa

// Tai_Le is the set of Unicode characters in script Tai_Le.
var Tai_Le

// Tai_Tham is the set of Unicode characters in script Tai_Tham.
var Tai_Tham

// Tai_Viet is the set of Unicode characters in script Tai_Viet.
var Tai_Viet

// Tai_Yo is the set of Unicode characters in script Tai_Yo.
var Tai_Yo

// Takri is the set of Unicode characters in script Takri.
var Takri

// Tamil is the set of Unicode characters in script Tamil.
var Tamil

// Tangsa is the set of Unicode characters in script Tangsa.
var Tangsa

// Tangut is the set of Unicode characters in script Tangut.
var Tangut

// Telugu is the set of Unicode characters in script Telugu.
var Telugu

// Thaana is the set of Unicode characters in script Thaana.
var Thaana

// Thai is the set of Unicode characters in script Thai.
var Thai

// Tibetan is the set of Unicode characters in script Tibetan.
var Tibetan

// Tifinagh is the set of Unicode characters in script Tifinagh.
var Tifinagh

// Tirhuta is the set of Unicode characters in script Tirhuta.
var Tirhuta

// Todhri is the set of Unicode characters in script Todhri.
var Todhri

// Tolong_Siki is the set of Unicode characters in script Tolong_Siki.
var Tolong_Siki

// Toto is the set of Unicode characters in script Toto.
var Toto

// Tulu_Tigalari is the set of Unicode characters in script Tulu_Tigalari.
var Tulu_Tigalari

// Ugaritic is the set of Unicode characters in script Ugaritic.
var Ugaritic

// Vai is the set of Unicode characters in script Vai.
var Vai

// Vithkuqi is the set of Unicode characters in script Vithkuqi.
var Vithkuqi

// Wancho is the set of Unicode characters in script Wancho.
var Wancho

// Warang_Citi is the set of Unicode characters in script Warang_Citi.
var Warang_Citi

// Yezidi is the set of Unicode characters in script Yezidi.
var Yezidi

// Yi is the set of Unicode characters in script Yi.
var Yi

// Zanabazar_Square is the set of Unicode characters in script Zanabazar_Square.
var Zanabazar_Square

// Properties is the set of Unicode property tables.
var Properties

// ASCII_Hex_Digit is the set of Unicode characters with property ASCII_Hex_Digit.
var ASCII_Hex_Digit

// Bidi_Control is the set of Unicode characters with property Bidi_Control.
var Bidi_Control

// Dash is the set of Unicode characters with property Dash.
var Dash

// Deprecated is the set of Unicode characters with property Deprecated.
var Deprecated

// Diacritic is the set of Unicode characters with property Diacritic.
var Diacritic

// Extender is the set of Unicode characters with property Extender.
var Extender

// Hex_Digit is the set of Unicode characters with property Hex_Digit.
var Hex_Digit

// Hyphen is the set of Unicode characters with property Hyphen.
var Hyphen

// IDS_Binary_Operator is the set of Unicode characters with property IDS_Binary_Operator.
var IDS_Binary_Operator

// IDS_Trinary_Operator is the set of Unicode characters with property IDS_Trinary_Operator.
var IDS_Trinary_Operator

// IDS_Unary_Operator is the set of Unicode characters with property IDS_Unary_Operator.
var IDS_Unary_Operator

// ID_Compat_Math_Continue is the set of Unicode characters with property ID_Compat_Math_Continue.
var ID_Compat_Math_Continue

// ID_Compat_Math_Start is the set of Unicode characters with property ID_Compat_Math_Start.
var ID_Compat_Math_Start

// Ideographic is the set of Unicode characters with property Ideographic.
var Ideographic

// Join_Control is the set of Unicode characters with property Join_Control.
var Join_Control

// Logical_Order_Exception is the set of Unicode characters with property Logical_Order_Exception.
var Logical_Order_Exception

// Modifier_Combining_Mark is the set of Unicode characters with property Modifier_Combining_Mark.
var Modifier_Combining_Mark

// Noncharacter_Code_Point is the set of Unicode characters with property Noncharacter_Code_Point.
var Noncharacter_Code_Point

// Other_Alphabetic is the set of Unicode characters with property Other_Alphabetic.
var Other_Alphabetic

// Other_Default_Ignorable_Code_Point is the set of Unicode characters with property Other_Default_Ignorable_Code_Point.
var Other_Default_Ignorable_Code_Point

// Other_Grapheme_Extend is the set of Unicode characters with property Other_Grapheme_Extend.
var Other_Grapheme_Extend

// Other_ID_Continue is the set of Unicode characters with property Other_ID_Continue.
var Other_ID_Continue

// Other_ID_Start is the set of Unicode characters with property Other_ID_Start.
var Other_ID_Start

// Other_Lowercase is the set of Unicode characters with property Other_Lowercase.
var Other_Lowercase

// Other_Math is the set of Unicode characters with property Other_Math.
var Other_Math

// Other_Uppercase is the set of Unicode characters with property Other_Uppercase.
var Other_Uppercase

// Pattern_Syntax is the set of Unicode characters with property Pattern_Syntax.
var Pattern_Syntax

// Pattern_White_Space is the set of Unicode characters with property Pattern_White_Space.
var Pattern_White_Space

// Prepended_Concatenation_Mark is the set of Unicode characters with property Prepended_Concatenation_Mark.
var Prepended_Concatenation_Mark

// Quotation_Mark is the set of Unicode characters with property Quotation_Mark.
var Quotation_Mark

// Radical is the set of Unicode characters with property Radical.
var Radical

// Regional_Indicator is the set of Unicode characters with property Regional_Indicator.
var Regional_Indicator

// STerm is an alias for Sentence_Terminal.
var STerm

// Sentence_Terminal is the set of Unicode characters with property Sentence_Terminal.
var Sentence_Terminal

// Soft_Dotted is the set of Unicode characters with property Soft_Dotted.
var Soft_Dotted

// Terminal_Punctuation is the set of Unicode characters with property Terminal_Punctuation.
var Terminal_Punctuation

// Unified_Ideograph is the set of Unicode characters with property Unified_Ideograph.
var Unified_Ideograph

// Variation_Selector is the set of Unicode characters with property Variation_Selector.
var Variation_Selector

// White_Space is the set of Unicode characters with property White_Space.
var White_Space

// CaseRanges is the table describing case mappings for all letters with non-self mappings.
var CaseRanges

// FoldCategory maps a category name to a table of code points outside the category that are equivalent under simple case folding to code points inside the category. If there is no entry for a category name, there are no such points.
var FoldCategory

// FoldScript maps a script name to a table of code points outside the script that are equivalent under simple case folding to code points inside the script. If there is no entry for a script name, there are no such points.
var FoldScript
