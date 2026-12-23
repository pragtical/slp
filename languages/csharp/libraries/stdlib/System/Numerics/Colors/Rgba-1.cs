using System.Numerics.Colors;

/// <summary>Use `Rgba` from `System.Numerics.Colors.Rgba`1`.</summary>
public struct Rgba<T> {

  /// <summary>Access the `T` property `Rgba.A`.</summary>
  public T A { get; set; }

  /// <summary>Access the `T` property `Rgba.B`.</summary>
  public T B { get; set; }

  /// <summary>Access the `T` property `Rgba.G`.</summary>
  public T G { get; set; }

  /// <summary>Access the `T` property `Rgba.R`.</summary>
  public T R { get; set; }

  /// <summary>Call `new Rgba(values)`.</summary>
  public Rgba(ReadOnlySpan<T> values);

  /// <summary>Call `new Rgba(r, g, b, a)`.</summary>
  public Rgba(T r, T g, T b, T a);

  /// <summary>Call `CopyTo(destination)`.</summary>
  public void CopyTo(Span<T> destination);

  /// <summary>Call `Equals(other)` to obtain a `bool` value.</summary>
  public bool Equals(Rgba<T> other);

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Call `ToArgb()` to obtain a `Argb&lt;T&gt;` value.</summary>
  public Argb<T> ToArgb();

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();
}
