using System.Linq.Expressions;

/// <summary>Specifies what kind of jump this `System.Linq.Expressions.GotoExpression` represents.</summary>
public enum GotoExpressionKind {

  /// <summary>A `System.Linq.Expressions.GotoExpression` that represents a jump to some location.</summary>
  Goto,

  /// <summary>A `System.Linq.Expressions.GotoExpression` that represents a return statement.</summary>
  Return,

  /// <summary>A `System.Linq.Expressions.GotoExpression` that represents a break statement.</summary>
  Break,

  /// <summary>A `System.Linq.Expressions.GotoExpression` that represents a continue statement.</summary>
  Continue,
}
