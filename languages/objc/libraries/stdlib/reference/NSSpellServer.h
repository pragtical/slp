#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSSpellServer`. Include `<Foundation/Foundation.h>`.
@interface NSSpellServer : NSObject

  /// Return the spell server delegate.
  - (id)delegate;

  /// Checks to see if the word is in the user's dictionary. The user dictionary is a set of words learned by the spell service for that particular user combined with the set of ignored words in the current document.
  - (BOOL)isWordInUserDictionaries: (NSString *)word caseSensitive: (BOOL)flag;

  /// This method vends the spell server to the Distributed Objects system so that it can be connected to by clients.
  - (BOOL)registerLanguage: (NSString *)language byVendor: (NSString *)vendor;

  /// Initiate the run loop of this service. Once the spell server object is vended, this method is called so that the server can start responding to the messages sent by the client. These messages are passed on to the NSSpellServer instance's delegate.
  - (void)run;

  /// This method is used to set the delegate of the spellserver. When a spelling service is run the spell server is vended out to DO. The spelling service must instantiate an instance of this class and set itself to be the delegate. This allows the service to respond to messages sent by the client.
  - (void)setDelegate: (id)anObject;

@end
