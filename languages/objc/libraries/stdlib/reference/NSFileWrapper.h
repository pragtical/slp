#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSFileWrapper`. Include `<Foundation/Foundation.h>`.
@interface NSFileWrapper : NSObject

  /// Init an instance from the file, directory, or symbolic link at path. This can create a tree of instances with a directory instance at the top
  - (id)initWithPath:(NSString *)path;

@end
