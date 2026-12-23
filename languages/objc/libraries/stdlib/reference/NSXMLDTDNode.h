#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSXMLDTDNode`. Include `<Foundation/Foundation.h>`.
@interface NSXMLDTDNode : NSXMLNode

  /// Returns what kind of DTD node this is.
  - (NSXMLDTDNodeKind)DTDKind;

  /// Initialises the receiver based on the contents of the supplied XML.
  - (id)initWithXMLString: (NSString*)string;

  /// Returns YES if the system id is set, NO otherwise. Is valid only for entities and notations.
  - (BOOL)isExternal;

  /// Returns the notation name.
  - (NSString*)notationName;

  /// Returns the public id.
  - (NSString*)publicID;

  /// Sets what kind of DTD node this is.
  - (void)setDTDKind: (NSXMLDTDNodeKind)nodeKind;

  /// Sets the notation name if the receiver is an entity.
  - (void)setNotationName: (NSString*)notationName;

  /// Sets the public id of this node. This identifier should be in the default catalog or in a location given by the XML_CATALOG_FILES environment variable. When the public id is set the system id must also be set. This is valid only for entities and notations.
  - (void)setPublicID: (NSString*)publicID;

  /// Sets the system ID ... a URL referring to the DTD document.
  - (void)setSystemID: (NSString*)systemID;

  /// Returns the system ID.
  - (NSString*)systemID;

@end
