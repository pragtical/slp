using Microsoft.Extensions.DependencyInjection;

/// <summary>Default implementation of `Microsoft.Extensions.DependencyInjection.IServiceCollection`.</summary>
public class ServiceCollection {

  /// <summary>Access the `int` property `ServiceCollection.Count`.</summary>
  public int Count { get; }

  /// <summary>Access the `bool` property `ServiceCollection.IsReadOnly`.</summary>
  public bool IsReadOnly { get; }

  /// <summary>Access the `ServiceDescriptor` property `ServiceCollection.Item`.</summary>
  public ServiceDescriptor Item { get; set; }

  /// <summary>Call `new ServiceCollection()`.</summary>
  public ServiceCollection();

  /// <summary>Call `Clear()`.</summary>
  public void Clear();

  /// <summary>Call `Contains(item)` to obtain a `bool` value.</summary>
  public bool Contains(ServiceDescriptor item);

  /// <summary>Call `CopyTo(array, arrayIndex)`.</summary>
  public void CopyTo(ServiceDescriptor[] array, int arrayIndex);

  /// <summary>Call `GetEnumerator()` to obtain a `IEnumerator&lt;ServiceDescriptor&gt;` value.</summary>
  public IEnumerator<ServiceDescriptor> GetEnumerator();

  /// <summary>Call `IndexOf(item)` to obtain a `int` value.</summary>
  public int IndexOf(ServiceDescriptor item);

  /// <summary>Call `Insert(index, item)`.</summary>
  public void Insert(int index, ServiceDescriptor item);

  /// <summary>Makes this collection read-only.</summary>
  public void MakeReadOnly();

  /// <summary>Call `Remove(item)` to obtain a `bool` value.</summary>
  public bool Remove(ServiceDescriptor item);

  /// <summary>Call `RemoveAt(index)`.</summary>
  public void RemoveAt(int index);
}
