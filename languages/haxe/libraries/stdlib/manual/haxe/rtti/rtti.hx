import haxe.rtti.Rtti;

/** Rtti is a helper class which supplements the @:rtti metadata. */
class Rtti {

  /** Returns the haxe.rtti.CType.Classdef corresponding to class c. */
  static function getRtti<T>(c:Class<T>): Classdef

  /** Tells if c has runtime type information. */
  static function hasRtti<T>(c:Class<T>): Bool

}
