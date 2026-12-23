#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSXMLElement`. Include `<Foundation/Foundation.h>`.
@interface NSXMLElement : NSXMLNode

  /// Adds the supplied attribute to the receiver (ignoring if it has a duplicate name).
  - (void)addAttribute: (NSXMLNode*)attribute;

  /// Adds a child after existing children.
  - (void)addChild: (NSXMLNode*)child;

  /// Adds a namespace unless the name is a duplicate.
  - (void)addNamespace: (NSXMLNode*)aNamespace;

  /// Returns the attribute matching localName and URI.
  - (NSXMLNode*)attributeForLocalName: (NSString*)localName URI: (NSString*)URI;

  /// Returns the named attribute.
  - (NSXMLNode*)attributeForName: (NSString*)name;

  /// Returns the receiver's attributes.
  - (NSArray*)attributes;

  /// Searches for and returns all child elements which match localName and the specified URI.
  - (NSArray*)elementsForLocalName: (NSString*)localName URI: (NSString*)URI;

  /// Searches for and returns all child elements which match name.
  - (NSArray*)elementsForName: (NSString*)name;

  /// Initialises the receiver with the given name.
  - (id)initWithName: (NSString*)name;

  /// Initialises the receiver with the given name and namespace URI.
  - (id)initWithName: (NSString*)name URI: (NSString*)URI;

  /// Initialises the receiver as a text node with the given name and content.
  - (id)initWithName: (NSString*)name stringValue: (NSString*)string;

  /// Initialises the receiver by parsing the XML string supplied.
  - (id)initWithXMLString: (NSString*)string error: (NSError**)error;

  /// Inerts a child node.
  - (void)insertChild: (NSXMLNode*)child atIndex: (NSUInteger)index;

  /// Inserts a number of children.
  - (void)insertChildren: (NSArray*)children atIndex: (NSUInteger)index;

  /// Returns the namespace for the specified prefix in the receiver.
  - (NSXMLNode*)namespaceForPrefix: (NSString*)name;

  /// Returns the namespaces of the receiver.
  - (NSArray*)namespaces;

  /// Merges adjacent text nodes. If a node's value is the empty string, and preserve is NO, it is removed. This should be called with a value of NO before using XQuery or XPath.
  - (void)normalizeAdjacentTextNodesPreservingCDATA: (BOOL)preserve;

  /// Removes the named attribute.
  - (void)removeAttributeForName: (NSString*)name;

  /// Removes a child node.
  - (void)removeChildAtIndex: (NSUInteger)index;

  /// Removes a named namespace.
  - (void)removeNamespaceForPrefix: (NSString*)name;

  /// Replaces the child at the specified index.
  - (void)replaceChildAtIndex: (NSUInteger)index withNode: (NSXMLNode*)theNode;

  /// Returns the namespace found by searching the chain of namespaces.
  - (NSXMLNode*)resolveNamespaceForName: (NSString*)name;

  /// Returns the URI by searching the chain of namespaces.
  - (NSString*)resolvePrefixForNamespaceURI: (NSString*)namespaceURI;

  /// Sets the attributes of the receiver, ignoring all but the first of any duplicates.
  - (void)setAttributes: (NSArray*)attributes;

  /// Sets attributes from the supplied dictionary. DEPRECATED ... use -setAttributesWithDictionary: instead.
  - (void)setAttributesAsDictionary: (NSDictionary*)attributes;

  /// Sets attributes from the supplied dictionary.
  - (void)setAttributesWithDictionary: (NSDictionary*)attributes;

  /// Replaces all existing child nodes with those from the array.
  - (void)setChildren: (NSArray*)children;

  /// Sets the namespaces for the receiver, ignoring all but the first of any duplicates.
  - (void)setNamespaces: (NSArray*)namespaces;

@end
