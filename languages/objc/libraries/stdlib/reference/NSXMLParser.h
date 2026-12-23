#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSXMLParser`. Include `<Foundation/Foundation.h>`.
@interface NSXMLParser : NSObject

  /// Terminates the current parse operation and sends an error to the delegate of the parser.
  - (void)abortParsing;

  /// Returns the current column number of the document being parsed.
  - (NSInteger)columnNumber;

  /// Returns the delegate previously set using -setDelegate: or nil if no delegate is set.
  - (id)delegate;

  /// Convenience method fetching data from anURL.
  - (instancetype)initWithContentsOfURL: (NSURL*)anURL;

  /// Initialises the parser with the specified xml data.
  - (instancetype)initWithData: (NSData*)data;

  /// Initialises the parser with the specified input stream.
  - (instancetype)initWithStream: (NSInputStream*)stream;

  /// Returns the current line number of the document being parsed.
  - (NSInteger)lineNumber;

  /// Parses the supplied data and returns YES on success, NO otherwise.
  - (BOOL)parse;

  /// Returns the last error produced by parsing (if any).
  - (NSError*)parserError;

  /// Returns the public identifier of the external entity in the document being parsed.
  - (NSString*)publicID;

  /// Sets the parser delegate (which is not retained).
  - (void)setDelegate: (id)delegate;

  /// Set flag to determine whether the namespaceURI and the qualified name of an element is provided in the [NSObject(NSXMLParserDelegateEventAdditions)-parser:didStartElement:namespaceURI:qualifiedName:attributes:] and [NSObject(NSXMLParserDelegateEventAdditions)-parser:didEndElement:namespaceURI:qualifiedName:] methods.
  - (void)setShouldProcessNamespaces: (BOOL)aFlag;

  /// Sets a flag to specify whether the parser should call the [NSObject(NSXMLParserDelegateEventAdditions)-parser:didStartMappingPrefix:toURI:] and [NSObject(NSXMLParserDelegateEventAdditions)-parser:didEndMappingPrefix:] delegate methods.
  - (void)setShouldReportNamespacePrefixes: (BOOL)aFlag;

  /// Sets flag to determine if declarations of external entities are reported using [NSObject(NSXMLParserDelegateEventAdditions)-parser:foundExternalEntityDeclarationWithName:publicID:systemID:]
  - (void)setShouldResolveExternalEntities: (BOOL)aFlag;

  /// Returns the value set by -setShouldProcessNamespaces:
  - (BOOL)shouldProcessNamespaces;

  /// Returns the value set by -setShouldReportNamespacePrefixes:
  - (BOOL)shouldReportNamespacePrefixes;

  /// Returns the value set by -setShouldResolveExternalEntities:
  - (BOOL)shouldResolveExternalEntities;

  /// Returns the system identifier of the external entity in the document being parsed.
  - (NSString*)systemID;

@end
