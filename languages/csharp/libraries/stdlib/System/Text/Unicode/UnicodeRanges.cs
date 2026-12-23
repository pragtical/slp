using System.Text.Unicode;

/// <summary>Provides static properties that return predefined `System.Text.Unicode.UnicodeRange` instances that correspond to blocks from the Unicode specification.</summary>
public class UnicodeRanges {

  /// <summary>Gets a range that consists of the entire Basic Multilingual Plane (BMP), from U+0000 to U+FFFF).</summary>
  /// <returns>A range that consists of the entire BMP.</returns>
  public static UnicodeRange All { get; }

  /// <summary>Gets the Alphabetic Presentation Forms Unicode block (U+FB00-U+FB4F).</summary>
  /// <returns>The Alphabetic Presentation Forms Unicode block (U+FB00-U+FB4F).</returns>
  public static UnicodeRange AlphabeticPresentationForms { get; }

  /// <summary>Gets the Arabic Unicode block (U+0600-U+06FF).</summary>
  /// <returns>The Arabic Unicode block (U+0600-U+06FF).</returns>
  public static UnicodeRange Arabic { get; }

  /// <summary>Gets the Arabic Extended-A Unicode block (U+08A0-U+08FF).</summary>
  /// <returns>The Arabic Extended-A Unicode block (U+08A0-U+08FF).</returns>
  public static UnicodeRange ArabicExtendedA { get; }

  /// <summary>A `System.Text.Unicode.UnicodeRange` corresponding to the 'Arabic Extended-B' Unicode block (U+0870..U+089F).</summary>
  public static UnicodeRange ArabicExtendedB { get; }

  /// <summary>Gets the Arabic Presentation Forms-A Unicode block (U+FB50-U+FDFF).</summary>
  /// <returns>The Arabic Presentation Forms-A Unicode block (U+FB50-U+FDFF).</returns>
  public static UnicodeRange ArabicPresentationFormsA { get; }

  /// <summary>Gets the Arabic Presentation Forms-B Unicode block (U+FE70-U+FEFF).</summary>
  /// <returns>The Arabic Presentation Forms-B Unicode block (U+FE70-U+FEFF).</returns>
  public static UnicodeRange ArabicPresentationFormsB { get; }

  /// <summary>Gets the Arabic Supplement Unicode block (U+0750-U+077F).</summary>
  /// <returns>The Arabic Supplement Unicode block (U+0750-U+077F).</returns>
  public static UnicodeRange ArabicSupplement { get; }

  /// <summary>Gets the Armenian Unicode block (U+0530-U+058F).</summary>
  /// <returns>The Armenian Unicode block (U+0530-U+058F).</returns>
  public static UnicodeRange Armenian { get; }

  /// <summary>Gets the Arrows Unicode block (U+2190-U+21FF).</summary>
  /// <returns>The Arrows Unicode block (U+2190-U+21FF).</returns>
  public static UnicodeRange Arrows { get; }

  /// <summary>Gets the Balinese Unicode block (U+1B00-U+1B7F).</summary>
  /// <returns>The Balinese Unicode block (U+1B00-U+1B7F).</returns>
  public static UnicodeRange Balinese { get; }

  /// <summary>Gets the Bamum Unicode block (U+A6A0-U+A6FF).</summary>
  /// <returns>The Bamum Unicode block (U+A6A0-U+A6FF).</returns>
  public static UnicodeRange Bamum { get; }

  /// <summary>Gets the Basic Latin Unicode block (U+0000-U+007F).</summary>
  /// <returns>The Basic Latin Unicode block (U+0000-U+007F).</returns>
  public static UnicodeRange BasicLatin { get; }

  /// <summary>Gets the Batak Unicode block (U+1BC0-U+1BFF).</summary>
  /// <returns>The Batak Unicode block (U+1BC0-U+1BFF).</returns>
  public static UnicodeRange Batak { get; }

  /// <summary>Gets the Bengali Unicode block (U+0980-U+09FF).</summary>
  /// <returns>The Bengali Unicode block (U+0980-U+09FF).</returns>
  public static UnicodeRange Bengali { get; }

  /// <summary>Gets the Block Elements Unicode block (U+2580-U+259F).</summary>
  /// <returns>The Block Elements Unicode block (U+2580-U+259F).</returns>
  public static UnicodeRange BlockElements { get; }

  /// <summary>Gets the Bopomofo Unicode block (U+3100-U+312F).</summary>
  /// <returns>The Bopomofo Unicode block (U+3105-U+312F).</returns>
  public static UnicodeRange Bopomofo { get; }

  /// <summary>Gets the Bopomofo Extended Unicode block (U+31A0-U+31BF).</summary>
  /// <returns>The Bopomofo Extended Unicode block (U+31A0-U+31BF).</returns>
  public static UnicodeRange BopomofoExtended { get; }

  /// <summary>Gets the Box Drawing Unicode block (U+2500-U+257F).</summary>
  /// <returns>The Box Drawing Unicode block (U+2500-U+257F).</returns>
  public static UnicodeRange BoxDrawing { get; }

  /// <summary>Gets the Braille Patterns Unicode block (U+2800-U+28FF).</summary>
  /// <returns>The Braille Patterns Unicode block (U+2800-U+28FF).</returns>
  public static UnicodeRange BraillePatterns { get; }

  /// <summary>Gets the Buginese Unicode block (U+1A00-U+1A1F).</summary>
  /// <returns>The Buginese Unicode block (U+1A00-U+1A1F).</returns>
  public static UnicodeRange Buginese { get; }

  /// <summary>Gets the Buhid Unicode block (U+1740-U+175F).</summary>
  /// <returns>The Buhid Unicode block (U+1740-U+175F).</returns>
  public static UnicodeRange Buhid { get; }

  /// <summary>Gets the Cham Unicode block (U+AA00-U+AA5F).</summary>
  /// <returns>The Cham Unicode block (U+AA00-U+AA5F).</returns>
  public static UnicodeRange Cham { get; }

  /// <summary>Gets the Cherokee Unicode block (U+13A0-U+13FF).</summary>
  /// <returns>The Cherokee Unicode block (U+13A0-U+13FF).</returns>
  public static UnicodeRange Cherokee { get; }

  /// <summary>Gets the Cherokee Supplement Unicode block (U+AB70-U+ABBF).</summary>
  /// <returns>The Cherokee Supplement Unicode block (U+AB70-U+ABBF).</returns>
  public static UnicodeRange CherokeeSupplement { get; }

  /// <summary>Gets the CJK Compatibility Unicode block (U+3300-U+33FF).</summary>
  /// <returns>The CJK Compatibility Unicode block (U+3300-U+33FF).</returns>
  public static UnicodeRange CjkCompatibility { get; }

  /// <summary>Gets the CJK Compatibility Forms Unicode block (U+FE30-U+FE4F).</summary>
  /// <returns>The CJK Compatibility Forms Unicode block (U+FE30-U+FE4F).</returns>
  public static UnicodeRange CjkCompatibilityForms { get; }

  /// <summary>Gets the CJK Compatibility Ideographs Unicode block (U+F900-U+FAD9).</summary>
  /// <returns>The CJK Compatibility Ideographs Unicode block (U+F900-U+FAD9).</returns>
  public static UnicodeRange CjkCompatibilityIdeographs { get; }

  /// <summary>Gets the CJK Radicals Supplement Unicode block (U+2E80-U+2EFF).</summary>
  /// <returns>The CJK Radicals Supplement Unicode block (U+2E80-U+2EFF).</returns>
  public static UnicodeRange CjkRadicalsSupplement { get; }

  /// <summary>Gets the CJK Strokes Unicode block (U+31C0-U+31EF).</summary>
  /// <returns>The CJK Strokes Unicode block (U+31C0-U+31EF).</returns>
  public static UnicodeRange CjkStrokes { get; }

  /// <summary>Gets the CJK Symbols and Punctuation Unicode block (U+3000-U+303F).</summary>
  /// <returns>The CJK Symbols and Punctuation Unicode block (U+3000-U+303F).</returns>
  public static UnicodeRange CjkSymbolsandPunctuation { get; }

  /// <summary>Gets the CJK Unified Ideographs Unicode block (U+4E00-U+9FCC).</summary>
  /// <returns>The CJK Unified Ideographs Unicode block (U+4E00-U+9FCC).</returns>
  public static UnicodeRange CjkUnifiedIdeographs { get; }

  /// <summary>Gets the CJK Unitied Ideographs Extension A Unicode block (U+3400-U+4DB5).</summary>
  /// <returns>The CJK Unitied Ideographs Extension A Unicode block (U+3400-U+4DB5).</returns>
  public static UnicodeRange CjkUnifiedIdeographsExtensionA { get; }

  /// <summary>Gets the Combining Diacritical Marks Unicode block (U+0300-U+036F).</summary>
  /// <returns>The Combining Diacritical Marks Unicode block (U+0300-U+036F).</returns>
  public static UnicodeRange CombiningDiacriticalMarks { get; }

  /// <summary>Gets the Combining Diacritical Marks Extended Unicode block (U+1AB0-U+1AFF).</summary>
  /// <returns>The Combining Diacritical Marks Extended Unicode block (U+1AB0-U+1AFF).</returns>
  public static UnicodeRange CombiningDiacriticalMarksExtended { get; }

  /// <summary>Gets the Combining Diacritical Marks for Symbols Unicode block (U+20D0-U+20FF).</summary>
  /// <returns>The Combining Diacritical Marks for Symbols Unicode block (U+20D0-U+20FF).</returns>
  public static UnicodeRange CombiningDiacriticalMarksforSymbols { get; }

  /// <summary>Gets the Combining Diacritical Marks Supplement Unicode block (U+1DC0-U+1DFF).</summary>
  /// <returns>The Combining Diacritical Marks Supplement Unicode block (U+1DC0-U+1DFF).</returns>
  public static UnicodeRange CombiningDiacriticalMarksSupplement { get; }

  /// <summary>Gets the Combining Half Marks Unicode block (U+FE20-U+FE2F).</summary>
  /// <returns>The Combining Half Marks Unicode block (U+FE20-U+FE2F).</returns>
  public static UnicodeRange CombiningHalfMarks { get; }

  /// <summary>Gets the Common Indic Number Forms Unicode block (U+A830-U+A83F).</summary>
  /// <returns>The Common Indic Number Forms Unicode block (U+A830-U+A83F).</returns>
  public static UnicodeRange CommonIndicNumberForms { get; }

  /// <summary>Gets the Control Pictures Unicode block (U+2400-U+243F).</summary>
  /// <returns>The Control Pictures Unicode block (U+2400-U+243F).</returns>
  public static UnicodeRange ControlPictures { get; }

  /// <summary>Gets the Coptic Unicode block (U+2C80-U+2CFF).</summary>
  /// <returns>The Coptic Unicode block (U+2C80-U+2CFF).</returns>
  public static UnicodeRange Coptic { get; }

  /// <summary>Gets the Currency Symbols Unicode block (U+20A0-U+20CF).</summary>
  /// <returns>The Currency Symbols Unicode block (U+20A0-U+20CF).</returns>
  public static UnicodeRange CurrencySymbols { get; }

  /// <summary>Gets the Cyrillic Unicode block (U+0400-U+04FF).</summary>
  /// <returns>The Cyrillic Unicode block (U+0400-U+04FF).</returns>
  public static UnicodeRange Cyrillic { get; }

  /// <summary>Gets the Cyrillic Extended-A Unicode block (U+2DE0-U+2DFF).</summary>
  /// <returns>The Cyrillic Extended-A Unicode block (U+2DE0-U+2DFF).</returns>
  public static UnicodeRange CyrillicExtendedA { get; }

  /// <summary>Gets the Cyrillic Extended-B Unicode block (U+A640-U+A69F).</summary>
  /// <returns>The Cyrillic Extended-B Unicode block (U+A640-U+A69F).</returns>
  public static UnicodeRange CyrillicExtendedB { get; }

  /// <summary>A `System.Text.Unicode.UnicodeRange` corresponding to the 'Cyrillic Extended-C' Unicode block (U+1C80..U+1C8F).</summary>
  public static UnicodeRange CyrillicExtendedC { get; }

  /// <summary>Gets the Cyrillic Supplement Unicode block (U+0500-U+052F).</summary>
  /// <returns>The Cyrillic Supplement Unicode block (U+0500-U+052F).</returns>
  public static UnicodeRange CyrillicSupplement { get; }

  /// <summary>Gets the Devangari Unicode block (U+0900-U+097F).</summary>
  /// <returns>The Devangari Unicode block (U+0900-U+097F).</returns>
  public static UnicodeRange Devanagari { get; }

  /// <summary>Gets the Devanagari Extended Unicode block (U+A8E0-U+A8FF).</summary>
  /// <returns>The Devanagari Extended Unicode block (U+A8E0-U+A8FF).</returns>
  public static UnicodeRange DevanagariExtended { get; }

  /// <summary>Gets the Dingbats Unicode block (U+2700-U+27BF).</summary>
  /// <returns>The Dingbats Unicode block (U+2700-U+27BF).</returns>
  public static UnicodeRange Dingbats { get; }

  /// <summary>Gets the Enclosed Alphanumerics Unicode block (U+2460-U+24FF).</summary>
  /// <returns>The Enclosed Alphanumerics Unicode block (U+2460-U+24FF).</returns>
  public static UnicodeRange EnclosedAlphanumerics { get; }

  /// <summary>Gets the Enclosed CJK Letters and Months Unicode block (U+3200-U+32FF).</summary>
  /// <returns>The Enclosed CJK Letters and Months Unicode block (U+3200-U+32FF).</returns>
  public static UnicodeRange EnclosedCjkLettersandMonths { get; }

  /// <summary>Gets the Ethiopic Unicode block (U+1200-U+137C).</summary>
  /// <returns>The Ethiopic Unicode block (U+1200-U+137C).</returns>
  public static UnicodeRange Ethiopic { get; }

  /// <summary>Gets the Ethipic Extended Unicode block (U+2D80-U+2DDF).</summary>
  /// <returns>The Ethipic Extended Unicode block (U+2D80-U+2DDF).</returns>
  public static UnicodeRange EthiopicExtended { get; }

  /// <summary>Gets the Ethiopic Extended-A Unicode block (U+AB00-U+AB2F).</summary>
  /// <returns>The Ethiopic Extended-A Unicode block (U+AB00-U+AB2F).</returns>
  public static UnicodeRange EthiopicExtendedA { get; }

  /// <summary>Gets the Ethiopic Supplement Unicode block (U+1380-U+1399).</summary>
  /// <returns>The Ethiopic Supplement Unicode block (U+1380-U+1399).</returns>
  public static UnicodeRange EthiopicSupplement { get; }

  /// <summary>Gets the General Punctuation Unicode block (U+2000-U+206F).</summary>
  /// <returns>The General Punctuation Unicode block (U+2000-U+206F).</returns>
  public static UnicodeRange GeneralPunctuation { get; }

  /// <summary>Gets the Geometric Shapes Unicode block (U+25A0-U+25FF).</summary>
  /// <returns>The Geometric Shapes Unicode block (U+25A0-U+25FF).</returns>
  public static UnicodeRange GeometricShapes { get; }

  /// <summary>Gets the Georgian Unicode block (U+10A0-U+10FF).</summary>
  /// <returns>The Georgian Unicode block (U+10A0-U+10FF).</returns>
  public static UnicodeRange Georgian { get; }

  /// <summary>A `System.Text.Unicode.UnicodeRange` corresponding to the 'Georgian Extended' Unicode block (U+1C90..U+1CBF).</summary>
  public static UnicodeRange GeorgianExtended { get; }

  /// <summary>Gets the Georgian Supplement Unicode block (U+2D00-U+2D2F).</summary>
  /// <returns>The Georgian Supplement Unicode block (U+2D00-U+2D2F).</returns>
  public static UnicodeRange GeorgianSupplement { get; }

  /// <summary>Gets the Glagolitic Unicode block (U+2C00-U+2C5F).</summary>
  /// <returns>The Glagolitic Unicode block (U+2C00-U+2C5F).</returns>
  public static UnicodeRange Glagolitic { get; }

  /// <summary>Gets the Greek and Coptic Unicode block (U+0370-U+03FF).</summary>
  /// <returns>The Greek and Coptic Unicode block (U+0370-U+03FF).</returns>
  public static UnicodeRange GreekandCoptic { get; }

  /// <summary>Gets the Greek Extended Unicode block (U+1F00-U+1FFF).</summary>
  /// <returns>The Greek Extended Unicode block (U+1F00-U+1FFF).</returns>
  public static UnicodeRange GreekExtended { get; }

  /// <summary>Gets the Gujarti Unicode block (U+0A81-U+0AFF).</summary>
  /// <returns>The Gujarti Unicode block (U+0A81-U+0AFF).</returns>
  public static UnicodeRange Gujarati { get; }

  /// <summary>Gets the Gurmukhi Unicode block (U+0A01-U+0A7F).</summary>
  /// <returns>The Gurmukhi Unicode block (U+0A01-U+0A7F).</returns>
  public static UnicodeRange Gurmukhi { get; }

  /// <summary>Gets the Halfwidth and Fullwidth Forms Unicode block (U+FF00-U+FFEE).</summary>
  /// <returns>The Halfwidth and Fullwidth Forms Unicode block (U+FF00-U+FFEE).</returns>
  public static UnicodeRange HalfwidthandFullwidthForms { get; }

  /// <summary>Gets the Hangul Compatibility Jamo Unicode block (U+3131-U+318F).</summary>
  /// <returns>The Hangul Compatibility Jamo Unicode block (U+3131-U+318F).</returns>
  public static UnicodeRange HangulCompatibilityJamo { get; }

  /// <summary>Gets the Hangul Jamo Unicode block (U+1100-U+11FF).</summary>
  /// <returns>The Hangul Jamo Unicode block (U+1100-U+11FF).</returns>
  public static UnicodeRange HangulJamo { get; }

  /// <summary>Gets the Hangul Jamo Extended-A Unicode block (U+A960-U+A9F).</summary>
  /// <returns>The Hangul Jamo Extended-A Unicode block (U+A960-U+A97F).</returns>
  public static UnicodeRange HangulJamoExtendedA { get; }

  /// <summary>Gets the Hangul Jamo Extended-B Unicode block (U+D7B0-U+D7FF).</summary>
  /// <returns>The Hangul Jamo Extended-B Unicode block (U+D7B0-U+D7FF).</returns>
  public static UnicodeRange HangulJamoExtendedB { get; }

  /// <summary>Gets the Hangul Syllables Unicode block (U+AC00-U+D7AF).</summary>
  /// <returns>The Hangul Syllables Unicode block (U+AC00-U+D7AF).</returns>
  public static UnicodeRange HangulSyllables { get; }

  /// <summary>Gets the Hanunoo Unicode block (U+1720-U+173F).</summary>
  /// <returns>The Hanunoo Unicode block (U+1720-U+173F).</returns>
  public static UnicodeRange Hanunoo { get; }

  /// <summary>Gets the Hebrew Unicode block (U+0590-U+05FF).</summary>
  /// <returns>The Hebrew Unicode block (U+0590-U+05FF).</returns>
  public static UnicodeRange Hebrew { get; }

  /// <summary>Gets the Hiragana Unicode block (U+3040-U+309F).</summary>
  /// <returns>The Hiragana Unicode block (U+3040-U+309F).</returns>
  public static UnicodeRange Hiragana { get; }

  /// <summary>Gets the Ideographic Description Characters Unicode block (U+2FF0-U+2FFF).</summary>
  /// <returns>The Ideographic Description Characters Unicode block (U+2FF0-U+2FFF).</returns>
  public static UnicodeRange IdeographicDescriptionCharacters { get; }

  /// <summary>Gets the IPA Extensions Unicode block (U+0250-U+02AF).</summary>
  /// <returns>The IPA Extensions Unicode block (U+0250-U+02AF).</returns>
  public static UnicodeRange IpaExtensions { get; }

  /// <summary>Gets the Javanese Unicode block (U+A980-U+A9DF).</summary>
  /// <returns>The Javanese Unicode block (U+A980-U+A9DF).</returns>
  public static UnicodeRange Javanese { get; }

  /// <summary>Gets the Kanbun Unicode block (U+3190-U+319F).</summary>
  /// <returns>The Kanbun Unicode block (U+3190-U+319F).</returns>
  public static UnicodeRange Kanbun { get; }

  /// <summary>Gets the Kangxi Radicals Supplement Unicode block (U+2F00-U+2FDF).</summary>
  /// <returns>The Kangxi Radicals Supplement Unicode block (U+2F00-U+2FDF).</returns>
  public static UnicodeRange KangxiRadicals { get; }

  /// <summary>Gets the Kannada Unicode block (U+0C81-U+0CFF).</summary>
  /// <returns>The Kannada Unicode block (U+0C81-U+0CFF).</returns>
  public static UnicodeRange Kannada { get; }

  /// <summary>Gets the Katakana Unicode block (U+30A0-U+30FF).</summary>
  /// <returns>The Katakana Unicode block (U+30A0-U+30FF).</returns>
  public static UnicodeRange Katakana { get; }

  /// <summary>Gets the Katakana Phonetic Extensions Unicode block (U+31F0-U+31FF).</summary>
  /// <returns>The Katakana Phonetic Extensions Unicode block (U+31F0-U+31FF).</returns>
  public static UnicodeRange KatakanaPhoneticExtensions { get; }

  /// <summary>Gets the Kayah Li Unicode block (U+A900-U+A92F).</summary>
  /// <returns>The Kayah Li Unicode block (U+A900-U+A92F).</returns>
  public static UnicodeRange KayahLi { get; }

  /// <summary>Gets the Khmer Unicode block (U+1780-U+17FF).</summary>
  /// <returns>The Khmer Unicode block (U+1780-U+17FF).</returns>
  public static UnicodeRange Khmer { get; }

  /// <summary>Gets the Khmer Symbols Unicode block (U+19E0-U+19FF).</summary>
  /// <returns>The Khmer Symbols Unicode block (U+19E0-U+19FF).</returns>
  public static UnicodeRange KhmerSymbols { get; }

  /// <summary>Gets the Lao Unicode block (U+0E80-U+0EDF).</summary>
  /// <returns>The Lao Unicode block (U+0E80-U+0EDF).</returns>
  public static UnicodeRange Lao { get; }

  /// <summary>Gets the Latin-1 Supplement Unicode block (U+0080-U+00FF).</summary>
  /// <returns>The Latin-1 Supplement Unicode block (U+0080-U+00FF).</returns>
  public static UnicodeRange Latin1Supplement { get; }

  /// <summary>Gets the Latin Extended-A Unicode block (U+0100-U+017F).</summary>
  /// <returns>The Latin Extended-A Unicode block (U+0100-U+017F).</returns>
  public static UnicodeRange LatinExtendedA { get; }

  /// <summary>Gets the Latin Extended Additional Unicode block (U+1E00-U+1EFF).</summary>
  /// <returns>The Latin Extended Additional Unicode block (U+1E00-U+1EFF).</returns>
  public static UnicodeRange LatinExtendedAdditional { get; }

  /// <summary>Gets the Latin Extended-B Unicode block (U+0180-U+024F).</summary>
  /// <returns>The Latin Extended-B Unicode block (U+0180-U+024F).</returns>
  public static UnicodeRange LatinExtendedB { get; }

  /// <summary>Gets the Latin Extended-C Unicode block (U+2C60-U+2C7F).</summary>
  /// <returns>The Latin Extended-C Unicode block (U+2C60-U+2C7F).</returns>
  public static UnicodeRange LatinExtendedC { get; }

  /// <summary>Gets the Latin Extended-D Unicode block (U+A720-U+A7FF).</summary>
  /// <returns>The Latin Extended-D Unicode block (U+A720-U+A7FF).</returns>
  public static UnicodeRange LatinExtendedD { get; }

  /// <summary>Gets the Latin Extended-E Unicode block (U+AB30-U+AB6F).</summary>
  /// <returns>The Latin Extended-E Unicode block (U+AB30-U+AB6F).</returns>
  public static UnicodeRange LatinExtendedE { get; }

  /// <summary>Gets the Lepcha Unicode block (U+1C00-U+1C4F).</summary>
  /// <returns>The Lepcha Unicode block (U+1C00-U+1C4F).</returns>
  public static UnicodeRange Lepcha { get; }

  /// <summary>Gets the Letterlike Symbols Unicode block (U+2100-U+214F).</summary>
  /// <returns>The Letterlike Symbols Unicode block (U+2100-U+214F).</returns>
  public static UnicodeRange LetterlikeSymbols { get; }

  /// <summary>Gets the Limbu Unicode block (U+1900-U+194F).</summary>
  /// <returns>The Limbu Unicode block (U+1900-U+194F).</returns>
  public static UnicodeRange Limbu { get; }

  /// <summary>Gets the Lisu Unicode block (U+A4D0-U+A4FF).</summary>
  /// <returns>The Lisu Unicode block (U+A4D0-U+A4FF).</returns>
  public static UnicodeRange Lisu { get; }

  /// <summary>Gets the Malayalam Unicode block (U+0D00-U+0D7F).</summary>
  /// <returns>The Malayalam Unicode block (U+0D00-U+0D7F).</returns>
  public static UnicodeRange Malayalam { get; }

  /// <summary>Gets the Mandaic Unicode block (U+0840-U+085F).</summary>
  /// <returns>The Mandaic Unicode block (U+0840-U+085F).</returns>
  public static UnicodeRange Mandaic { get; }

  /// <summary>Gets the Mathematical Operators Unicode block (U+2200-U+22FF).</summary>
  /// <returns>The Mathematical Operators Unicode block (U+2200-U+22FF).</returns>
  public static UnicodeRange MathematicalOperators { get; }

  /// <summary>Gets the Meetei Mayek Unicode block (U+ABC0-U+ABFF).</summary>
  /// <returns>The Meetei Mayek Unicode block (U+ABC0-U+ABFF).</returns>
  public static UnicodeRange MeeteiMayek { get; }

  /// <summary>Gets the Meetei Mayek Extensions Unicode block (U+AAE0-U+AAFF).</summary>
  /// <returns>The Meetei Mayek Extensions Unicode block (U+AAE0-U+AAFF).</returns>
  public static UnicodeRange MeeteiMayekExtensions { get; }

  /// <summary>Gets the Miscellaneous Mathematical Symbols-A Unicode block (U+27C0-U+27EF).</summary>
  /// <returns>The Miscellaneous Mathematical Symbols-A Unicode block (U+27C0-U+27EF).</returns>
  public static UnicodeRange MiscellaneousMathematicalSymbolsA { get; }

  /// <summary>Gets the Miscellaneous Mathematical Symbols-B Unicode block (U+2980-U+29FF).</summary>
  /// <returns>The Miscellaneous Mathematical Symbols-B Unicode block (U+2980-U+29FF).</returns>
  public static UnicodeRange MiscellaneousMathematicalSymbolsB { get; }

  /// <summary>Gets the Miscellaneous Symbols Unicode block (U+2600-U+26FF).</summary>
  /// <returns>The Miscellaneous Symbols Unicode block (U+2600-U+26FF).</returns>
  public static UnicodeRange MiscellaneousSymbols { get; }

  /// <summary>Gets the Miscellaneous Symbols and Arrows Unicode block (U+2B00-U+2BFF).</summary>
  /// <returns>The Miscellaneous Symbols and Arrows Unicode block (U+2B00-U+2BFF).</returns>
  public static UnicodeRange MiscellaneousSymbolsandArrows { get; }

  /// <summary>Gets the Miscellaneous Technical Unicode block (U+2300-U+23FF).</summary>
  /// <returns>The Miscellaneous Technical Unicode block (U+2300-U+23FF).</returns>
  public static UnicodeRange MiscellaneousTechnical { get; }

  /// <summary>Gets the Modifier Tone Letters Unicode block (U+A700-U+A71F).</summary>
  /// <returns>The Modifier Tone Letters Unicode block (U+A700-U+A71F).</returns>
  public static UnicodeRange ModifierToneLetters { get; }

  /// <summary>Gets the Mongolian Unicode block (U+1800-U+18AF).</summary>
  /// <returns>The Mongolian Unicode block (U+1800-U+18AF).</returns>
  public static UnicodeRange Mongolian { get; }

  /// <summary>Gets the Myanmar Unicode block (U+1000-U+109F).</summary>
  /// <returns>The Myanmar Unicode block (U+1000-U+109F).</returns>
  public static UnicodeRange Myanmar { get; }

  /// <summary>Gets the Myanmar Extended-A Unicode block (U+AA60-U+AA7F).</summary>
  /// <returns>The Myanmar Extended-A Unicode block (U+AA60-U+AA7F).</returns>
  public static UnicodeRange MyanmarExtendedA { get; }

  /// <summary>Gets the Myanmar Extended-B Unicode block (U+A9E0-U+A9FF).</summary>
  /// <returns>The Myanmar Extended-B Unicode block (U+A9E0-U+A9FF).</returns>
  public static UnicodeRange MyanmarExtendedB { get; }

  /// <summary>Gets the New Tai Lue Unicode block (U+1980-U+19DF).</summary>
  /// <returns>The New Tai Lue Unicode block (U+1980-U+19DF).</returns>
  public static UnicodeRange NewTaiLue { get; }

  /// <summary>Gets the NKo Unicode block (U+07C0-U+07FF).</summary>
  /// <returns>The NKo Unicode block (U+07C0-U+07FF).</returns>
  public static UnicodeRange NKo { get; }

  /// <summary>Gets an empty Unicode range.</summary>
  /// <returns>A Unicode range with no elements.</returns>
  public static UnicodeRange None { get; }

  /// <summary>Gets the Number Forms Unicode block (U+2150-U+218F).</summary>
  /// <returns>The Number Forms Unicode block (U+2150-U+218F).</returns>
  public static UnicodeRange NumberForms { get; }

  /// <summary>Gets the Ogham Unicode block (U+1680-U+169F).</summary>
  /// <returns>The Ogham Unicode block (U+1680-U+169F).</returns>
  public static UnicodeRange Ogham { get; }

  /// <summary>Gets the Ol Chiki Unicode block (U+1C50-U+1C7F).</summary>
  /// <returns>The Ol Chiki Unicode block (U+1C50-U+1C7F).</returns>
  public static UnicodeRange OlChiki { get; }

  /// <summary>Gets the Optical Character Recognition Unicode block (U+2440-U+245F).</summary>
  /// <returns>The Optical Character Recognition Unicode block (U+2440-U+245F).</returns>
  public static UnicodeRange OpticalCharacterRecognition { get; }

  /// <summary>Gets the Oriya Unicode block (U+0B00-U+0B7F).</summary>
  /// <returns>The Oriya Unicode block (U+0B00-U+0B7F).</returns>
  public static UnicodeRange Oriya { get; }

  /// <summary>Gets the Phags-pa Unicode block (U+A840-U+A87F).</summary>
  /// <returns>The Phags-pa Unicode block (U+A840-U+A87F).</returns>
  public static UnicodeRange Phagspa { get; }

  /// <summary>Gets the Phonetic Extensions Unicode block (U+1D00-U+1D7F).</summary>
  /// <returns>The Phonetic Extensions Unicode block (U+1D00-U+1D7F).</returns>
  public static UnicodeRange PhoneticExtensions { get; }

  /// <summary>Gets the Phonetic Extensions Supplement Unicode block (U+1D80-U+1DBF).</summary>
  /// <returns>The Phonetic Extensions Supplement Unicode block (U+1D80-U+1DBF).</returns>
  public static UnicodeRange PhoneticExtensionsSupplement { get; }

  /// <summary>Gets the Rejang Unicode block (U+A930-U+A95F).</summary>
  /// <returns>The Rejang Unicode block (U+A930-U+A95F).</returns>
  public static UnicodeRange Rejang { get; }

  /// <summary>Gets the Runic Unicode block (U+16A0-U+16FF).</summary>
  /// <returns>The Runic Unicode block (U+16A0-U+16FF).</returns>
  public static UnicodeRange Runic { get; }

  /// <summary>Gets the Samaritan Unicode block (U+0800-U+083F).</summary>
  /// <returns>The Samaritan Unicode block (U+0800-U+083F).</returns>
  public static UnicodeRange Samaritan { get; }

  /// <summary>Gets the Saurashtra Unicode block (U+A880-U+A8DF).</summary>
  /// <returns>The Saurashtra Unicode block (U+A880-U+A8DF).</returns>
  public static UnicodeRange Saurashtra { get; }

  /// <summary>Gets the Sinhala Unicode block (U+0D80-U+0DFF).</summary>
  /// <returns>The Sinhala Unicode block (U+0D80-U+0DFF).</returns>
  public static UnicodeRange Sinhala { get; }

  /// <summary>Gets the Small Form Variants Unicode block (U+FE50-U+FE6F).</summary>
  /// <returns>The Small Form Variants Unicode block (U+FE50-U+FE6F).</returns>
  public static UnicodeRange SmallFormVariants { get; }

  /// <summary>Gets the Spacing Modifier Letters Unicode block (U+02B0-U+02FF).</summary>
  /// <returns>The Spacing Modifier Letters Unicode block (U+02B0-U+02FF).</returns>
  public static UnicodeRange SpacingModifierLetters { get; }

  /// <summary>Gets the Specials Unicode block (U+FFF0-U+FFFF).</summary>
  /// <returns>The Specials Unicode block (U+FFF0-U+FFFF).</returns>
  public static UnicodeRange Specials { get; }

  /// <summary>Gets the Sundanese Unicode block (U+1B80-U+1BBF).</summary>
  /// <returns>The Sundanese Unicode block (U+1B80-U+1BBF).</returns>
  public static UnicodeRange Sundanese { get; }

  /// <summary>Gets the Sundanese Supplement Unicode block (U+1CC0-U+1CCF).</summary>
  /// <returns>The Sundanese Supplement Unicode block (U+1CC0-U+1CCF).</returns>
  public static UnicodeRange SundaneseSupplement { get; }

  /// <summary>Gets the Superscripts and Subscripts Unicode block (U+2070-U+209F).</summary>
  /// <returns>The Superscripts and Subscripts Unicode block (U+2070-U+209F).</returns>
  public static UnicodeRange SuperscriptsandSubscripts { get; }

  /// <summary>Gets the Supplemental Arrows-A Unicode block (U+27F0-U+27FF).</summary>
  /// <returns>The Supplemental Arrows-A Unicode block (U+27F0-U+27FF).</returns>
  public static UnicodeRange SupplementalArrowsA { get; }

  /// <summary>Gets the Supplemental Arrows-B Unicode block (U+2900-U+297F).</summary>
  /// <returns>The Supplemental Arrows-B Unicode block (U+2900-U+297F).</returns>
  public static UnicodeRange SupplementalArrowsB { get; }

  /// <summary>Gets the Supplemental Mathematical Operators Unicode block (U+2A00-U+2AFF).</summary>
  /// <returns>The Supplemental Mathematical Operators Unicode block (U+2A00-U+2AFF).</returns>
  public static UnicodeRange SupplementalMathematicalOperators { get; }

  /// <summary>Gets the Supplemental Punctuation Unicode block (U+2E00-U+2E7F).</summary>
  /// <returns>The Supplemental Punctuation Unicode block (U+2E00-U+2E7F).</returns>
  public static UnicodeRange SupplementalPunctuation { get; }

  /// <summary>Gets the Syloti Nagri Unicode block (U+A800-U+A82F).</summary>
  /// <returns>The Syloti Nagri Unicode block (U+A800-U+A82F).</returns>
  public static UnicodeRange SylotiNagri { get; }

  /// <summary>Gets the Syriac Unicode block (U+0700-U+074F).</summary>
  /// <returns>The Syriac Unicode block (U+0700-U+074F).</returns>
  public static UnicodeRange Syriac { get; }

  /// <summary>A `System.Text.Unicode.UnicodeRange` corresponding to the 'Syriac Supplement' Unicode block (U+0860..U+086F).</summary>
  public static UnicodeRange SyriacSupplement { get; }

  /// <summary>Gets the Tagalog Unicode block (U+1700-U+171F).</summary>
  /// <returns>The Tagalog Unicode block (U+1700-U+171F).</returns>
  public static UnicodeRange Tagalog { get; }

  /// <summary>Gets the Tagbanwa Unicode block (U+1760-U+177F).</summary>
  /// <returns>The Tagbanwa Unicode block (U+1760-U+177F).</returns>
  public static UnicodeRange Tagbanwa { get; }

  /// <summary>Gets the Tai Le Unicode block (U+1950-U+197F).</summary>
  /// <returns>The Tai Le Unicode block (U+1950-U+197F).</returns>
  public static UnicodeRange TaiLe { get; }

  /// <summary>Gets the Tai Tham Unicode block (U+1A20-U+1AAF).</summary>
  /// <returns>The Tai Tham Unicode block (U+1A20-U+1AAF).</returns>
  public static UnicodeRange TaiTham { get; }

  /// <summary>Gets the Tai Viet Unicode block (U+AA80-U+AADF).</summary>
  /// <returns>The Tai Viet Unicode block (U+AA80-U+AADF).</returns>
  public static UnicodeRange TaiViet { get; }

  /// <summary>Gets the Tamil Unicode block (U+0B80-U+0BFF).</summary>
  /// <returns>The Tamil Unicode block (U+0B82-U+0BFA).</returns>
  public static UnicodeRange Tamil { get; }

  /// <summary>Gets the Telugu Unicode block (U+0C00-U+0C7F).</summary>
  /// <returns>The Telugu Unicode block (U+0C00-U+0C7F).</returns>
  public static UnicodeRange Telugu { get; }

  /// <summary>Gets the Thaana Unicode block (U+0780-U+07BF).</summary>
  /// <returns>The Thaana Unicode block (U+0780-U+07BF).</returns>
  public static UnicodeRange Thaana { get; }

  /// <summary>Gets the Thai Unicode block (U+0E00-U+0E7F).</summary>
  /// <returns>The Thai Unicode block (U+0E00-U+0E7F).</returns>
  public static UnicodeRange Thai { get; }

  /// <summary>Gets the Tibetan Unicode block (U+0F00-U+0FFF).</summary>
  /// <returns>The Tibetan Unicode block (U+0F00-U+0FFF).</returns>
  public static UnicodeRange Tibetan { get; }

  /// <summary>Gets the Tifinagh Unicode block (U+2D30-U+2D7F).</summary>
  /// <returns>The Tifinagh Unicode block (U+2D30-U+2D7F).</returns>
  public static UnicodeRange Tifinagh { get; }

  /// <summary>Gets the Unified Canadian Aboriginal Syllabics Unicode block (U+1400-U+167F).</summary>
  /// <returns>The Unified Canadian Aboriginal Syllabics Unicode block (U+1400-U+167F).</returns>
  public static UnicodeRange UnifiedCanadianAboriginalSyllabics { get; }

  /// <summary>Gets the Unified Canadian Aboriginal Syllabics Extended Unicode block (U+18B0-U+18FF).</summary>
  /// <returns>The Unified Canadian Aboriginal Syllabics Extended Unicode block (U+18B0-U+18FF).</returns>
  public static UnicodeRange UnifiedCanadianAboriginalSyllabicsExtended { get; }

  /// <summary>Gets the Vai Unicode block (U+A500-U+A63F).</summary>
  /// <returns>The Vai Unicode block (U+A500-U+A63F).</returns>
  public static UnicodeRange Vai { get; }

  /// <summary>Gets the Variation Selectors Unicode block (U+FE00-U+FE0F).</summary>
  /// <returns>The Variation Selectors Unicode block (U+FE00-U+FE0F).</returns>
  public static UnicodeRange VariationSelectors { get; }

  /// <summary>Gets the Vedic Extensions Unicode block (U+1CD0-U+1CFF).</summary>
  /// <returns>The Vedic Extensions Unicode block (U+1CD0-U+1CFF).</returns>
  public static UnicodeRange VedicExtensions { get; }

  /// <summary>Gets the Vertical Forms Unicode block (U+FE10-U+FE1F).</summary>
  /// <returns>The Vertical Forms Unicode block (U+FE10-U+FE1F).</returns>
  public static UnicodeRange VerticalForms { get; }

  /// <summary>Gets the Yijing Hexagram Symbols Unicode block (U+4DC0-U+4DFF).</summary>
  /// <returns>The Yijing Hexagram Symbols Unicode block (U+4DC0-U+4DFF).</returns>
  public static UnicodeRange YijingHexagramSymbols { get; }

  /// <summary>Gets the Yi Radicals Unicode block (U+A490-U+A4CF).</summary>
  /// <returns>The Yi Radicals Unicode block (U+A490-U+A4CF).</returns>
  public static UnicodeRange YiRadicals { get; }

  /// <summary>Gets the Yi Syllables Unicode block (U+A000-U+A48F).</summary>
  /// <returns>The Yi Syllables Unicode block (U+A000-U+A48F).</returns>
  public static UnicodeRange YiSyllables { get; }
}
