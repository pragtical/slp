#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSLinguisticTagger`. Include `<Foundation/Foundation.h>`.
@interface NSLinguisticTagger : NSObject

  /// Returns all available tag schemes for a specific language.
  + (NSArray *)availableTagSchemesForLanguage: (NSString *)language;

  /// Returns all available tag schemes for the specified unit and language.
  + (NSArray *)availableTagSchemesForUnit: (NSLinguisticTaggerUnit)unit language: (NSString *)language;

  /// Returns the dominant language for a given string.
  + (NSString *)dominantLanguageForString: (NSString *)string;

  /// Enumerates tags for a string over a range using a block.
  + (void)enumerateTagsForString: (NSString *)string range: (NSRange)range unit: (NSLinguisticTaggerUnit)unit scheme: (NSLinguisticTagScheme)scheme options: (NSLinguisticTaggerOptions)options orthography: (NSOrthography *)orthography usingBlock: (GSLinguisticTagRangeBoolBlock)block;

  /// Returns the tag for a character index in a string.
  + (NSLinguisticTag)tagForString: (NSString *)string atIndex: (NSUInteger)charIndex unit: (NSLinguisticTaggerUnit)unit scheme: (NSLinguisticTagScheme)scheme orthography: (NSOrthography *)orthography tokenRange: (NSRangePointer)tokenRange;

  /// Returns tags for a string in a range with optional token ranges.
  + (NSArray *)tagsForString: (NSString *)string range: (NSRange)range unit: (NSLinguisticTaggerUnit)unit scheme: (NSLinguisticTagScheme)scheme options: (NSLinguisticTaggerOptions)options orthography: (NSOrthography *)orthography tokenRanges: (NSArray **)tokenRanges;

  /// Returns the dominant language of the text.
  - (NSString *)dominantLanguage;

  /// Enumerate over the tags in range, using tagScheme, with opts, execute block for each iteration.
  - (void)enumerateTagsInRange: (NSRange)range scheme: (NSLinguisticTagScheme)tagScheme options: (NSLinguisticTaggerOptions)opts usingBlock: (GSLinguisticTagRangeRangeBoolBlock)block;

  /// Enumerates tags over a range using a second block type (for finer control).
  - (void)enumerateTagsInRange: (NSRange)range unit: (NSLinguisticTaggerUnit)unit scheme: (NSLinguisticTagScheme)scheme options: (NSLinguisticTaggerOptions)options usingBlock: (GSLinguisticTagRangeBoolBlock)block;

  /// Initializes a tagger with the given linguistic tag schemes and options.
  - (instancetype)initWithTagSchemes: (NSArray *)tagSchemes options: (NSUInteger)opts;

  /// Returns the orthography at a specific character index and the effective range.
  - (NSOrthography *)orthographyAtIndex: (NSUInteger)charIndex effectiveRange: (NSRangePointer)effectiveRange;

  /// Returns the possible tags at a character index and their scores.
  - (NSArray *)possibleTagsAtIndex: (NSUInteger)charIndex scheme: (NSString *)tagScheme tokenRange: (NSRangePointer)tokenRange sentenceRange: (NSRangePointer)sentenceRange scores: (NSArray **)scores;

  /// Returns the sentence range encompassing the given range.
  - (NSRange)sentenceRangeForRange: (NSRange)range;

  /// Assigns a custom orthography object for the specified range.
  - (void)setOrthography: (NSOrthography *)orthography range: (NSRange)range;

  /// Sets the string to be tagged.
  - (void)setString: (NSString *)string;

  /// Gets the string to be tagged.
  - (NSString *)string;

  /// Informs the tagger that a portion of the string has been edited.
  - (void)stringEditedInRange: (NSRange)newRange changeInLength: (NSInteger)delta;

  /// return the NSLinguisticTag starting at charIndex, with the given scheme and within tokenRange, also return sentenceRange;
  - (NSLinguisticTag)tagAtIndex: (NSUInteger)charIndex scheme: (NSLinguisticTagScheme)scheme tokenRange: (NSRangePointer)tokenRange sentenceRange: (NSRangePointer)sentenceRange;

  /// Returns the tag at a character index and provides the token and sentence ranges.
  - (NSLinguisticTag)tagAtIndex: (NSUInteger)charIndex unit: (NSLinguisticTaggerUnit)unit scheme: (NSLinguisticTagScheme)scheme tokenRange: (NSRangePointer)tokenRange;

  /// Returns the list of tag schemes used by this tagger.
  - (NSArray *)tagSchemes;

  /// Get the tags in the given range, for tagScheme, with opts return the ranges for those tags in tokenRanges.
  - (NSArray *)tagsInRange: (NSRange)range scheme: (NSString *)tagScheme options: (NSLinguisticTaggerOptions)opts tokenRanges: (NSArray **)tokenRanges;

  /// Returns tags in a range for a given scheme with optional token ranges.
  - (NSArray *)tagsInRange: (NSRange)range unit: (NSLinguisticTaggerUnit)unit scheme: (NSLinguisticTagScheme)scheme options: (NSLinguisticTaggerOptions)options tokenRanges: (NSArray **)tokenRanges;

  /// Returns the token range at a given index for the specified unit.
  - (NSRange)tokenRangeAtIndex: (NSUInteger)charIndex unit: (NSLinguisticTaggerUnit)unit;

@end
