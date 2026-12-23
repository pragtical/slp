#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSXMLDocument`. Include `<Foundation/Foundation.h>`.
@interface NSXMLDocument : NSXMLNode

  /// Returns the DTD set for the receiver.
  - (NSXMLDTD*)DTD;

  /// Returns the document MIME type..
  - (NSString*)MIMEType;

  /// Outputs XML data using -XMLDataWithOptions: with NSXMLNodeOptionsNone.
  - (NSData*)XMLData;

  /// Outputs the reciever encoded using the specified options.
  - (NSData*)XMLDataWithOptions: (NSUInteger)theOptions;

  /// Adds child after existing children.
  - (void)addChild: (NSXMLNode*)child;

  /// Returns the IANA character encoding, or nil if none is set.
  - (NSString*)characterEncoding;

  /// Returns the kind of document.
  - (NSXMLDocumentContentKind)documentContentKind;

  /// Initialise using the data downloaded from the spplied url.
  - (id)initWithContentsOfURL: (NSURL*)url options: (NSUInteger)mask error: (NSError**)error;

  /// Returns a document created from data. Parse errors are returned in error.
  - (id)initWithData: (NSData*)data options: (NSUInteger)mask error: (NSError**)error;

  /// Returns a document with a single child, the root element.
  - (id)initWithRootElement: (NSXMLElement*)element;

  /// Initialises the receiver by creating a document from XML (or HTML if the HTMLTidy option is set). Parse errors are returned in the error argument.
  - (id)initWithXMLString: (NSString*)string options: (NSUInteger)mask error: (NSError**)error;

  /// Inserts child at index.
  - (void)insertChild: (NSXMLNode*)child atIndex: (NSUInteger)index;

  /// Inserts a number of children at the index.
  - (void)insertChildren: (NSArray*)children atIndex: (NSUInteger)index;

  /// Returns NO if the receiver depends upon an external DTD, otherwise returns YES.
  - (BOOL)isStandalone;

  /// Returns a new document created by applying xslt (with a set of key/value pairs) to the receiver.
  - (id)objectByApplyingXSLT: (NSData*)xslt arguments: (NSDictionary*)arguments error: (NSError**)error;

  /// Downloads XSLT from xsltURL, and then returns a new document created by applying it (with a set of key/value pairs) to the receiver.
  - (id)objectByApplyingXSLTAtURL: (NSURL*)xsltURL arguments: (NSDictionary*)arguments error: (NSError**)error;

  /// Returns a new document created by applying xslt (with a set of key/value pairs) to the receiver.
  - (id)objectByApplyingXSLTString: (NSString*)xslt arguments: (NSDictionary*)arguments error: (NSError**)error;

  /// Removes the child at the index.
  - (void)removeChildAtIndex: (NSUInteger)index;

  /// Replacs the child at the specified index.
  - (void)replaceChildAtIndex: (NSUInteger)index withNode: (NSXMLNode*)theNode;

  /// Returns the root object of the receiver.
  - (NSXMLElement*)rootElement;

  /// Sets the character encoding to an IANA characterset type.
  - (void)setCharacterEncoding: (NSString*)encoding;

  /// Replaces all existing child nodes with the ones in the array.
  - (void)setChildren: (NSArray*)children;

  /// Sets the DTD of the receiver. If this is set then the DTD will be output when the document is.
  - (void)setDTD: (NSXMLDTD*)documentTypeDeclaration;

  /// Sets the kind of document.
  - (void)setDocumentContentKind: (NSXMLDocumentContentKind)theContentKind;

  /// Sets the document MIME type (usually text/xml).
  - (void)setMIMEType: (NSString*)theMIMEType;

  /// Sets the root object of the receiver, removing any children which were previously set.
  - (void)setRootElement: (NSXMLNode*)root;

  /// Sets whether the receiver is a document which requires an external DTD. If this is set then the standalone declaration will appear if the document is output.
  - (void)setStandalone: (BOOL)standalone;

  /// Sets the XML version Permitted values ar '1.0' or '1,1'
  - (void)setVersion: (NSString*)version;

  /// Validate the receiver according to its DTD.
  - (BOOL)validateAndReturnError: (NSError**)error;

  /// Returns the XML version or nil if none is set.
  - (NSString*)version;

@end
