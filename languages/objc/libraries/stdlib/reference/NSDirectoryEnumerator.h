#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSDirectoryEnumerator`. Include `<Foundation/Foundation.h>`.
@interface NSDirectoryEnumerator : NSEnumerator

  /// Returns a dictionary containing the attributes of the directory at which enumeration started. The contents of this dictionary are as produced by [NSFileManager-fileAttributesAtPath:traverseLink:]
  - (NSDictionary*)directoryAttributes;

  /// Returns a dictionary containing the attributes of the file currently being enumerated. The contents of this dictionary are as produced by [NSFileManager-fileAttributesAtPath:traverseLink:]
  - (NSDictionary*)fileAttributes;

  /// Returns the number of levels the current file is nested in the directory hierarchy. The level of the initial directory is 0, so all files immediately in that directory are at level 1.
  - (NSUInteger)level;

  /// An alias for skipDescendents that fixes the typo in the method name.
  - (void)skipDescendants;

  /// Informs the receiver that any descendents of the current directory should be skipped rather than enumerated. Use this to avoid enumerating the contents of directories you are not interested in.
  - (void)skipDescendents;

@end
