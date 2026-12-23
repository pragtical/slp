import scala.jdk.javaapi.FunctionConverters

/** Members of `scala.jdk.javaapi.FunctionConverters` from the Scala standard library. */
class FunctionConverters {

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromBiConsumer(jf: java.util.function.BiConsumer[T, U]): scala.Function2[T, U, scala.runtime.BoxedUnit]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaBiConsumer(sf: scala.Function2[T, U, scala.runtime.BoxedUnit]): java.util.function.BiConsumer[T, U]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromBiPredicate(jf: java.util.function.BiPredicate[T, U]): scala.Function2[T, U, java.lang.Boolean]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaBiPredicate(sf: scala.Function2[T, U, java.lang.Boolean]): java.util.function.BiPredicate[T, U]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromBooleanSupplier(jf: java.util.function.BooleanSupplier): scala.Function0[java.lang.Boolean]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaBooleanSupplier(sf: scala.Function0[java.lang.Boolean]): java.util.function.BooleanSupplier

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromConsumer(jf: java.util.function.Consumer[T]): scala.Function1[T, scala.runtime.BoxedUnit]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaConsumer(sf: scala.Function1[T, scala.runtime.BoxedUnit]): java.util.function.Consumer[T]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromDoubleBinaryOperator(jf: java.util.function.DoubleBinaryOperator): scala.Function2[java.lang.Double, java.lang.Double, java.lang.Double]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaDoubleBinaryOperator(sf: scala.Function2[java.lang.Double, java.lang.Double, java.lang.Double]): java.util.function.DoubleBinaryOperator

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromDoubleConsumer(jf: java.util.function.DoubleConsumer): scala.Function1[java.lang.Double, scala.runtime.BoxedUnit]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaDoubleConsumer(sf: scala.Function1[java.lang.Double, scala.runtime.BoxedUnit]): java.util.function.DoubleConsumer

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromDoubleFunction(jf: java.util.function.DoubleFunction[R]): scala.Function1[java.lang.Double, R]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaDoubleFunction(sf: scala.Function1[java.lang.Double, R]): java.util.function.DoubleFunction[R]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromDoublePredicate(jf: java.util.function.DoublePredicate): scala.Function1[java.lang.Double, java.lang.Boolean]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaDoublePredicate(sf: scala.Function1[java.lang.Double, java.lang.Boolean]): java.util.function.DoublePredicate

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromDoubleSupplier(jf: java.util.function.DoubleSupplier): scala.Function0[java.lang.Double]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaDoubleSupplier(sf: scala.Function0[java.lang.Double]): java.util.function.DoubleSupplier

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromDoubleToIntFunction(jf: java.util.function.DoubleToIntFunction): scala.Function1[java.lang.Double, java.lang.Integer]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaDoubleToIntFunction(sf: scala.Function1[java.lang.Double, java.lang.Integer]): java.util.function.DoubleToIntFunction

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromDoubleToLongFunction(jf: java.util.function.DoubleToLongFunction): scala.Function1[java.lang.Double, java.lang.Long]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaDoubleToLongFunction(sf: scala.Function1[java.lang.Double, java.lang.Long]): java.util.function.DoubleToLongFunction

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromDoubleUnaryOperator(jf: java.util.function.DoubleUnaryOperator): scala.Function1[java.lang.Double, java.lang.Double]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaDoubleUnaryOperator(sf: scala.Function1[java.lang.Double, java.lang.Double]): java.util.function.DoubleUnaryOperator

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromIntBinaryOperator(jf: java.util.function.IntBinaryOperator): scala.Function2[java.lang.Integer, java.lang.Integer, java.lang.Integer]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaIntBinaryOperator(sf: scala.Function2[java.lang.Integer, java.lang.Integer, java.lang.Integer]): java.util.function.IntBinaryOperator

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromIntConsumer(jf: java.util.function.IntConsumer): scala.Function1[java.lang.Integer, scala.runtime.BoxedUnit]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaIntConsumer(sf: scala.Function1[java.lang.Integer, scala.runtime.BoxedUnit]): java.util.function.IntConsumer

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromIntFunction(jf: java.util.function.IntFunction[R]): scala.Function1[java.lang.Integer, R]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaIntFunction(sf: scala.Function1[java.lang.Integer, R]): java.util.function.IntFunction[R]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromIntPredicate(jf: java.util.function.IntPredicate): scala.Function1[java.lang.Integer, java.lang.Boolean]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaIntPredicate(sf: scala.Function1[java.lang.Integer, java.lang.Boolean]): java.util.function.IntPredicate

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromIntSupplier(jf: java.util.function.IntSupplier): scala.Function0[java.lang.Integer]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaIntSupplier(sf: scala.Function0[java.lang.Integer]): java.util.function.IntSupplier

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromIntToDoubleFunction(jf: java.util.function.IntToDoubleFunction): scala.Function1[java.lang.Integer, java.lang.Double]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaIntToDoubleFunction(sf: scala.Function1[java.lang.Integer, java.lang.Double]): java.util.function.IntToDoubleFunction

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromIntToLongFunction(jf: java.util.function.IntToLongFunction): scala.Function1[java.lang.Integer, java.lang.Long]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaIntToLongFunction(sf: scala.Function1[java.lang.Integer, java.lang.Long]): java.util.function.IntToLongFunction

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromIntUnaryOperator(jf: java.util.function.IntUnaryOperator): scala.Function1[java.lang.Integer, java.lang.Integer]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaIntUnaryOperator(sf: scala.Function1[java.lang.Integer, java.lang.Integer]): java.util.function.IntUnaryOperator

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromLongBinaryOperator(jf: java.util.function.LongBinaryOperator): scala.Function2[java.lang.Long, java.lang.Long, java.lang.Long]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaLongBinaryOperator(sf: scala.Function2[java.lang.Long, java.lang.Long, java.lang.Long]): java.util.function.LongBinaryOperator

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromLongConsumer(jf: java.util.function.LongConsumer): scala.Function1[java.lang.Long, scala.runtime.BoxedUnit]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaLongConsumer(sf: scala.Function1[java.lang.Long, scala.runtime.BoxedUnit]): java.util.function.LongConsumer

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromLongFunction(jf: java.util.function.LongFunction[R]): scala.Function1[java.lang.Long, R]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaLongFunction(sf: scala.Function1[java.lang.Long, R]): java.util.function.LongFunction[R]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromLongPredicate(jf: java.util.function.LongPredicate): scala.Function1[java.lang.Long, java.lang.Boolean]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaLongPredicate(sf: scala.Function1[java.lang.Long, java.lang.Boolean]): java.util.function.LongPredicate

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromLongSupplier(jf: java.util.function.LongSupplier): scala.Function0[java.lang.Long]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaLongSupplier(sf: scala.Function0[java.lang.Long]): java.util.function.LongSupplier

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromLongToDoubleFunction(jf: java.util.function.LongToDoubleFunction): scala.Function1[java.lang.Long, java.lang.Double]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaLongToDoubleFunction(sf: scala.Function1[java.lang.Long, java.lang.Double]): java.util.function.LongToDoubleFunction

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromLongToIntFunction(jf: java.util.function.LongToIntFunction): scala.Function1[java.lang.Long, java.lang.Integer]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaLongToIntFunction(sf: scala.Function1[java.lang.Long, java.lang.Integer]): java.util.function.LongToIntFunction

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromLongUnaryOperator(jf: java.util.function.LongUnaryOperator): scala.Function1[java.lang.Long, java.lang.Long]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaLongUnaryOperator(sf: scala.Function1[java.lang.Long, java.lang.Long]): java.util.function.LongUnaryOperator

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromObjDoubleConsumer(jf: java.util.function.ObjDoubleConsumer[T]): scala.Function2[T, java.lang.Double, scala.runtime.BoxedUnit]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaObjDoubleConsumer(sf: scala.Function2[T, java.lang.Double, scala.runtime.BoxedUnit]): java.util.function.ObjDoubleConsumer[T]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromObjIntConsumer(jf: java.util.function.ObjIntConsumer[T]): scala.Function2[T, java.lang.Integer, scala.runtime.BoxedUnit]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaObjIntConsumer(sf: scala.Function2[T, java.lang.Integer, scala.runtime.BoxedUnit]): java.util.function.ObjIntConsumer[T]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromObjLongConsumer(jf: java.util.function.ObjLongConsumer[T]): scala.Function2[T, java.lang.Long, scala.runtime.BoxedUnit]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaObjLongConsumer(sf: scala.Function2[T, java.lang.Long, scala.runtime.BoxedUnit]): java.util.function.ObjLongConsumer[T]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromPredicate(jf: java.util.function.Predicate[T]): scala.Function1[T, java.lang.Boolean]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaPredicate(sf: scala.Function1[T, java.lang.Boolean]): java.util.function.Predicate[T]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromToDoubleBiFunction(jf: java.util.function.ToDoubleBiFunction[T, U]): scala.Function2[T, U, java.lang.Double]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaToDoubleBiFunction(sf: scala.Function2[T, U, java.lang.Double]): java.util.function.ToDoubleBiFunction[T, U]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromToDoubleFunction(jf: java.util.function.ToDoubleFunction[T]): scala.Function1[T, java.lang.Double]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaToDoubleFunction(sf: scala.Function1[T, java.lang.Double]): java.util.function.ToDoubleFunction[T]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromToIntBiFunction(jf: java.util.function.ToIntBiFunction[T, U]): scala.Function2[T, U, java.lang.Integer]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaToIntBiFunction(sf: scala.Function2[T, U, java.lang.Integer]): java.util.function.ToIntBiFunction[T, U]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromToIntFunction(jf: java.util.function.ToIntFunction[T]): scala.Function1[T, java.lang.Integer]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaToIntFunction(sf: scala.Function1[T, java.lang.Integer]): java.util.function.ToIntFunction[T]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromToLongBiFunction(jf: java.util.function.ToLongBiFunction[T, U]): scala.Function2[T, U, java.lang.Long]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaToLongBiFunction(sf: scala.Function2[T, U, java.lang.Long]): java.util.function.ToLongBiFunction[T, U]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asScalaFromToLongFunction(jf: java.util.function.ToLongFunction[T]): scala.Function1[T, java.lang.Long]

  /** Note: this method uses the boxed type `java.lang.X` (or `BoxedUnit`) instead of the primitive type `scala.X` to improve compatibility when using it in Java code (the Scala compiler emits `C[Int]` as `C[Object]` in bytecode due to `https://github.com/scala/bug/issues/4214 scala/bug#4214`). In Scala code, add `import scala.jdk.FunctionConverters._` and use the extension methods instead. */
  def asJavaToLongFunction(sf: scala.Function1[T, java.lang.Long]): java.util.function.ToLongFunction[T]

}
