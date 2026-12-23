using System.Reflection.Metadata.Ecma335;

/// <summary>Emits branches and exception blocks in a method body.</summary>
public class ControlFlowBuilder {

  /// <summary>Call `new ControlFlowBuilder()`.</summary>
  public ControlFlowBuilder();

  /// <summary>Adds catch region.</summary>
  /// <param name="tryStart">Label marking the first instruction of the try block.</param>
  /// <param name="tryEnd">Label marking the instruction immediately following the try block.</param>
  /// <param name="handlerStart">Label marking the first instruction of the handler.</param>
  /// <param name="handlerEnd">Label marking the instruction immediately following the handler.</param>
  /// <param name="catchType">The type of exception to be caught: `System.Reflection.Metadata.TypeDefinitionHandle`, `System.Reflection.Metadata.TypeReferenceHandle` or `System.Reflection.Metadata.TypeSpecificationHandle`.</param>
  /// <exception cref="T:System.ArgumentException">A label was not defined by an instruction encoder this builder is associated with. -or- `catchType` is not a valid type handle.</exception>
  /// <exception cref="T:System.ArgumentNullException">A label has default value.</exception>
  public void AddCatchRegion(LabelHandle tryStart, LabelHandle tryEnd, LabelHandle handlerStart, LabelHandle handlerEnd, EntityHandle catchType);

  /// <summary>Adds fault region.</summary>
  /// <param name="tryStart">Label marking the first instruction of the try block.</param>
  /// <param name="tryEnd">Label marking the instruction immediately following the try block.</param>
  /// <param name="handlerStart">Label marking the first instruction of the handler.</param>
  /// <param name="handlerEnd">Label marking the instruction immediately following the handler.</param>
  /// <exception cref="T:System.ArgumentException">A label was not defined by an instruction encoder this builder is associated with.</exception>
  /// <exception cref="T:System.ArgumentNullException">A label has default value.</exception>
  public void AddFaultRegion(LabelHandle tryStart, LabelHandle tryEnd, LabelHandle handlerStart, LabelHandle handlerEnd);

  /// <summary>Adds catch region.</summary>
  /// <param name="tryStart">Label marking the first instruction of the try block.</param>
  /// <param name="tryEnd">Label marking the instruction immediately following the try block.</param>
  /// <param name="handlerStart">Label marking the first instruction of the handler.</param>
  /// <param name="handlerEnd">Label marking the instruction immediately following the handler.</param>
  /// <param name="filterStart">Label marking the first instruction of the filter block.</param>
  /// <exception cref="T:System.ArgumentException">A label was not defined by an instruction encoder this builder is associated with.</exception>
  /// <exception cref="T:System.ArgumentNullException">A label has default value.</exception>
  public void AddFilterRegion(LabelHandle tryStart, LabelHandle tryEnd, LabelHandle handlerStart, LabelHandle handlerEnd, LabelHandle filterStart);

  /// <summary>Adds finally region.</summary>
  /// <param name="tryStart">Label marking the first instruction of the try block.</param>
  /// <param name="tryEnd">Label marking the instruction immediately following the try block.</param>
  /// <param name="handlerStart">Label marking the first instruction of the handler.</param>
  /// <param name="handlerEnd">Label marking the instruction immediately following the handler.</param>
  /// <exception cref="T:System.ArgumentException">A label was not defined by an instruction encoder this builder is associated with.</exception>
  /// <exception cref="T:System.ArgumentNullException">A label has default value.</exception>
  public void AddFinallyRegion(LabelHandle tryStart, LabelHandle tryEnd, LabelHandle handlerStart, LabelHandle handlerEnd);

  /// <summary>Clears the object's internal state, allowing the same instance to be reused.</summary>
  public void Clear();
}
