using System.Dynamic;

/// <summary>Represents the dynamic binding and a binding logic of an object participating in the dynamic binding.</summary>
public class DynamicMetaObject {

  /// <summary>Represents an empty array of type `System.Dynamic.DynamicMetaObject`. This field is read only.</summary>
  public static DynamicMetaObject[] EmptyMetaObjects;

  /// <summary>The expression representing the `System.Dynamic.DynamicMetaObject` during the dynamic binding process.</summary>
  /// <returns>The expression representing the `System.Dynamic.DynamicMetaObject` during the dynamic binding process.</returns>
  public Expression Expression { get; }

  /// <summary>Gets a value indicating whether the `System.Dynamic.DynamicMetaObject` has the runtime value.</summary>
  /// <returns>`true` if the `System.Dynamic.DynamicMetaObject` has the runtime value; otherwise, `false`.</returns>
  public bool HasValue { get; }

  /// <summary>Gets the limit type of the `System.Dynamic.DynamicMetaObject`.</summary>
  /// <returns>`System.Dynamic.DynamicMetaObject.RuntimeType` if runtime value is available, a type of the `System.Dynamic.DynamicMetaObject.Expression` otherwise.</returns>
  public Type LimitType { get; }

  /// <summary>The set of binding restrictions under which the binding is valid.</summary>
  /// <returns>The set of binding restrictions.</returns>
  public BindingRestrictions Restrictions { get; }

  /// <summary>Gets the `System.Type` of the runtime value or null if the `System.Dynamic.DynamicMetaObject` has no value associated with it.</summary>
  /// <returns>The `System.Type` of the runtime value or null.</returns>
  public Type RuntimeType { get; }

  /// <summary>The runtime value represented by this `System.Dynamic.DynamicMetaObject`.</summary>
  /// <returns>The runtime value represented by this `System.Dynamic.DynamicMetaObject`.</returns>
  public object Value { get; }

  /// <summary>Initializes a new instance of the `System.Dynamic.DynamicMetaObject` class.</summary>
  /// <param name="expression">The expression representing this `System.Dynamic.DynamicMetaObject` during the dynamic binding process.</param>
  /// <param name="restrictions">The set of binding restrictions under which the binding is valid.</param>
  public DynamicMetaObject(Expression expression, BindingRestrictions restrictions);

  /// <summary>Initializes a new instance of the `System.Dynamic.DynamicMetaObject` class.</summary>
  /// <param name="expression">The expression representing this `System.Dynamic.DynamicMetaObject` during the dynamic binding process.</param>
  /// <param name="restrictions">The set of binding restrictions under which the binding is valid.</param>
  /// <param name="value">The runtime value represented by the `System.Dynamic.DynamicMetaObject`.</param>
  public DynamicMetaObject(Expression expression, BindingRestrictions restrictions, object value);

  /// <summary>Performs the binding of the dynamic binary operation.</summary>
  /// <param name="binder">An instance of the `System.Dynamic.BinaryOperationBinder` that represents the details of the dynamic operation.</param>
  /// <param name="arg">An instance of the `System.Dynamic.DynamicMetaObject` representing the right hand side of the binary operation.</param>
  /// <returns>The new `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject BindBinaryOperation(BinaryOperationBinder binder, DynamicMetaObject arg);

  /// <summary>Performs the binding of the dynamic conversion operation.</summary>
  /// <param name="binder">An instance of the `System.Dynamic.ConvertBinder` that represents the details of the dynamic operation.</param>
  /// <returns>The new `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject BindConvert(ConvertBinder binder);

  /// <summary>Performs the binding of the dynamic create instance operation.</summary>
  /// <param name="binder">An instance of the `System.Dynamic.CreateInstanceBinder` that represents the details of the dynamic operation.</param>
  /// <param name="args">An array of `System.Dynamic.DynamicMetaObject` instances - arguments to the create instance operation.</param>
  /// <returns>The new `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject BindCreateInstance(CreateInstanceBinder binder, DynamicMetaObject[] args);

  /// <summary>Performs the binding of the dynamic delete index operation.</summary>
  /// <param name="binder">An instance of the `System.Dynamic.DeleteIndexBinder` that represents the details of the dynamic operation.</param>
  /// <param name="indexes">An array of `System.Dynamic.DynamicMetaObject` instances - indexes for the delete index operation.</param>
  /// <returns>The new `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject BindDeleteIndex(DeleteIndexBinder binder, DynamicMetaObject[] indexes);

  /// <summary>Performs the binding of the dynamic delete member operation.</summary>
  /// <param name="binder">An instance of the `System.Dynamic.DeleteMemberBinder` that represents the details of the dynamic operation.</param>
  /// <returns>The new `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject BindDeleteMember(DeleteMemberBinder binder);

  /// <summary>Performs the binding of the dynamic get index operation.</summary>
  /// <param name="binder">An instance of the `System.Dynamic.GetIndexBinder` that represents the details of the dynamic operation.</param>
  /// <param name="indexes">An array of `System.Dynamic.DynamicMetaObject` instances - indexes for the get index operation.</param>
  /// <returns>The new `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject BindGetIndex(GetIndexBinder binder, DynamicMetaObject[] indexes);

  /// <summary>Performs the binding of the dynamic get member operation.</summary>
  /// <param name="binder">An instance of the `System.Dynamic.GetMemberBinder` that represents the details of the dynamic operation.</param>
  /// <returns>The new `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject BindGetMember(GetMemberBinder binder);

  /// <summary>Performs the binding of the dynamic invoke operation.</summary>
  /// <param name="binder">An instance of the `System.Dynamic.InvokeBinder` that represents the details of the dynamic operation.</param>
  /// <param name="args">An array of `System.Dynamic.DynamicMetaObject` instances - arguments to the invoke operation.</param>
  /// <returns>The new `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject BindInvoke(InvokeBinder binder, DynamicMetaObject[] args);

  /// <summary>Performs the binding of the dynamic invoke member operation.</summary>
  /// <param name="binder">An instance of the `System.Dynamic.InvokeMemberBinder` that represents the details of the dynamic operation.</param>
  /// <param name="args">An array of `System.Dynamic.DynamicMetaObject` instances - arguments to the invoke member operation.</param>
  /// <returns>The new `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject BindInvokeMember(InvokeMemberBinder binder, DynamicMetaObject[] args);

  /// <summary>Performs the binding of the dynamic set index operation.</summary>
  /// <param name="binder">An instance of the `System.Dynamic.SetIndexBinder` that represents the details of the dynamic operation.</param>
  /// <param name="indexes">An array of `System.Dynamic.DynamicMetaObject` instances - indexes for the set index operation.</param>
  /// <param name="value">The `System.Dynamic.DynamicMetaObject` representing the value for the set index operation.</param>
  /// <returns>The new `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject BindSetIndex(SetIndexBinder binder, DynamicMetaObject[] indexes, DynamicMetaObject value);

  /// <summary>Performs the binding of the dynamic set member operation.</summary>
  /// <param name="binder">An instance of the `System.Dynamic.SetMemberBinder` that represents the details of the dynamic operation.</param>
  /// <param name="value">The `System.Dynamic.DynamicMetaObject` representing the value for the set member operation.</param>
  /// <returns>The new `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject BindSetMember(SetMemberBinder binder, DynamicMetaObject value);

  /// <summary>Performs the binding of the dynamic unary operation.</summary>
  /// <param name="binder">An instance of the `System.Dynamic.UnaryOperationBinder` that represents the details of the dynamic operation.</param>
  /// <returns>The new `System.Dynamic.DynamicMetaObject` representing the result of the binding.</returns>
  public DynamicMetaObject BindUnaryOperation(UnaryOperationBinder binder);

  /// <summary>Creates a meta-object for the specified object.</summary>
  /// <param name="value">The object to get a meta-object for.</param>
  /// <param name="expression">The expression representing this `System.Dynamic.DynamicMetaObject` during the dynamic binding process.</param>
  /// <returns>If the given object implements `System.Dynamic.IDynamicMetaObjectProvider` and is not a remote object from outside the current AppDomain, returns the object's specific meta-object returned by `System.Dynamic.IDynamicMetaObjectProvider.GetMetaObject(System.Linq.Expressions.Expression)`. Otherwise a plain new meta-object with no restrictions is created and returned.</returns>
  public static DynamicMetaObject Create(object value, Expression expression);

  /// <summary>Returns the enumeration of all dynamic member names.</summary>
  /// <returns>The list of dynamic member names.</returns>
  public IEnumerable<string> GetDynamicMemberNames();
}
