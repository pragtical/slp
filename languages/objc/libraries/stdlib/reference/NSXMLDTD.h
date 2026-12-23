#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSXMLDTD`. Include `<Foundation/Foundation.h>`.
@interface NSXMLDTD : NSXMLNode

  /// Returns the predefined entity declaration matching named.
  + (NSXMLDTDNode*)predefinedEntityDeclarationForName: (NSString*)name;

  /// Adds a child after the existing children.
  - (void)addChild: (NSXMLNode*)child;

  /// Returns the attribute declaration named.
  - (NSXMLDTDNode*)attributeDeclarationForName: (NSString*)name elementName: (NSString*)elementName;

  /// Returns the element declaration named.
  - (NSXMLDTDNode*)elementDeclarationForName: (NSString*)name;

  /// Returns the entity declaration named.
  - (NSXMLDTDNode*)entityDeclarationForName: (NSString*)name;

  /// Load data from URL and initialise the receiver with the contents.
  - (id)initWithContentsOfURL: (NSURL*)url options: (NSUInteger)mask error: (NSError**)error;

  /// Parse a document type definition from the supplied bytes. On failure check the returned error before using the DTD.
  - (id)initWithData: (NSData*)data options: (NSUInteger)mask error: (NSError**)error;

  /// Inserts a child node at the specified index in the document.
  - (void)insertChild: (NSXMLNode*)child atIndex: (NSUInteger)index;

  /// Inserts a number of child nodes at the specified index.
  - (void)insertChildren: (NSArray*)children atIndex: (NSUInteger)index;

  /// Returns the notation declaration named.
  - (NSXMLDTDNode*)notationDeclarationForName: (NSString*)name;

  /// Returns the public ID set for the document.
  - (NSString*)publicID;

  /// Remove the indexed child node.
  - (void)removeChildAtIndex: (NSUInteger)index;

  /// Replaces the child at index with another child.
  - (void)replaceChildAtIndex: (NSUInteger)index withNode: (NSXMLNode*)theNode;

  /// Replaces all existing children with the child nodes in the array.
  - (void)setChildren: (NSArray*)children;

  /// Sets the public id of this document. This identifier should be in the default catalog or in a location given by the XML_CATALOG_FILES environment variable. You should also set the systemID when you set this.
  - (void)setPublicID: (NSString*)publicID;

  /// Sets the system ID ... a URL referring to the DTD document.
  - (void)setSystemID: (NSString*)systemID;

  /// Returns the system ID
  - (NSString*)systemID;

@end
