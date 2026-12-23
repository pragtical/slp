#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSClassDescription`. Include `<Foundation/Foundation.h>`.
@interface NSClassDescription : NSObject

  /// Returns the class description for aClass. If there is no such description available, sends an NSClassDescriptionNeededForClassNotification (with aClass as its object) so that objects providing class descriptions can register one, and tries again to find one. Returns nil if there is no description found. Handles locking to ensure thread safety and ensures that the returned object will not be destroyed by other threads.
  + (NSClassDescription*)classDescriptionForClass: (Class)aClass;

  /// Invalidates the cache of class descriptions so the new descriptions will be fetched as required and begin to refill the cache. You need this only if you suspect that a class description should have changed.
  + (void)invalidateClassDescriptionCache;

  /// Registers aDescription for aClass ... placing it in the cache and replacing any previous version.
  + (void)registerClassDescription: (NSClassDescription*)aDescription forClass: (Class)aClass;

  /// Returns the attribute keys - default implementation returns nil.
  - (NSArray*)attributeKeys;

  /// Returns the inverse relationship keys - default implementation returns nil.
  - (NSString*)inverseForRelationshipKey: (NSString*)aKey;

  /// Returns the to many relationship keys - default implementation returns nil.
  - (NSArray*)toManyRelationshipKeys;

  /// Returns the to one relationship keys - default implementation returns nil.
  - (NSArray*)toOneRelationshipKeys;

@end
