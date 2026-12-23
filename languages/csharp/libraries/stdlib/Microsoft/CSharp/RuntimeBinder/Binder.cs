using Microsoft.CSharp.RuntimeBinder;

/// <summary>Contains factory methods to create dynamic call site binders for CSharp.</summary>
public class Binder {

  /// <summary>Initializes a new CSharp binary operation binder.</summary>
  /// <param name="flags">The flags with which to initialize the binder.</param>
  /// <param name="operation">The binary operation kind.</param>
  /// <param name="context">The `System.Type` that indicates where this operation is used.</param>
  /// <param name="argumentInfo">The sequence of `Microsoft.CSharp.RuntimeBinder.CSharpArgumentInfo` instances for the arguments to this operation.</param>
  /// <returns>A new CSharp binary operation binder.</returns>
  public static CallSiteBinder BinaryOperation(CSharpBinderFlags flags, ExpressionType operation, Type context, IEnumerable<CSharpArgumentInfo> argumentInfo);

  /// <summary>Initializes a new CSharp convert binder.</summary>
  /// <param name="flags">The flags with which to initialize the binder.</param>
  /// <param name="type">The type to convert to.</param>
  /// <param name="context">The `System.Type` that indicates where this operation is used.</param>
  /// <returns>A new CSharp convert binder.</returns>
  public static CallSiteBinder Convert(CSharpBinderFlags flags, Type type, Type context);

  /// <summary>Initializes a new CSharp get index binder.</summary>
  /// <param name="flags">The flags with which to initialize the binder.</param>
  /// <param name="context">The `System.Type` that indicates where this operation is used.</param>
  /// <param name="argumentInfo">The sequence of `Microsoft.CSharp.RuntimeBinder.CSharpArgumentInfo` instances for the arguments to this operation.</param>
  /// <returns>A new CSharp get index binder.</returns>
  public static CallSiteBinder GetIndex(CSharpBinderFlags flags, Type context, IEnumerable<CSharpArgumentInfo> argumentInfo);

  /// <summary>Initializes a new CSharp get member binder.</summary>
  /// <param name="flags">The flags with which to initialize the binder.</param>
  /// <param name="name">The name of the member to get.</param>
  /// <param name="context">The `System.Type` that indicates where this operation is used.</param>
  /// <param name="argumentInfo">The sequence of `Microsoft.CSharp.RuntimeBinder.CSharpArgumentInfo` instances for the arguments to this operation.</param>
  /// <returns>A new CSharp get member binder.</returns>
  public static CallSiteBinder GetMember(CSharpBinderFlags flags, string name, Type context, IEnumerable<CSharpArgumentInfo> argumentInfo);

  /// <summary>Initializes a new CSharp invoke binder.</summary>
  /// <param name="flags">The flags with which to initialize the binder.</param>
  /// <param name="context">The `System.Type` that indicates where this operation is used.</param>
  /// <param name="argumentInfo">The sequence of `Microsoft.CSharp.RuntimeBinder.CSharpArgumentInfo` instances for the arguments to this operation.</param>
  /// <returns>A new CSharp invoke binder.</returns>
  public static CallSiteBinder Invoke(CSharpBinderFlags flags, Type context, IEnumerable<CSharpArgumentInfo> argumentInfo);

  /// <summary>Initializes a new CSharp invoke constructor binder.</summary>
  /// <param name="flags">The flags with which to initialize the binder.</param>
  /// <param name="context">The `System.Type` that indicates where this operation is used.</param>
  /// <param name="argumentInfo">The sequence of `Microsoft.CSharp.RuntimeBinder.CSharpArgumentInfo` instances for the arguments to this operation.</param>
  /// <returns>A new CSharp invoke constructor binder.</returns>
  public static CallSiteBinder InvokeConstructor(CSharpBinderFlags flags, Type context, IEnumerable<CSharpArgumentInfo> argumentInfo);

  /// <summary>Initializes a new CSharp invoke member binder.</summary>
  /// <param name="flags">The flags with which to initialize the binder.</param>
  /// <param name="name">The name of the member to invoke.</param>
  /// <param name="typeArguments">The list of type arguments specified for this invoke.</param>
  /// <param name="context">The `System.Type` that indicates where this operation is used.</param>
  /// <param name="argumentInfo">The sequence of `Microsoft.CSharp.RuntimeBinder.CSharpArgumentInfo` instances for the arguments to this operation.</param>
  /// <returns>A new CSharp invoke member binder.</returns>
  public static CallSiteBinder InvokeMember(CSharpBinderFlags flags, string name, IEnumerable<Type> typeArguments, Type context, IEnumerable<CSharpArgumentInfo> argumentInfo);

  /// <summary>Initializes a new CSharp is event binder.</summary>
  /// <param name="flags">The flags with which to initialize the binder.</param>
  /// <param name="name">The name of the event to look for.</param>
  /// <param name="context">The `System.Type` that indicates where this operation is used.</param>
  /// <returns>A new CSharp is event binder.</returns>
  public static CallSiteBinder IsEvent(CSharpBinderFlags flags, string name, Type context);

  /// <summary>Initializes a new CSharp set index binder.</summary>
  /// <param name="flags">The flags with which to initialize the binder.</param>
  /// <param name="context">The `System.Type` that indicates where this operation is used.</param>
  /// <param name="argumentInfo">The sequence of `Microsoft.CSharp.RuntimeBinder.CSharpArgumentInfo` instances for the arguments to this operation.</param>
  /// <returns>A new CSharp set index binder.</returns>
  public static CallSiteBinder SetIndex(CSharpBinderFlags flags, Type context, IEnumerable<CSharpArgumentInfo> argumentInfo);

  /// <summary>Initializes a new CSharp set member binder.</summary>
  /// <param name="flags">The flags with which to initialize the binder.</param>
  /// <param name="name">The name of the member to set.</param>
  /// <param name="context">The `System.Type` that indicates where this operation is used.</param>
  /// <param name="argumentInfo">The sequence of `Microsoft.CSharp.RuntimeBinder.CSharpArgumentInfo` instances for the arguments to this operation.</param>
  /// <returns>A new CSharp set member binder.</returns>
  public static CallSiteBinder SetMember(CSharpBinderFlags flags, string name, Type context, IEnumerable<CSharpArgumentInfo> argumentInfo);

  /// <summary>Initializes a new CSharp unary operation binder.</summary>
  /// <param name="flags">The flags with which to initialize the binder.</param>
  /// <param name="operation">The unary operation kind.</param>
  /// <param name="context">The `System.Type` that indicates where this operation is used.</param>
  /// <param name="argumentInfo">The sequence of `Microsoft.CSharp.RuntimeBinder.CSharpArgumentInfo` instances for the arguments to this operation.</param>
  /// <returns>A new CSharp unary operation binder.</returns>
  public static CallSiteBinder UnaryOperation(CSharpBinderFlags flags, ExpressionType operation, Type context, IEnumerable<CSharpArgumentInfo> argumentInfo);
}
