#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSFileManager`. Include `<Foundation/Foundation.h>`.
@interface NSFileManager : NSObject

  /// Returns a shared default file manager which may be used throughout an application.
  + (NSFileManager*)defaultManager;

  /// Locates and, optionally, creates the specified common directory in domain
  - (NSURL*)URLForDirectory: (NSSearchPathDirectory)directory inDomain: (NSSearchPathDomainMask)domain appropriateForURL: (NSURL*)url create: (BOOL)shouldCreate error: (NSError**)error;

  /// If a file (or directory etc) exists at the specified path, and can be queried for its attributes, this method returns a dictionary containing the various attributes of that file. Otherwise nil is returned. If an error occurs, error describes the problem. Pass NULL if you do not want error information. The dictionary keys for attributes are - NSFileAppendOnly NSNumber ... boolean NSFileCreationDate NSDate when the file was created (if supported) NSFileDeviceIdentifier NSNumber (identifies the device on which the file is stored) NSFileExtensionHidden NSNumber ... boolean NSFileGroupOwnerAccountName NSString name of the file group NSFileGroupOwnerAccountID NSNumber ID of the file group NSFileHFSCreatorCode NSNumber not used NSFileHFSTypeCode NSNumber not used NSFileImmutable NSNumber ... boolean NSFileModificationDate NSDate when the file was last modified NSFileOwnerAccountName NSString name of the file owner NSFileOwnerAccountID NSNumber ID of the file owner NSFilePosixPermissions NSNumber posix access permissions mask NSFileReferenceCount NSNumber number of links to this file NSFileSize NSNumber size of the file in bytes NSFileSystemFileNumber NSNumber the identifier for the file on the filesystem NSFileSystemNumber NSNumber the filesystem on which the file is stored NSFileType NSString the type of file The [NSDictionary] class also has a set of convenience accessor methods which enable you to get at file attribute information more efficiently than using the keys above to extract it. You should generally use the accessor methods where they are available. [NSDictionary(NSFileAttributes)-fileCreationDate] [NSDictionary(NSFileAttributes)-fileExtensionHidden] [NSDictionary(NSFileAttributes)-fileHFSCreatorCode] [NSDictionary(NSFileAttributes)-fileHFSTypeCode] [NSDictionary(NSFileAttributes)-fileIsAppendOnly] [NSDictionary(NSFileAttributes)-fileIsImmutable] [NSDictionary(NSFileAttributes)-fileSize] [NSDictionary(NSFileAttributes)-fileType] [NSDictionary(NSFileAttributes)-fileOwnerAccountName] [NSDictionary(NSFileAttributes)-fileOwnerAccountID] [NSDictionary(NSFileAttributes)-fileGroupOwnerAccountName] [NSDictionary(NSFileAttributes)-fileGroupOwnerAccountID] [NSDictionary(NSFileAttributes)-fileModificationDate] [NSDictionary(NSFileAttributes)-filePosixPermissions] [NSDictionary(NSFileAttributes)-fileSystemNumber] [NSDictionary(NSFileAttributes)-fileSystemFileNumber]
  - (NSDictionary *)attributesOfItemAtPath: (NSString*)path error: (NSError**)error;

  /// Changes the current directory used for all subsequent operations. All non-absolute paths are interpreted relative to this directory. The current directory is set on a per-task basis, so the current directory for other file manager instances will also be changed by this method.
  - (BOOL)changeCurrentDirectoryPath: (NSString*)path;

  /// Change the attributes of the file at path to those specified. Returns YES if all requested changes were made (or if the dictionary was nil or empty, so no changes were requested), NO otherwise. On failure, some of the requested changes may have taken place.
  - (BOOL)changeFileAttributes: (NSDictionary*)attributes atPath: (NSString*)path;

  /// Returns an array of path components suitably modified for display to the end user. This modification may render the returned strings unusable for path manipulation, so you should work with two arrays ... one returned by this method (for display to the user), and a parallel one returned by [NSString-pathComponents] (for path manipulation).
  - (NSArray*)componentsToDisplayForPath: (NSString*)path;

  /// Reads the file at path an returns its contents as an NSData object. If an error occurs or if path specifies a directory etc then nil is returned.
  - (NSData*)contentsAtPath: (NSString*)path;

  /// Returns YES if the contents of the file or directory at path1 are the same as those at path2. If path1 and path2 are files, this is a simple comparison. If they are directories, the contents of the files in those subdirectories are compared recursively. Symbolic links are not followed. A comparison checks first file identity, then size, then content.
  - (BOOL)contentsEqualAtPath: (NSString*)path1 andPath: (NSString*)path2;

  /// Returns an array of NSStrings of the contents of the specified directory. The listing does not recursively list subdirectories. The special files '.' and '..' are not listed. Indicates an error by returning nil (eg. if path is not a directory or it can't be read for some reason).
  - (NSArray*)contentsOfDirectoryAtPath: (NSString*)path error: (NSError**)error;

  /// Returns an array of NSURL of the contents of the specified directory. The listing is shallow and does not recurse into subdirectories. The special files '.' and '..' are excluded but it can return hidden files. The only mask option supported is NSDirectoryEnumerationSkipsHiddenFiles. The current implementation handles only files and property keys are ignored.
  - (NSArray*)contentsOfDirectoryAtURL: (NSURL*)url includingPropertiesForKeys: (NSArray*)keys options: (NSDirectoryEnumerationOptions)mask error: (NSError **)error;

  /// Copies the item specified by the src path to the location specified by the dst path. If the src is a directory, it is copied recursively with all of its contents. Errors are returned in the error variable. Returns YES on success, NO otherwise.
  - (BOOL)copyItemAtPath: (NSString*)src toPath: (NSString*)dst error: (NSError**)error;

  /// Copies the a file or directory specified by the src URL to the location specified by the dst URL. If the src is a directory, it is copied recursively with all of its contents. Errors are returned in the error variable. Returns YES on success, NO otherwise.
  - (BOOL)copyItemAtURL: (NSURL*)src toURL: (NSURL*)dst error: (NSError**)error;

  /// Copies the file or directory at source to destination, using a handler object which may respond to [NSObject(NSFileManagerHandler)-fileManager:willProcessPath:] and [NSObject(NSFileManagerHandler)-fileManager:shouldProceedAfterError:] messages. If the handler responds to the first message, it is used to inform the handler when an item is about to be copied. If the handler responds to the second message, it is used to ask the handler whether to continue with the copy after an error (when there is no handler the processing stops at the point when an error occurs). Symbolic links are copied themselved rather than causing the items they link to be copied. Will not copy to a destination which already exists.
  - (BOOL)copyPath: (NSString*)source toPath: (NSString*)destination handler: (id)handler;

  /// Creates a new directory, and sets its attributes as specified. Fails if directories in the path are missing. Returns YES if the directory was actually created, NO otherwise.
  - (BOOL)createDirectoryAtPath: (NSString*)path attributes: (NSDictionary*)attributes;

  /// Creates a new directory (and all intermediate directories if flag is YES). Creates only the last directory in the path if flag is NO. The directory is created with the attributes specified, and any problem is returned in error. Returns YES if the directory is created (or flag is YES and the directory already exists), NO on failure.
  - (BOOL)createDirectoryAtPath: (NSString *)path withIntermediateDirectories: (BOOL)flag attributes: (NSDictionary *)attributes error: (NSError **) error;

  /// Creates a new directory and all intermediate directories in the file URL if flag is YES. Creates only the last directory in the URL if flag is NO. The directory is created with the attributes specified and any problem is returned in error. Returns YES if the directory is created (or flag is YES and the directory already exists), NO on failure.
  - (BOOL)createDirectoryAtURL: (NSURL *)url withIntermediateDirectories: (BOOL)flag attributes: (NSDictionary *)attributes error: (NSError **) error;

  /// Creates a new file, and sets its attributes as specified. Initialises the file content with the specified data. Returns YES on success, NO on failure.
  - (BOOL)createFileAtPath: (NSString*)path contents: (NSData*)contents attributes: (NSDictionary*)attributes;

  /// Creates a symbolic link at path which links to the location specified by otherPath.
  - (BOOL)createSymbolicLinkAtPath: (NSString*)path pathContent: (NSString*)otherPath;

  /// Creates a symbolic link at the path that point to the destination path. Returns YES on success, otherwise NO.
  - (BOOL)createSymbolicLinkAtPath: (NSString*)path withDestinationPath: (NSString*)destPath error: (NSError *_Nullable *_Nullable)error;

  /// Returns the current working directory used by all instance of the file manager in the current task.
  - (NSString*)currentDirectoryPath;

  /// Returns an array of the contents of the specified directory. The listing does not recursively list subdirectories. The special files '.' and '..' are not listed. Indicates an error by returning nil (eg. if path is not a directory or it can't be read for some reason).
  - (NSArray*)directoryContentsAtPath: (NSString*)path;

  /// Returns the name of the file or directory at path. Converts it into a format for display to an end user. This may render it unusable as part of a file/path name. For instance, if a user has elected not to see file extensions, this method may return filenames with the extension removed. The default operation is to return the result of calling [NSString-lastPathComponent] on the path.
  - (NSString*)displayNameAtPath: (NSString*)path;

  /// Returns an enumerator which can be used to return each item with the directory at path in turn. The enumeration is recursive ... following all nested subdirectories. The order in which directory contents are enumerated is undefined, and in the current implementation the natural order of the underlying filesystem is used.
  - (NSDirectoryEnumerator*)enumeratorAtPath: (NSString*)path;

  /// Enumerate over the contents of a directory.
  - (NSDirectoryEnumerator*)enumeratorAtURL: (NSURL *)url includingPropertiesForKeys: (NSArray *)keys options: (NSDirectoryEnumerationOptions)mask errorHandler: (GSDirEnumErrorHandler)handler;

  /// Returns the attributes dictionary for the file at the specified path. If that file is a symbolic link, the flag determines whether the attributes returned are those of the link or those of the destination file.
  - (NSDictionary*)fileAttributesAtPath: (NSString*)path traverseLink: (BOOL)flag;

  /// Returns YES if a file (or directory etc) exists at the specified path.
  - (BOOL)fileExistsAtPath: (NSString*)path;

  /// Returns YES if a file (or directory etc) exists at the specified path. If the isDirectory argument is not a nul pointer, stores a flag in the location it points to, indicating whether the file is a directory or not.
  - (BOOL)fileExistsAtPath: (NSString*)path isDirectory: (BOOL*)isDirectory;

  /// Returns a dictionary containing the filesystem attributes for the specified path (or nil if the path is not valid). NSFileSystemSize NSNumber the size of the filesystem in bytes NSFileSystemFreeSize NSNumber the amount of unused space on the filesystem in bytes NSFileSystemNodes NSNumber the number of nodes in use to store files NSFileSystemFreeNodes NSNumber the number of nodes available to create files NSFileSystemNumber NSNumber the identifying number for the filesystem
  - (NSDictionary*)fileSystemAttributesAtPath: (NSString*)path;

  /// Convert from OpenStep internal string format to a string in the local filesystem format, suitable for passing to system functions. This representation may vary between filesystems. Converts the standard path separator ('/') and path extension ('.') characters to the local representation if necessary. On mingw32 systems, the filesystem representation is 16-bit unicode and is expected to be used in conjunction with the variants of system calls which work with unicode strings. Raises an exception if the character conversion is not possible.
  - (const GSNativeChar*)fileSystemRepresentationWithPath: (NSString*)path;

  /// Returns YES if a file (or directory etc) exists at the specified path and is deletable.
  - (BOOL)isDeletableFileAtPath: (NSString*)path;

  /// Returns YES if a file (or directory etc) exists at the specified path and is executable (if a directory is executable, you can access its contents).
  - (BOOL)isExecutableFileAtPath: (NSString*)path;

  /// Returns YES if a file (or directory etc) exists at the specified path and is readable.
  - (BOOL)isReadableFileAtPath: (NSString*)path;

  /// Returns YES if a file (or directory etc) exists at the specified path and is writable.
  - (BOOL)isWritableFileAtPath: (NSString*)path;

  /// Links the file or directory at source to destination, using a handler object which should respond to [NSObject(NSFileManagerHandler)-fileManager:willProcessPath:] and [NSObject(NSFileManagerHandler)-fileManager:shouldProceedAfterError:] messages. If the destination is a directory, the source path is linked into that directory, otherwise the destination must not exist, but its parent directory must exist and the source will be linked into the parent as the name specified by the destination. If the source is a symbolic link, it is copied to the destination. If the source is a directory, it is copied to the destination and its contents are linked into the new directory. Otherwise, a hard link is made from the destination to the source.
  - (BOOL)linkPath: (NSString*)source toPath: (NSString*)destination handler: (id)handler;

  /// Moves a file or directory specified by src to its destination specified by dst, errors are returned in error. Returns YES on success, NO otherwise.
  - (BOOL)moveItemAtPath: (NSString*)src toPath: (NSString*)dst error: (NSError**)error;

  /// Moves a file or directory specified by src to its destination specified by dst, errors are returned in error. Returns YES on success, NO otherwise.
  - (BOOL)moveItemAtURL: (NSURL*)src toURL: (NSURL*)dst error: (NSError**)error;

  /// Moves the file or directory at source to destination, using a handler object which should respond to [NSObject(NSFileManagerHandler)-fileManager:willProcessPath:] and [NSObject(NSFileManagerHandler)-fileManager:shouldProceedAfterError:] messages. If the handler responds to the first message, it is used to inform the handler when an item is about to be moved. If the handler responds to the second message, it is used to ask the handler whether to continue with the move after an error (when there is no handler the processing stops at the point when an error occurs). Will not move to a destination which already exists.
  - (BOOL)movePath: (NSString*)source toPath: (NSString*)destination handler: (id)handler;

  /// Returns the name of the file or directory that the symbolic link at path points to.
  - (NSString*)pathContentOfSymbolicLinkAtPath: (NSString*)path;

  /// Removes the file or directory at path, using a handler object which should respond to [NSObject(NSFileManagerHandler)-fileManager:willProcessPath:] and [NSObject(NSFileManagerHandler)-fileManager:shouldProceedAfterError:] messages.
  - (BOOL)removeFileAtPath: (NSString*)path handler: (id)handler;

  /// Removes the file or directory specified by the path to be removed. If the path points to a directory, the directory is deleted recursively. Returns YES on success, otherwise NO.
  - (BOOL)removeItemAtPath: (NSString*)path error: (NSError**)error;

  /// Removes the file or directory specified by the url to be removed. If the url points to a directory, the directory is deleted recursively. Returns YES on success, otherwise NO.
  - (BOOL)removeItemAtURL: (NSURL*)url error: (NSError**)error;

  /// Convert to OpenStep internal string format from a string in the local filesystem format, as returned by system functions. This representation may vary between filesystems. The GNUstep version of this method currently does not bother to change any path separator and extension characters to the standard values ('/' and '.' respectively) as the path handling methods of [NSString] should be able to handle native format strings. On mingw32 systems, the filesystem representation is 16-bit unicode and is expected to have come from the variant of a system call which works with unicode strings.
  - (NSString*)stringWithFileSystemRepresentation: (const GSNativeChar*)string length: (NSUInteger)len;

  /// Returns an array containing the (relative) paths of all the items in the directory at path. The listing follows all subdirectories, so it can produce a very large array ... use with care.
  - (NSArray*)subpathsAtPath: (NSString*)path;

@end
