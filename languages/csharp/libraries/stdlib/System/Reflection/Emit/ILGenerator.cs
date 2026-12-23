using System.Reflection.Emit;

/// <summary>Generates Microsoft intermediate language (MSIL) instructions.</summary>
public class ILGenerator {

  /// <summary>Gets the current offset, in bytes, in the Microsoft intermediate language (MSIL) stream that is being emitted by the `System.Reflection.Emit.ILGenerator`.</summary>
  /// <returns>The offset in the MSIL stream at which the next instruction will be emitted.</returns>
  public int ILOffset { get; }

  /// <summary>Begins a catch block.</summary>
  /// <param name="exceptionType">The `System.Type` object that represents the exception.</param>
  /// <exception cref="T:System.ArgumentException">The catch block is within a filtered exception.</exception>
  /// <exception cref="T:System.ArgumentNullException">`exceptionType` is `null`, and the exception filter block has not returned a value that indicates that finally blocks should be run until this catch block is located.</exception>
  /// <exception cref="T:System.NotSupportedException">The Microsoft intermediate language (MSIL) being generated is not currently in an exception block.</exception>
  public void BeginCatchBlock(Type exceptionType);

  /// <summary>Begins an exception block for a filtered exception.</summary>
  /// <exception cref="T:System.NotSupportedException">The Microsoft intermediate language (MSIL) being generated is not currently in an exception block. -or- This `System.Reflection.Emit.ILGenerator` belongs to a `System.Reflection.Emit.DynamicMethod`.</exception>
  public void BeginExceptFilterBlock();

  /// <summary>Begins an exception block for a non-filtered exception.</summary>
  /// <returns>The label for the end of the block. This will leave you in the correct place to execute finally blocks or to finish the try.</returns>
  public Label BeginExceptionBlock();

  /// <summary>Begins an exception fault block in the Microsoft intermediate language (MSIL) stream.</summary>
  /// <exception cref="T:System.NotSupportedException">The MSIL being generated is not currently in an exception block. -or- This `System.Reflection.Emit.ILGenerator` belongs to a `System.Reflection.Emit.DynamicMethod`.</exception>
  public void BeginFaultBlock();

  /// <summary>Begins a finally block in the Microsoft intermediate language (MSIL) instruction stream.</summary>
  /// <exception cref="T:System.NotSupportedException">The MSIL being generated is not currently in an exception block.</exception>
  public void BeginFinallyBlock();

  /// <summary>Begins a lexical scope.</summary>
  /// <exception cref="T:System.NotSupportedException">This `System.Reflection.Emit.ILGenerator` belongs to a `System.Reflection.Emit.DynamicMethod`.</exception>
  public void BeginScope();

  /// <summary>Declares a local variable of the specified type.</summary>
  /// <param name="localType">A `System.Type` object that represents the type of the local variable.</param>
  /// <exception cref="T:System.ArgumentNullException">`localType` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The containing type has been created by the `System.Reflection.Emit.TypeBuilder.CreateType` method.</exception>
  /// <returns>The declared local variable.</returns>
  public LocalBuilder DeclareLocal(Type localType);

  /// <summary>Declares a local variable of the specified type, optionally pinning the object referred to by the variable.</summary>
  /// <param name="localType">A `System.Type` object that represents the type of the local variable.</param>
  /// <param name="pinned">`true` to pin the object in memory; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`localType` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The containing type has been created by the `System.Reflection.Emit.TypeBuilder.CreateType` method. -or- The method body of the enclosing method has been created by the `System.Reflection.Emit.MethodBuilder.CreateMethodBody(System.Byte[],System.Int32)` method.</exception>
  /// <exception cref="T:System.NotSupportedException">The method with which this `System.Reflection.Emit.ILGenerator` is associated is not represented by a `System.Reflection.Emit.MethodBuilder`.</exception>
  /// <returns>A `System.Reflection.Emit.LocalBuilder` object that represents the local variable.</returns>
  public LocalBuilder DeclareLocal(Type localType, bool pinned);

  /// <summary>Declares a new label.</summary>
  /// <returns>A new label that can be used as a token for branching.</returns>
  public Label DefineLabel();

  /// <summary>Puts the specified instruction onto the stream of instructions.</summary>
  /// <param name="opcode">The Microsoft Intermediate Language (MSIL) instruction to be put onto the stream.</param>
  public void Emit(OpCode opcode);

  /// <summary>Puts the specified instruction and character argument onto the Microsoft intermediate language (MSIL) stream of instructions.</summary>
  /// <param name="opcode">The MSIL instruction to be put onto the stream.</param>
  /// <param name="arg">The character argument pushed onto the stream immediately after the instruction.</param>
  public void Emit(OpCode opcode, byte arg);

  /// <summary>Puts the specified instruction and numerical argument onto the Microsoft intermediate language (MSIL) stream of instructions.</summary>
  /// <param name="opcode">The MSIL instruction to be put onto the stream. Defined in the `OpCodes` enumeration.</param>
  /// <param name="arg">The numerical argument pushed onto the stream immediately after the instruction.</param>
  public void Emit(OpCode opcode, double arg);

  /// <summary>Puts the specified instruction and numerical argument onto the Microsoft intermediate language (MSIL) stream of instructions.</summary>
  /// <param name="opcode">The MSIL instruction to be emitted onto the stream.</param>
  /// <param name="arg">The `Int` argument pushed onto the stream immediately after the instruction.</param>
  public void Emit(OpCode opcode, short arg);

  /// <summary>Puts the specified instruction and numerical argument onto the Microsoft intermediate language (MSIL) stream of instructions.</summary>
  /// <param name="opcode">The MSIL instruction to be put onto the stream.</param>
  /// <param name="arg">The numerical argument pushed onto the stream immediately after the instruction.</param>
  public void Emit(OpCode opcode, int arg);

  /// <summary>Puts the specified instruction and numerical argument onto the Microsoft intermediate language (MSIL) stream of instructions.</summary>
  /// <param name="opcode">The MSIL instruction to be put onto the stream.</param>
  /// <param name="arg">The numerical argument pushed onto the stream immediately after the instruction.</param>
  public void Emit(OpCode opcode, long arg);

  /// <summary>Puts the specified instruction and metadata token for the specified constructor onto the Microsoft intermediate language (MSIL) stream of instructions.</summary>
  /// <param name="opcode">The MSIL instruction to be emitted onto the stream.</param>
  /// <param name="con">A `ConstructorInfo` representing a constructor.</param>
  /// <exception cref="T:System.ArgumentNullException">`con` is `null`.</exception>
  public void Emit(OpCode opcode, ConstructorInfo con);

  /// <summary>Puts the specified instruction onto the Microsoft intermediate language (MSIL) stream and leaves space to include a label when fixes are done.</summary>
  /// <param name="opcode">The MSIL instruction to be emitted onto the stream.</param>
  /// <param name="label">The label to which to branch from this location.</param>
  public void Emit(OpCode opcode, Label label);

  /// <summary>Puts the specified instruction onto the Microsoft intermediate language (MSIL) stream and leaves space to include a label when fixes are done.</summary>
  /// <param name="opcode">The MSIL instruction to be emitted onto the stream.</param>
  /// <param name="labels">The array of label objects to which to branch from this location. All of the labels will be used.</param>
  public void Emit(OpCode opcode, Label[] labels);

  /// <summary>Puts the specified instruction onto the Microsoft intermediate language (MSIL) stream followed by the index of the given local variable.</summary>
  /// <param name="opcode">The MSIL instruction to be emitted onto the stream.</param>
  /// <param name="local">A local variable.</param>
  /// <exception cref="T:System.ArgumentException">The parent method of the `local` parameter does not match the method associated with this `System.Reflection.Emit.ILGenerator`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`local` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`opcode` is a single-byte instruction, and `local` represents a local variable with an index greater than `Byte.MaxValue`.</exception>
  public void Emit(OpCode opcode, LocalBuilder local);

  /// <summary>Puts the specified instruction and a signature token onto the Microsoft intermediate language (MSIL) stream of instructions.</summary>
  /// <param name="opcode">The MSIL instruction to be emitted onto the stream.</param>
  /// <param name="signature">A helper for constructing a signature token.</param>
  /// <exception cref="T:System.ArgumentNullException">`signature` is `null`.</exception>
  public void Emit(OpCode opcode, SignatureHelper signature);

  /// <summary>Puts the specified instruction and metadata token for the specified field onto the Microsoft intermediate language (MSIL) stream of instructions.</summary>
  /// <param name="opcode">The MSIL instruction to be emitted onto the stream.</param>
  /// <param name="field">A `FieldInfo` representing a field.</param>
  public void Emit(OpCode opcode, FieldInfo field);

  /// <summary>Puts the specified instruction onto the Microsoft intermediate language (MSIL) stream followed by the metadata token for the given method.</summary>
  /// <param name="opcode">The MSIL instruction to be emitted onto the stream.</param>
  /// <param name="meth">A `MethodInfo` representing a method.</param>
  /// <exception cref="T:System.ArgumentNullException">`meth` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`meth` is a generic method for which the `System.Reflection.MethodBase.IsGenericMethodDefinition` property is `false`.</exception>
  public void Emit(OpCode opcode, MethodInfo meth);

  /// <summary>Puts the specified instruction and character argument onto the Microsoft intermediate language (MSIL) stream of instructions.</summary>
  /// <param name="opcode">The MSIL instruction to be put onto the stream.</param>
  /// <param name="arg">The character argument pushed onto the stream immediately after the instruction.</param>
  public void Emit(OpCode opcode, sbyte arg);

  /// <summary>Puts the specified instruction and numerical argument onto the Microsoft intermediate language (MSIL) stream of instructions.</summary>
  /// <param name="opcode">The MSIL instruction to be put onto the stream.</param>
  /// <param name="arg">The `System.Single` argument pushed onto the stream immediately after the instruction.</param>
  public void Emit(OpCode opcode, float arg);

  /// <summary>Puts the specified instruction onto the Microsoft intermediate language (MSIL) stream followed by the metadata token for the given string.</summary>
  /// <param name="opcode">The MSIL instruction to be emitted onto the stream.</param>
  /// <param name="str">The `String` to be emitted.</param>
  public void Emit(OpCode opcode, string str);

  /// <summary>Puts the specified instruction onto the Microsoft intermediate language (MSIL) stream followed by the metadata token for the given type.</summary>
  /// <param name="opcode">The MSIL instruction to be put onto the stream.</param>
  /// <param name="cls">A `Type`.</param>
  /// <exception cref="T:System.ArgumentNullException">`cls` is `null`.</exception>
  public void Emit(OpCode opcode, Type cls);

  /// <summary>Puts a `call` or `callvirt` instruction onto the Microsoft intermediate language (MSIL) stream to call a `varargs` method.</summary>
  /// <param name="opcode">The MSIL instruction to be emitted onto the stream. Must be `System.Reflection.Emit.OpCodes.Call`, `System.Reflection.Emit.OpCodes.Callvirt`, or `System.Reflection.Emit.OpCodes.Newobj`.</param>
  /// <param name="methodInfo">The `varargs` method to be called.</param>
  /// <param name="optionalParameterTypes">The types of the optional arguments if the method is a `varargs` method; otherwise, `null`.</param>
  /// <exception cref="T:System.ArgumentException">`opcode` does not specify a method call.</exception>
  /// <exception cref="T:System.ArgumentNullException">`methodInfo` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The calling convention for the method is not `varargs`, but optional parameter types are supplied. This exception is thrown in the .NET Framework versions 1.0 and 1.1, In subsequent versions, no exception is thrown.</exception>
  public void EmitCall(OpCode opcode, MethodInfo methodInfo, Type[] optionalParameterTypes);

  /// <summary>Puts a `System.Reflection.Emit.OpCodes.Calli` instruction onto the Microsoft intermediate language (MSIL) stream, specifying a managed calling convention for the indirect call.</summary>
  /// <param name="opcode">The MSIL instruction to be emitted onto the stream. Must be `System.Reflection.Emit.OpCodes.Calli`.</param>
  /// <param name="callingConvention">The managed calling convention to be used.</param>
  /// <param name="returnType">The `System.Type` of the result.</param>
  /// <param name="parameterTypes">The types of the required arguments to the instruction.</param>
  /// <param name="optionalParameterTypes">The types of the optional arguments for `varargs` calls.</param>
  /// <exception cref="T:System.InvalidOperationException">`optionalParameterTypes` is not `null`, but `callingConvention` does not include the `System.Reflection.CallingConventions.VarArgs` flag.</exception>
  public void EmitCalli(OpCode opcode, CallingConventions callingConvention, Type returnType, Type[] parameterTypes, Type[] optionalParameterTypes);

  /// <summary>Puts a `System.Reflection.Emit.OpCodes.Calli` instruction onto the Microsoft intermediate language (MSIL) stream, specifying an unmanaged calling convention for the indirect call.</summary>
  /// <param name="opcode">The MSIL instruction to be emitted onto the stream. Must be `System.Reflection.Emit.OpCodes.Calli`.</param>
  /// <param name="unmanagedCallConv">The unmanaged calling convention to be used.</param>
  /// <param name="returnType">The `System.Type` of the result.</param>
  /// <param name="parameterTypes">The types of the required arguments to the instruction.</param>
  public void EmitCalli(OpCode opcode, CallingConvention unmanagedCallConv, Type returnType, Type[] parameterTypes);

  /// <summary>Call `EmitCalli(functionPointerType)`.</summary>
  public void EmitCalli(Type functionPointerType);

  /// <summary>Emits the Microsoft intermediate language (MSIL) necessary to call `erload:System.Console.WriteLine` with the given local variable.</summary>
  /// <param name="localBuilder">The local variable whose value is to be written to the console.</param>
  /// <exception cref="T:System.ArgumentException">The type of `localBuilder` is `System.Reflection.Emit.TypeBuilder` or `System.Reflection.Emit.EnumBuilder`, which are not supported. -or- There is no overload of `erload:System.Console.WriteLine` that accepts the type of `localBuilder`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`localBuilder` is `null`.</exception>
  public void EmitWriteLine(LocalBuilder localBuilder);

  /// <summary>Emits the Microsoft intermediate language (MSIL) necessary to call `erload:System.Console.WriteLine` with the given field.</summary>
  /// <param name="fld">The field whose value is to be written to the console.</param>
  /// <exception cref="T:System.ArgumentException">There is no overload of the `erload:System.Console.WriteLine` method that accepts the type of the specified field.</exception>
  /// <exception cref="T:System.ArgumentNullException">`fld` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type of the field is `System.Reflection.Emit.TypeBuilder` or `System.Reflection.Emit.EnumBuilder`, which are not supported.</exception>
  public void EmitWriteLine(FieldInfo fld);

  /// <summary>Emits the Microsoft intermediate language (MSIL) to call `erload:System.Console.WriteLine` with a string.</summary>
  /// <param name="value">The string to be printed.</param>
  public void EmitWriteLine(string value);

  /// <summary>Ends an exception block.</summary>
  /// <exception cref="T:System.InvalidOperationException">The end exception block occurs in an unexpected place in the code stream.</exception>
  /// <exception cref="T:System.NotSupportedException">The Microsoft intermediate language (MSIL) being generated is not currently in an exception block.</exception>
  public void EndExceptionBlock();

  /// <summary>Ends a lexical scope.</summary>
  /// <exception cref="T:System.NotSupportedException">This `System.Reflection.Emit.ILGenerator` belongs to a `System.Reflection.Emit.DynamicMethod`.</exception>
  public void EndScope();

  /// <summary>Marks the Microsoft intermediate language (MSIL) stream's current position with the given label.</summary>
  /// <param name="loc">The label for which to set an index.</param>
  /// <exception cref="T:System.ArgumentException">`loc` represents an invalid index into the label array. -or- An index for `loc` has already been defined.</exception>
  public void MarkLabel(Label loc);

  /// <summary>Marks a sequence point in the Microsoft intermediate language (MSIL) stream.</summary>
  /// <param name="document">The document for which the sequence point is being defined.</param>
  /// <param name="startLine">The line where the sequence point begins.</param>
  /// <param name="startColumn">The column in the line where the sequence point begins.</param>
  /// <param name="endLine">The line where the sequence point ends.</param>
  /// <param name="endColumn">The column in the line where the sequence point ends.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startLine` or `endLine` is &lt;= 0.</exception>
  /// <exception cref="T:System.NotSupportedException">This `System.Reflection.Emit.ILGenerator` belongs to a `System.Reflection.Emit.DynamicMethod`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`document` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`document` is not valid.</exception>
  public void MarkSequencePoint(ISymbolDocumentWriter document, int startLine, int startColumn, int endLine, int endColumn);

  /// <summary>Emits an instruction to throw an exception.</summary>
  /// <param name="excType">The class of the type of exception to throw.</param>
  /// <exception cref="T:System.ArgumentException">`excType` is not the `System.Exception` class or a derived class of `System.Exception`. -or- The type does not have a parameterless constructor.</exception>
  /// <exception cref="T:System.ArgumentNullException">`excType` is `null`.</exception>
  public void ThrowException(Type excType);

  /// <summary>Specifies the namespace to be used in evaluating locals and watches for the current active lexical scope.</summary>
  /// <param name="usingNamespace">The namespace to be used in evaluating locals and watches for the current active lexical scope.</param>
  /// <exception cref="T:System.ArgumentException">Length of `usingNamespace` is zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">`usingNamespace` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">This `System.Reflection.Emit.ILGenerator` belongs to a `System.Reflection.Emit.DynamicMethod`.</exception>
  public void UsingNamespace(string usingNamespace);
}
