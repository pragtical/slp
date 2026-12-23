using System.Runtime.InteropServices.JavaScript;

/// <summary>Use `JSMarshalerType` from `System.Runtime.InteropServices.JavaScript.JSMarshalerType`.</summary>
public class JSMarshalerType {

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.Void`.</summary>
  public static JSMarshalerType Void { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.Discard`.</summary>
  public static JSMarshalerType Discard { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.Boolean`.</summary>
  public static JSMarshalerType Boolean { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.Byte`.</summary>
  public static JSMarshalerType Byte { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.Char`.</summary>
  public static JSMarshalerType Char { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.Int16`.</summary>
  public static JSMarshalerType Int16 { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.Int32`.</summary>
  public static JSMarshalerType Int32 { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.Int52`.</summary>
  public static JSMarshalerType Int52 { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.BigInt64`.</summary>
  public static JSMarshalerType BigInt64 { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.Double`.</summary>
  public static JSMarshalerType Double { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.Single`.</summary>
  public static JSMarshalerType Single { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.IntPtr`.</summary>
  public static JSMarshalerType IntPtr { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.JSObject`.</summary>
  public static JSMarshalerType JSObject { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.Object`.</summary>
  public static JSMarshalerType Object { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.String`.</summary>
  public static JSMarshalerType String { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.Exception`.</summary>
  public static JSMarshalerType Exception { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.DateTime`.</summary>
  public static JSMarshalerType DateTime { get; }

  /// <summary>Access the `JSMarshalerType` property `JSMarshalerType.DateTimeOffset`.</summary>
  public static JSMarshalerType DateTimeOffset { get; }

  /// <summary>Call `JSMarshalerType.Nullable(primitive)` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Nullable(JSMarshalerType primitive);

  /// <summary>Call `JSMarshalerType.Task()` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Task();

  /// <summary>Call `JSMarshalerType.Task(result)` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Task(JSMarshalerType result);

  /// <summary>Call `JSMarshalerType.Array(element)` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Array(JSMarshalerType element);

  /// <summary>Call `JSMarshalerType.ArraySegment(element)` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType ArraySegment(JSMarshalerType element);

  /// <summary>Call `JSMarshalerType.Span(element)` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Span(JSMarshalerType element);

  /// <summary>Call `JSMarshalerType.Action()` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Action();

  /// <summary>Call `JSMarshalerType.Action(arg1)` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Action(JSMarshalerType arg1);

  /// <summary>Call `JSMarshalerType.Action(arg1, arg2)` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Action(JSMarshalerType arg1, JSMarshalerType arg2);

  /// <summary>Call `JSMarshalerType.Action(arg1, arg2, arg3)` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Action(JSMarshalerType arg1, JSMarshalerType arg2, JSMarshalerType arg3);

  /// <summary>Call `JSMarshalerType.Function(result)` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Function(JSMarshalerType result);

  /// <summary>Call `JSMarshalerType.Function(arg1, result)` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Function(JSMarshalerType arg1, JSMarshalerType result);

  /// <summary>Call `JSMarshalerType.Function(arg1, arg2, result)` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Function(JSMarshalerType arg1, JSMarshalerType arg2, JSMarshalerType result);

  /// <summary>Call `JSMarshalerType.Function(arg1, arg2, arg3, result)` to obtain a `JSMarshalerType` value.</summary>
  public static JSMarshalerType Function(JSMarshalerType arg1, JSMarshalerType arg2, JSMarshalerType arg3, JSMarshalerType result);
}
