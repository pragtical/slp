import scala.Predef

/** Members of `scala.Predef` from the Scala standard library. */
class Predef {

  /** Retrieves the runtime representation of a class type. `classOf[T]` is equivalent to the class literal `T.class` in Java. */
  def classOf(): Class[T]

  /** Retrieves the single value of a type with a unique inhabitant. */
  def valueOf(implicit vt: ValueOf[T]): T

  /** A method that returns its input value. */
  def identity(x: A): A

  /** Summon an implicit value of type `T`. Usually, the argument is not passed explicitly. */
  def implicitly(implicit e: T): T

  /** Used to mark code blocks as being expressions, instead of being taken as part of anonymous classes and the like. This is just a different name for `identity`. */
  def locally(@deprecatedName("x") x: T): T

  /** Tests an expression, throwing an `IllegalArgumentException` if `false`. This method is similar to `assert`, but blames the caller of the method for violating the condition. */
  def require(requirement: Boolean): Unit

  /** Tests an expression, throwing an `IllegalArgumentException` if `false`. This method is similar to `assert`, but blames the caller of the method for violating the condition. */
  def require(requirement: Boolean, message: => Any): Unit

  /** Use `Predef.SeqCharSequence(sequenceOfChars: scala.collection.IndexedSeq[Char])` from `scala.Predef`. */
  def SeqCharSequence(sequenceOfChars: scala.collection.IndexedSeq[Char]): SeqCharSequence

  /** Use `Predef.ArrayCharSequence(arrayOfChars: Array[Char])` from `scala.Predef`. */
  def ArrayCharSequence(arrayOfChars: Array[Char]): ArrayCharSequence

  /** Use `Predef.augmentString(x: String)` from `scala.Predef`. */
  def augmentString(x: String): StringOps

  /** Prints an object to `out` using its `toString` method. */
  def print(x: Any): Unit

  /** Prints a newline character on the default output. @group console-output */
  def println(): Unit

  /** Prints out an object to the default output, followed by a newline character. */
  def println(x: Any): Unit

  /** Prints its arguments as a formatted string to the default output, based on a string pattern (in a fashion similar to printf in C). */
  def printf(text: String, xs: Any*): Unit

  /** Use `Predef.byte2Byte(x: Byte)` from `scala.Predef`. */
  def byte2Byte(x: Byte): java.lang.Byte

  /** Use `Predef.short2Short(x: Short)` from `scala.Predef`. */
  def short2Short(x: Short): java.lang.Short

  /** Use `Predef.char2Character(x: Char)` from `scala.Predef`. */
  def char2Character(x: Char): java.lang.Character

  /** Use `Predef.int2Integer(x: Int)` from `scala.Predef`. */
  def int2Integer(x: Int): java.lang.Integer

  /** Use `Predef.long2Long(x: Long)` from `scala.Predef`. */
  def long2Long(x: Long): java.lang.Long

  /** Use `Predef.float2Float(x: Float)` from `scala.Predef`. */
  def float2Float(x: Float): java.lang.Float

  /** Use `Predef.double2Double(x: Double)` from `scala.Predef`. */
  def double2Double(x: Double): java.lang.Double

  /** Use `Predef.boolean2Boolean(x: Boolean)` from `scala.Predef`. */
  def boolean2Boolean(x: Boolean): java.lang.Boolean

  /** Use `Predef.Byte2byte(x: java.lang.Byte)` from `scala.Predef`. */
  def Byte2byte(x: java.lang.Byte): Byte

  /** Use `Predef.Short2short(x: java.lang.Short)` from `scala.Predef`. */
  def Short2short(x: java.lang.Short): Short

  /** Use `Predef.Character2char(x: java.lang.Character)` from `scala.Predef`. */
  def Character2char(x: java.lang.Character): Char

  /** Use `Predef.Integer2int(x: java.lang.Integer)` from `scala.Predef`. */
  def Integer2int(x: java.lang.Integer): Int

  /** Use `Predef.Long2long(x: java.lang.Long)` from `scala.Predef`. */
  def Long2long(x: java.lang.Long): Long

  /** Use `Predef.Float2float(x: java.lang.Float)` from `scala.Predef`. */
  def Float2float(x: java.lang.Float): Float

  /** Use `Predef.Double2double(x: java.lang.Double)` from `scala.Predef`. */
  def Double2double(x: java.lang.Double): Double

  /** Use `Predef.Boolean2boolean(x: java.lang.Boolean)` from `scala.Predef`. */
  def Boolean2boolean(x: java.lang.Boolean): Boolean

  /** We prefer the java.lang.* boxed types to these wrappers in any potential conflicts. Conflicts do exist because the wrappers need to implement ScalaNumber in order to have a symmetric equals method, but that implies implementing java.lang.Number as well. */
  def byteWrapper(x: Byte): runtime.RichByte

  /** Use `Predef.genericWrapArray(xs: Array[T])` from `scala.Predef`. */
  def genericWrapArray(xs: Array[T]): ArraySeq[T]

  /** Use `Predef.wrapRefArray(xs: Array[T])` from `scala.Predef`. */
  def wrapRefArray(xs: Array[T]): ArraySeq.ofRef[T]

  /** Use `Predef.wrapIntArray(xs: Array[Int])` from `scala.Predef`. */
  def wrapIntArray(xs: Array[Int]): ArraySeq.ofInt

  /** Use `Predef.wrapDoubleArray(xs: Array[Double])` from `scala.Predef`. */
  def wrapDoubleArray(xs: Array[Double]): ArraySeq.ofDouble

  /** Use `Predef.wrapLongArray(xs: Array[Long])` from `scala.Predef`. */
  def wrapLongArray(xs: Array[Long]): ArraySeq.ofLong

  /** Use `Predef.wrapFloatArray(xs: Array[Float])` from `scala.Predef`. */
  def wrapFloatArray(xs: Array[Float]): ArraySeq.ofFloat

  /** Use `Predef.wrapCharArray(xs: Array[Char])` from `scala.Predef`. */
  def wrapCharArray(xs: Array[Char]): ArraySeq.ofChar

  /** Use `Predef.wrapByteArray(xs: Array[Byte])` from `scala.Predef`. */
  def wrapByteArray(xs: Array[Byte]): ArraySeq.ofByte

  /** Use `Predef.wrapShortArray(xs: Array[Short])` from `scala.Predef`. */
  def wrapShortArray(xs: Array[Short]): ArraySeq.ofShort

  /** Use `Predef.wrapBooleanArray(xs: Array[Boolean])` from `scala.Predef`. */
  def wrapBooleanArray(xs: Array[Boolean]): ArraySeq.ofBoolean

  /** Use `Predef.wrapUnitArray(xs: Array[Unit])` from `scala.Predef`. */
  def wrapUnitArray(xs: Array[Unit]): ArraySeq.ofUnit

  /** Use `Predef.wrapString(s: String)` from `scala.Predef`. */
  def wrapString(s: String): WrappedString

}
