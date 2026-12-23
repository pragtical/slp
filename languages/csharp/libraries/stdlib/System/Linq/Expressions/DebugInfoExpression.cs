using System.Linq.Expressions;

/// <summary>Emits or clears a sequence point for debug information. This allows the debugger to highlight the correct source code when debugging.</summary>
public class DebugInfoExpression : Expression {

  /// <summary>Gets the `System.Linq.Expressions.SymbolDocumentInfo` that represents the source file.</summary>
  /// <returns>The `System.Linq.Expressions.SymbolDocumentInfo` that represents the source file.</returns>
  public SymbolDocumentInfo Document { get; }

  /// <summary>Gets the end column of this `System.Linq.Expressions.DebugInfoExpression`.</summary>
  /// <returns>The number of the end column of the code that was used to generate the wrapped expression.</returns>
  public int EndColumn { get; }

  /// <summary>Gets the end line of this `System.Linq.Expressions.DebugInfoExpression`.</summary>
  /// <returns>The number of the end line of the code that was used to generate the wrapped expression.</returns>
  public int EndLine { get; }

  /// <summary>Gets the value to indicate if the `System.Linq.Expressions.DebugInfoExpression` is for clearing a sequence point.</summary>
  /// <returns>`true` if the `System.Linq.Expressions.DebugInfoExpression` is for clearing a sequence point; otherwise, `false`.</returns>
  public bool IsClear { get; }

  /// <summary>Returns the node type of this `System.Linq.Expressions.Expression`.</summary>
  /// <returns>The `System.Linq.Expressions.ExpressionType` that represents this expression.</returns>
  public ExpressionType NodeType { get; }

  /// <summary>Gets the start column of this `System.Linq.Expressions.DebugInfoExpression`.</summary>
  /// <returns>The number of the start column of the code that was used to generate the wrapped expression.</returns>
  public int StartColumn { get; }

  /// <summary>Gets the start line of this `System.Linq.Expressions.DebugInfoExpression`.</summary>
  /// <returns>The number of the start line of the code that was used to generate the wrapped expression.</returns>
  public int StartLine { get; }

  /// <summary>Gets the static type of the expression that this `System.Linq.Expressions.Expression` represents.</summary>
  /// <returns>The `System.Linq.Expressions.DebugInfoExpression.Type` that represents the static type of the expression.</returns>
  public Type Type { get; }
}
