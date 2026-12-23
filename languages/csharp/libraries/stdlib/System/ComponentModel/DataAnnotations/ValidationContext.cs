using System.ComponentModel.DataAnnotations;

/// <summary>Describes the context in which a validation check is performed.</summary>
public class ValidationContext {

  /// <summary>Gets or sets the name of the member to validate.</summary>
  /// <returns>The name of the member to validate.</returns>
  public string DisplayName { get; set; }

  /// <summary>Gets the dictionary of key/value pairs that is associated with this context.</summary>
  /// <returns>The dictionary of the key/value pairs for this context.</returns>
  public IDictionary<object,object> Items { get; }

  /// <summary>Gets or sets the name of the member to validate.</summary>
  /// <returns>The name of the member to validate.</returns>
  public string MemberName { get; set; }

  /// <summary>Gets the object to validate.</summary>
  /// <returns>The object to validate.</returns>
  public object ObjectInstance { get; }

  /// <summary>Gets the type of the object to validate.</summary>
  /// <returns>The type of the object to validate.</returns>
  public Type ObjectType { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.ValidationContext` class using the specified object instance.</summary>
  /// <param name="instance">The object instance to validate. It cannot be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`instance` is `null`.</exception>
  public ValidationContext(object instance);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.ValidationContext` class using the specified object and an optional property bag.</summary>
  /// <param name="instance">The object instance to validate. It cannot be `null`.</param>
  /// <param name="items">An optional set of key/value pairs to make available to consumers.</param>
  /// <exception cref="T:System.ArgumentNullException">`instance` is `null`.</exception>
  public ValidationContext(object instance, IDictionary<object,object> items);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.ValidationContext` class using the service provider and dictionary of service consumers.</summary>
  /// <param name="instance">The object to validate. This parameter is required.</param>
  /// <param name="serviceProvider">The object that implements the `System.IServiceProvider` interface. This parameter is optional.</param>
  /// <param name="items">A dictionary of key/value pairs to make available to the service consumers. This parameter is optional.</param>
  /// <exception cref="T:System.ArgumentNullException">`instance` is `null`.</exception>
  public ValidationContext(object instance, IServiceProvider serviceProvider, IDictionary<object,object> items);

  /// <summary>Constructs a `System.ComponentModel.DataAnnotations.ValidationContext` for a given object instance with a `displayName`, an optional `serviceProvider`, and an optional property bag of `items`.</summary>
  /// <param name="instance">The object instance being validated. It cannot be `null`.</param>
  /// <param name="displayName">The display name associated with the object instance.</param>
  /// <param name="serviceProvider">Optional `System.IServiceProvider` to use when `System.ComponentModel.DataAnnotations.ValidationContext.GetService(System.Type)` is called. If it is `null`, `System.ComponentModel.DataAnnotations.ValidationContext.GetService(System.Type)` will always return `null`.</param>
  /// <param name="items">Optional set of key/value pairs to make available to consumers via `System.ComponentModel.DataAnnotations.ValidationContext.Items`. If `null`, an empty dictionary will be created. If not `null`, the set of key/value pairs will be copied into a new dictionary, preventing consumers from modifying the original dictionary.</param>
  /// <exception cref="T:System.ArgumentNullException">When `instance` is `null`</exception>
  public ValidationContext(object instance, string displayName, IServiceProvider serviceProvider, IDictionary<object,object> items);

  /// <summary>Returns the service that provides custom validation.</summary>
  /// <param name="serviceType">The type of the service to use for validation.</param>
  /// <returns>An instance of the service, or `null` if the service is not available.</returns>
  public object GetService(Type serviceType);

  /// <summary>Initializes the `System.ComponentModel.DataAnnotations.ValidationContext` using a service provider that can return service instances by type when `System.Web.Mvc.IDependencyResolver.GetService(System.Type)` is called.</summary>
  /// <param name="serviceProvider">The service provider.</param>
  public void InitializeServiceProvider(Func<Type,object> serviceProvider);
}
