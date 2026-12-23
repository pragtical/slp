import haxe.xml.Check.Rule;

/** Import `haxe.xml.Check.Rule` to access its members. */
enum Rule {

  /** Construct a `Rule` value with `RNode(name:String, attribs:Array<Attrib>, childs:Rule)`. */
  RNode(name:String, attribs:Array<Attrib>, childs:Rule);

  /** Construct a `Rule` value with `RData(filter:Filter)`. */
  RData(filter:Filter);

  /** Construct a `Rule` value with `RMulti(rule:Rule, atLeastOne:Bool)`. */
  RMulti(rule:Rule, atLeastOne:Bool);

  /** Construct a `Rule` value with `RList(rules:Array<Rule>, ordered:Bool)`. */
  RList(rules:Array<Rule>, ordered:Bool);

  /** Construct a `Rule` value with `RChoice(choices:Array<Rule>)`. */
  RChoice(choices:Array<Rule>);

  /** Construct a `Rule` value with `ROptional(rule:Rule)`. */
  ROptional(rule:Rule);

}
