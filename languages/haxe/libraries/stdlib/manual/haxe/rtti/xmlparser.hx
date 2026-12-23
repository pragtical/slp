import haxe.rtti.XmlParser;

/** XmlParser processes the runtime type information (RTTI) which is stored as a XML string in a static field __rtti. */
class XmlParser {

  /** Use `XmlParser.new()` in the `haxe.rtti.XmlParser` API. */
  function new(): Void

  /** Use `XmlParser.root:TypeRoot` in the `haxe.rtti.XmlParser` API. */
  var root: TypeRoot

  /** Use `XmlParser.newField(c:Classdef, f:ClassField):Void` in the `haxe.rtti.XmlParser` API. */
  function newField(c:Classdef, f:ClassField): Void

  /** Use `XmlParser.process(x:Xml, platform:String):Void` in the `haxe.rtti.XmlParser` API. */
  function process(x:Xml, platform:String): Void

  /** Use `XmlParser.processElement(x:Xml):TypeTree` in the `haxe.rtti.XmlParser` API. */
  function processElement(x:Xml): TypeTree

  /** Use `XmlParser.sort(?l:Null<TypeRoot>):Void` in the `haxe.rtti.XmlParser` API. */
  function sort(?l:Null<TypeRoot>): Void

}
