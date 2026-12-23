using System.Numerics.Colors;

/// <summary>Use `Argb` from `System.Numerics.Colors.Argb`1`.</summary>
public struct Argb<T> {

  /// <summary>Access the `T` property `Argb.A`.</summary>
  public T A { get; set; }

  /// <summary>Access the `T` property `Argb.B`.</summary>
  public T B { get; set; }

  /// <summary>Access the `T` property `Argb.G`.</summary>
  public T G { get; set; }

  /// <summary>Access the `T` property `Argb.R`.</summary>
  public T R { get; set; }

  /// <summary>Call `new Argb(values)`.</summary>
  public Argb(ReadOnlySpan<T> values);

  /// <summary>Call `new Argb(a, r, g, b)`.</summary>
  public Argb(T a, T r, T g, T b);

  /// <summary>Call `CopyTo(destination)`.</summary>
  public void CopyTo(Span<T> destination);

  /// <summary>Call `Equals(other)` to obtain a `bool` value.</summary>
  public bool Equals(Argb<T> other);

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Call `ToRgba()` to obtain a `Rgba&lt;T&gt;` value.</summary>
  public Rgba<T> ToRgba();

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();
}
