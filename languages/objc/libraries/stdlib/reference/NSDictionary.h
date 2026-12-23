#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSDictionary`. Include `<Foundation/Foundation.h>`.
@interface NSDictionary

  /// Return the file creation date attribute (or nil if not found).
  - (NSDate*)fileCreationDate;

  /// Return the file extension hidden attribute (or NO if not found).
  - (BOOL)fileExtensionHidden;

  /// Return an NSNumber with the numeric value of the NSFileGroupOwnerAccountID attribute in the dictionary, or nil if the attribute is not present.
  - (NSNumber*)fileGroupOwnerAccountID;

  /// Return the file group owner account name attribute or nil if not present.
  - (NSString*)fileGroupOwnerAccountName;

  /// Returns HFS creator attribute (OS X).
  - (OSType)fileHFSCreatorCode;

  /// Returns HFS type code attribute (OS X).
  - (OSType)fileHFSTypeCode;

  /// Return the file append only attribute (or NO if not found).
  - (BOOL)fileIsAppendOnly;

  /// Return the file immutable attribute (or NO if not found).
  - (BOOL)fileIsImmutable;

  /// Return the file modification date attribute (or nil if not found)
  - (NSDate*)fileModificationDate;

  /// Return an NSNumber with the numeric value of the NSFileOwnerAccountID attribute in the dictionary, or nil if the attribute is not present.
  - (NSNumber*)fileOwnerAccountID;

  /// Return the file owner account name attribute or nil if not present.
  - (NSString*)fileOwnerAccountName;

  /// Return the file posix permissions attribute (or NSNotFound if the attribute is not present in the dictionary).
  - (NSUInteger)filePosixPermissions;

  /// Return the size of the file, or NSNotFound if the file size attribute is not found in the dictionary.
  - (unsigned long long)fileSize;

  /// Return the file system file identification number attribute or NSNotFound if the attribute is not present in the dictionary).
  - (NSUInteger)fileSystemFileNumber;

  /// Return the file system number attribute (or NSNotFound if the attribute is not present in the dictionary).
  - (NSUInteger)fileSystemNumber;

  /// Return the file type attribute or nil if not present.
  - (NSString*)fileType;

@end
