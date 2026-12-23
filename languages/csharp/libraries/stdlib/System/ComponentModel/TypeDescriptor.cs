using System.ComponentModel;

/// <summary>Provides information about the characteristics for a component, such as its attributes, properties, and events. This class cannot be inherited.</summary>
public class TypeDescriptor {

  /// <summary>Gets or sets the provider for the Component Object Model (COM) type information for the target component.</summary>
  /// <returns>An `System.ComponentModel.IComNativeDescriptorHandler` instance representing the COM type information provider.</returns>
  public static IComNativeDescriptorHandler ComNativeDescriptorHandler { get; set; }

  /// <summary>Gets the type of the Component Object Model (COM) object represented by the target component.</summary>
  /// <returns>The `System.Type` of the COM object represented by this component, or `null` for non-COM objects.</returns>
  public static Type ComObjectType { get; }

  /// <summary>Gets a type that represents a type description provider for all interface types.</summary>
  /// <returns>A `System.Type` that represents a custom type description provider for all interface types.</returns>
  public static Type InterfaceType { get; }

  /// <summary>Occurs when the cache for a component is cleared.</summary>
  public static event RefreshEventHandler Refreshed;

  /// <summary>Adds class-level attributes to the target component instance.</summary>
  /// <param name="instance">An instance of the target component.</param>
  /// <param name="attributes">An array of `System.Attribute` objects to add to the component's class.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters is `null`.</exception>
  /// <returns>The newly created `System.ComponentModel.TypeDescriptionProvider` that was used to add the specified attributes.</returns>
  public static TypeDescriptionProvider AddAttributes(object instance, params Attribute[] attributes);

  /// <summary>Adds class-level attributes to the target component type.</summary>
  /// <param name="type">The `System.Type` of the target component.</param>
  /// <param name="attributes">An array of `System.Attribute` objects to add to the component's class.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters is `null`.</exception>
  /// <returns>The newly created `System.ComponentModel.TypeDescriptionProvider` that was used to add the specified attributes.</returns>
  public static TypeDescriptionProvider AddAttributes(Type type, params Attribute[] attributes);

  /// <summary>Adds an editor table for the given editor base type.</summary>
  /// <param name="editorBaseType">The editor base type to add the editor table for. If a table already exists for this type, this method will do nothing.</param>
  /// <param name="table">The `System.Collections.Hashtable` to add.</param>
  public static void AddEditorTable(Type editorBaseType, Hashtable table);

  /// <summary>Registers the type so it can be used by reflection-based providers in trimmed applications.</summary>
  public static void RegisterType<T>();

  /// <summary>Adds a type description provider for a single instance of a component.</summary>
  /// <param name="provider">The `System.ComponentModel.TypeDescriptionProvider` to add.</param>
  /// <param name="instance">An instance of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters are `null`.</exception>
  public static void AddProvider(TypeDescriptionProvider provider, object instance);

  /// <summary>Adds a type description provider for a component class.</summary>
  /// <param name="provider">The `System.ComponentModel.TypeDescriptionProvider` to add.</param>
  /// <param name="type">The `System.Type` of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters are `null`.</exception>
  public static void AddProvider(TypeDescriptionProvider provider, Type type);

  /// <summary>Adds a type description provider for a single instance of a component.</summary>
  /// <param name="provider">The `System.ComponentModel.TypeDescriptionProvider` to add.</param>
  /// <param name="instance">An instance of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters are `null`.</exception>
  public static void AddProviderTransparent(TypeDescriptionProvider provider, object instance);

  /// <summary>Adds a type description provider for a component class.</summary>
  /// <param name="provider">The `System.ComponentModel.TypeDescriptionProvider` to add.</param>
  /// <param name="type">The `System.Type` of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters are `null`.</exception>
  public static void AddProviderTransparent(TypeDescriptionProvider provider, Type type);

  /// <summary>Creates a primary-secondary association between two objects.</summary>
  /// <param name="primary">The primary `System.Object`.</param>
  /// <param name="secondary">The secondary `System.Object`.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters are `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`primary` is equal to `secondary`.</exception>
  public static void CreateAssociation(object primary, object secondary);

  /// <summary>Creates an instance of the designer associated with the specified component and of the specified type of designer.</summary>
  /// <param name="component">An `System.ComponentModel.IComponent` that specifies the component to associate with the designer.</param>
  /// <param name="designerBaseType">A `System.Type` that represents the type of designer to create.</param>
  /// <returns>An `System.ComponentModel.Design.IDesigner` that is an instance of the designer for the component, or `null` if no designer can be found.</returns>
  public static IDesigner CreateDesigner(IComponent component, Type designerBaseType);

  /// <summary>Creates a new event descriptor that is identical to an existing event descriptor, when passed the existing `System.ComponentModel.EventDescriptor`.</summary>
  /// <param name="componentType">The type of the component for which to create the new event.</param>
  /// <param name="oldEventDescriptor">The existing event information.</param>
  /// <param name="attributes">The new attributes.</param>
  /// <returns>A new `System.ComponentModel.EventDescriptor` that has merged the specified metadata attributes with the existing metadata attributes.</returns>
  public static EventDescriptor CreateEvent(Type componentType, EventDescriptor oldEventDescriptor, params Attribute[] attributes);

  /// <summary>Creates a new event descriptor that is identical to an existing event descriptor by dynamically generating descriptor information from a specified event on a type.</summary>
  /// <param name="componentType">The type of the component the event lives on.</param>
  /// <param name="name">The name of the event.</param>
  /// <param name="type">The type of the delegate that handles the event.</param>
  /// <param name="attributes">The attributes for this event.</param>
  /// <returns>An `System.ComponentModel.EventDescriptor` that is bound to a type.</returns>
  public static EventDescriptor CreateEvent(Type componentType, string name, Type type, params Attribute[] attributes);

  /// <summary>Creates an object that can substitute for another data type.</summary>
  /// <param name="provider">The service provider that provides a `System.ComponentModel.TypeDescriptionProvider` service. This parameter can be `null`.</param>
  /// <param name="objectType">The `System.Type` of object to create.</param>
  /// <param name="argTypes">An optional array of parameter types to be passed to the object's constructor. This parameter can be `null` or an array of zero length.</param>
  /// <param name="args">An optional array of parameter values to pass to the object's constructor. If not `null`, the number of elements must be the same as `argTypes`.</param>
  /// <exception cref="T:System.ArgumentNullException">`objectType` is `null`, or `args` is `null` when `argTypes` is not `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`argTypes` and `args` have different number of elements.</exception>
  /// <returns>An instance of the substitute data type if an associated `System.ComponentModel.TypeDescriptionProvider` is found; otherwise, `null`.</returns>
  public static object CreateInstance(IServiceProvider provider, Type objectType, Type[] argTypes, object[] args);

  /// <summary>Creates a new property descriptor from an existing property descriptor, using the specified existing `System.ComponentModel.PropertyDescriptor` and attribute array.</summary>
  /// <param name="componentType">The `System.Type` of the component that the property is a member of.</param>
  /// <param name="oldPropertyDescriptor">The existing property descriptor.</param>
  /// <param name="attributes">The new attributes for this property.</param>
  /// <returns>A new `System.ComponentModel.PropertyDescriptor` that has the specified metadata attributes merged with the existing metadata attributes.</returns>
  public static PropertyDescriptor CreateProperty(Type componentType, PropertyDescriptor oldPropertyDescriptor, params Attribute[] attributes);

  /// <summary>Creates and dynamically binds a property descriptor to a type, using the specified property name, type, and attribute array.</summary>
  /// <param name="componentType">The `System.Type` of the component that the property is a member of.</param>
  /// <param name="name">The name of the property.</param>
  /// <param name="type">The `System.Type` of the property.</param>
  /// <param name="attributes">The new attributes for this property.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptor` that is bound to the specified type and that has the specified metadata attributes merged with the existing metadata attributes.</returns>
  public static PropertyDescriptor CreateProperty(Type componentType, string name, Type type, params Attribute[] attributes);

  /// <summary>Returns an instance of the type associated with the specified primary object.</summary>
  /// <param name="type">The `System.Type` of the target component.</param>
  /// <param name="primary">The primary object of the association.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters are `null`.</exception>
  /// <returns>An instance of the secondary type that has been associated with the primary object if an association exists; otherwise, `primary` if no specified association exists.</returns>
  public static object GetAssociation(Type type, object primary);

  /// <summary>Returns the collection of attributes for the specified component.</summary>
  /// <param name="component">The component for which you want to get attributes.</param>
  /// <returns>An `System.ComponentModel.AttributeCollection` containing the attributes for the component. If `component` is `null`, this method returns an empty collection.</returns>
  public static AttributeCollection GetAttributes(object component);

  /// <summary>Returns a collection of attributes for the specified component and a Boolean indicating that a custom type descriptor has been created.</summary>
  /// <param name="component">The component for which you want to get attributes.</param>
  /// <param name="noCustomTypeDesc">`true` to use a baseline set of attributes from the custom type descriptor if `component` is of type `System.ComponentModel.ICustomTypeDescriptor`; otherwise, `false`.</param>
  /// <returns>An `System.ComponentModel.AttributeCollection` with the attributes for the component. If the component is `null`, this method returns an empty collection.</returns>
  public static AttributeCollection GetAttributes(object component, bool noCustomTypeDesc);

  /// <summary>Returns a collection of attributes for the specified type of component.</summary>
  /// <param name="componentType">The `System.Type` of the target component.</param>
  /// <returns>An `System.ComponentModel.AttributeCollection` with the attributes for the type of the component. If the component is `null`, this method returns an empty collection.</returns>
  public static AttributeCollection GetAttributes(Type componentType);

  /// <summary>Returns the name of the class for the specified component using the default type descriptor.</summary>
  /// <param name="component">The `System.Object` for which you want the class name.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` is `null`.</exception>
  /// <returns>A `System.String` containing the name of the class for the specified component.</returns>
  public static string GetClassName(object component);

  /// <summary>Returns the name of the class for the specified component using a custom type descriptor.</summary>
  /// <param name="component">The `System.Object` for which you want the class name.</param>
  /// <param name="noCustomTypeDesc">`true` to not consider custom type description information; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>A `System.String` containing the name of the class for the specified component.</returns>
  public static string GetClassName(object component, bool noCustomTypeDesc);

  /// <summary>Returns the name of the class for the specified type.</summary>
  /// <param name="componentType">The `System.Type` of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">`componentType` is `null`.</exception>
  /// <returns>A `System.String` containing the name of the class for the specified component type.</returns>
  public static string GetClassName(Type componentType);

  /// <summary>Returns the name of the specified component using the default type descriptor.</summary>
  /// <param name="component">The `System.Object` for which you want the class name.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>A `System.String` containing the name of the specified component, or `null` if there is no component name.</returns>
  public static string GetComponentName(object component);

  /// <summary>Returns the name of the specified component using a custom type descriptor.</summary>
  /// <param name="component">The `System.Object` for which you want the class name.</param>
  /// <param name="noCustomTypeDesc">`true` to not consider custom type description information; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>The name of the class for the specified component, or `null` if there is no component name.</returns>
  public static string GetComponentName(object component, bool noCustomTypeDesc);

  /// <summary>Returns a type converter for the type of the specified component.</summary>
  /// <param name="component">A component to get the converter for.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>A `System.ComponentModel.TypeConverter` for the specified component.</returns>
  public static TypeConverter GetConverter(object component);

  /// <summary>Returns a type converter for the type of the specified component with a custom type descriptor.</summary>
  /// <param name="component">A component to get the converter for.</param>
  /// <param name="noCustomTypeDesc">`true` to not consider custom type description information; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>A `System.ComponentModel.TypeConverter` for the specified component.</returns>
  public static TypeConverter GetConverter(object component, bool noCustomTypeDesc);

  /// <summary>Returns a type converter for the specified type.</summary>
  /// <param name="type">The `System.Type` of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>A `System.ComponentModel.TypeConverter` for the specified type.</returns>
  public static TypeConverter GetConverter(Type type);

  /// <summary>Gets a type converter for the type of the specified component.</summary>
  /// <param name="component">A component to get the converter for.</param>
  /// <returns>A `System.ComponentModel.TypeConverter` for the specified component.</returns>
  public static TypeConverter GetConverterFromRegisteredType(object component);

  /// <summary>Gets a type converter for the specified registered type.</summary>
  /// <param name="type">The `System.Type` of the target component.</param>
  /// <returns>A `System.ComponentModel.TypeConverter` for the specified type.</returns>
  public static TypeConverter GetConverterFromRegisteredType(Type type);

  /// <summary>Returns the default event for the specified component.</summary>
  /// <param name="component">The component to get the event for.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>An `System.ComponentModel.EventDescriptor` with the default event, or `null` if there are no events.</returns>
  public static EventDescriptor GetDefaultEvent(object component);

  /// <summary>Returns the default event for a component with a custom type descriptor.</summary>
  /// <param name="component">The component to get the event for.</param>
  /// <param name="noCustomTypeDesc">`true` to not consider custom type description information; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>An `System.ComponentModel.EventDescriptor` with the default event, or `null` if there are no events.</returns>
  public static EventDescriptor GetDefaultEvent(object component, bool noCustomTypeDesc);

  /// <summary>Returns the default event for the specified type of component.</summary>
  /// <param name="componentType">The `System.Type` of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">`componentType` is `null`.</exception>
  /// <returns>An `System.ComponentModel.EventDescriptor` with the default event, or `null` if there are no events.</returns>
  public static EventDescriptor GetDefaultEvent(Type componentType);

  /// <summary>Returns the default property for the specified component.</summary>
  /// <param name="component">The component to get the default property for.</param>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>A `System.ComponentModel.PropertyDescriptor` with the default property, or `null` if there are no properties.</returns>
  public static PropertyDescriptor GetDefaultProperty(object component);

  /// <summary>Returns the default property for the specified component with a custom type descriptor.</summary>
  /// <param name="component">The component to get the default property for.</param>
  /// <param name="noCustomTypeDesc">`true` to not consider custom type description information; otherwise, `false`.</param>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>A `System.ComponentModel.PropertyDescriptor` with the default property, or `null` if there are no properties.</returns>
  public static PropertyDescriptor GetDefaultProperty(object component, bool noCustomTypeDesc);

  /// <summary>Returns the default property for the specified type of component.</summary>
  /// <param name="componentType">A `System.Type` that represents the class to get the property for.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptor` with the default property, or `null` if there are no properties.</returns>
  public static PropertyDescriptor GetDefaultProperty(Type componentType);

  /// <summary>Gets an editor with the specified base type for the specified component.</summary>
  /// <param name="component">The component to get the editor for.</param>
  /// <param name="editorBaseType">A `System.Type` that represents the base type of the editor you want to find.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` or `editorBaseType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>An instance of the editor that can be cast to the specified editor type, or `null` if no editor of the requested type can be found.</returns>
  public static object GetEditor(object component, Type editorBaseType);

  /// <summary>Returns an editor with the specified base type and with a custom type descriptor for the specified component.</summary>
  /// <param name="component">The component to get the editor for.</param>
  /// <param name="editorBaseType">A `System.Type` that represents the base type of the editor you want to find.</param>
  /// <param name="noCustomTypeDesc">A flag indicating whether custom type description information should be considered.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` or `editorBaseType` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>An instance of the editor that can be cast to the specified editor type, or `null` if no editor of the requested type can be found.</returns>
  public static object GetEditor(object component, Type editorBaseType, bool noCustomTypeDesc);

  /// <summary>Returns an editor with the specified base type for the specified type.</summary>
  /// <param name="type">The `System.Type` of the target component.</param>
  /// <param name="editorBaseType">A `System.Type` that represents the base type of the editor you are trying to find.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `editorBaseType` is `null`.</exception>
  /// <returns>An instance of the editor object that can be cast to the given base type, or `null` if no editor of the requested type can be found.</returns>
  public static object GetEditor(Type type, Type editorBaseType);

  /// <summary>Returns the collection of events for the specified component.</summary>
  /// <param name="component">A component to get the events for.</param>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>An `System.ComponentModel.EventDescriptorCollection` with the events for this component.</returns>
  public static EventDescriptorCollection GetEvents(object component);

  /// <summary>Returns the collection of events for a specified component using a specified array of attributes as a filter.</summary>
  /// <param name="component">A component to get the events for.</param>
  /// <param name="attributes">An array of type `System.Attribute` that you can use as a filter.</param>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>An `System.ComponentModel.EventDescriptorCollection` with the events that match the specified attributes for this component.</returns>
  public static EventDescriptorCollection GetEvents(object component, Attribute[] attributes);

  /// <summary>Returns the collection of events for a specified component using a specified array of attributes as a filter and using a custom type descriptor.</summary>
  /// <param name="component">A component to get the events for.</param>
  /// <param name="attributes">An array of type `System.Attribute` to use as a filter.</param>
  /// <param name="noCustomTypeDesc">`true` to not consider custom type description information; otherwise, `false`.</param>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>An `System.ComponentModel.EventDescriptorCollection` with the events that match the specified attributes for this component.</returns>
  public static EventDescriptorCollection GetEvents(object component, Attribute[] attributes, bool noCustomTypeDesc);

  /// <summary>Returns the collection of events for a specified component with a custom type descriptor.</summary>
  /// <param name="component">A component to get the events for.</param>
  /// <param name="noCustomTypeDesc">`true` to not consider custom type description information; otherwise, `false`.</param>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>An `System.ComponentModel.EventDescriptorCollection` with the events for this component.</returns>
  public static EventDescriptorCollection GetEvents(object component, bool noCustomTypeDesc);

  /// <summary>Returns the collection of events for a specified type of component.</summary>
  /// <param name="componentType">The `System.Type` of the target component.</param>
  /// <returns>An `System.ComponentModel.EventDescriptorCollection` with the events for this component.</returns>
  public static EventDescriptorCollection GetEvents(Type componentType);

  /// <summary>Returns the collection of events for a specified type of component using a specified array of attributes as a filter.</summary>
  /// <param name="componentType">The `System.Type` of the target component.</param>
  /// <param name="attributes">An array of type `System.Attribute` that you can use as a filter.</param>
  /// <returns>An `System.ComponentModel.EventDescriptorCollection` with the events that match the specified attributes for this component.</returns>
  public static EventDescriptorCollection GetEvents(Type componentType, Attribute[] attributes);

  /// <summary>Gets a collection of events for a specified type of component.</summary>
  /// <param name="componentType">The `System.Type` of the target component.</param>
  /// <returns>An `System.ComponentModel.EventDescriptorCollection` with the events for this component.</returns>
  public static EventDescriptorCollection GetEventsFromRegisteredType(Type componentType);

  /// <summary>Returns the fully qualified name of the component.</summary>
  /// <param name="component">The `System.ComponentModel.Component` to find the name for.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` is `null`.</exception>
  /// <returns>The fully qualified name of the specified component, or `null` if the component has no name.</returns>
  public static string GetFullComponentName(object component);

  /// <summary>Returns the collection of properties for a specified component.</summary>
  /// <param name="component">A component to get the properties for.</param>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties for the specified component.</returns>
  public static PropertyDescriptorCollection GetProperties(object component);

  /// <summary>Returns the collection of properties for a specified component using a specified array of attributes as a filter.</summary>
  /// <param name="component">A component to get the properties for.</param>
  /// <param name="attributes">An array of type `System.Attribute` to use as a filter.</param>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties that match the specified attributes for the specified component.</returns>
  public static PropertyDescriptorCollection GetProperties(object component, Attribute[] attributes);

  /// <summary>Returns the collection of properties for a specified component using a specified array of attributes as a filter and using a custom type descriptor.</summary>
  /// <param name="component">A component to get the properties for.</param>
  /// <param name="attributes">An array of type `System.Attribute` to use as a filter.</param>
  /// <param name="noCustomTypeDesc">`true` to not consider custom type description information; otherwise, `false`.</param>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the events that match the specified attributes for the specified component.</returns>
  public static PropertyDescriptorCollection GetProperties(object component, Attribute[] attributes, bool noCustomTypeDesc);

  /// <summary>Returns the collection of properties for a specified component using the default type descriptor.</summary>
  /// <param name="component">A component to get the properties for.</param>
  /// <param name="noCustomTypeDesc">`true` to not consider custom type description information; otherwise, `false`.</param>
  /// <exception cref="T:System.NotSupportedException">`component` is a cross-process remoted object.</exception>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties for a specified component.</returns>
  public static PropertyDescriptorCollection GetProperties(object component, bool noCustomTypeDesc);

  /// <summary>Returns the collection of properties for a specified type of component.</summary>
  /// <param name="componentType">A `System.Type` that represents the component to get properties for.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties for a specified type of component.</returns>
  public static PropertyDescriptorCollection GetProperties(Type componentType);

  /// <summary>Returns the collection of properties for a specified type of component using a specified array of attributes as a filter.</summary>
  /// <param name="componentType">The `System.Type` of the target component.</param>
  /// <param name="attributes">An array of type `System.Attribute` to use as a filter.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties that match the specified attributes for this type of component.</returns>
  public static PropertyDescriptorCollection GetProperties(Type componentType, Attribute[] attributes);

  /// <summary>Gets a collection of properties for a specified type.</summary>
  /// <param name="componentType">A `System.Type` that represents the component to get properties for.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties for a specified type of component.</returns>
  public static PropertyDescriptorCollection GetPropertiesFromRegisteredType(Type componentType);

  /// <summary>Gets a collection of properties for a specified component.</summary>
  /// <param name="component">A component to get the properties for.</param>
  /// <returns>A `System.ComponentModel.PropertyDescriptorCollection` with the properties for the specified component.</returns>
  public static PropertyDescriptorCollection GetPropertiesFromRegisteredType(object component);

  /// <summary>Returns the type description provider for the specified component.</summary>
  /// <param name="instance">An instance of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">`instance` is `null`.</exception>
  /// <returns>A `System.ComponentModel.TypeDescriptionProvider` associated with the specified component.</returns>
  public static TypeDescriptionProvider GetProvider(object instance);

  /// <summary>Returns the type description provider for the specified type.</summary>
  /// <param name="type">The `System.Type` of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>A `System.ComponentModel.TypeDescriptionProvider` associated with the specified type.</returns>
  public static TypeDescriptionProvider GetProvider(Type type);

  /// <summary>Returns a `System.Type` that can be used to perform reflection, given an object.</summary>
  /// <param name="instance">An instance of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">`instance` is `null`.</exception>
  /// <returns>A `System.Type` for the specified object.</returns>
  public static Type GetReflectionType(object instance);

  /// <summary>Returns a `System.Type` that can be used to perform reflection, given a class type.</summary>
  /// <param name="type">The `System.Type` of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>A `System.Type` of the specified class.</returns>
  public static Type GetReflectionType(Type type);

  /// <summary>Clears the properties and events for the specified component from the cache.</summary>
  /// <param name="component">A component for which the properties or events have changed.</param>
  public static void Refresh(object component);

  /// <summary>Clears the properties and events for the specified assembly from the cache.</summary>
  /// <param name="assembly">The `System.Reflection.Assembly` that represents the assembly to refresh. Each `System.Type` in this assembly will be refreshed.</param>
  public static void Refresh(Assembly assembly);

  /// <summary>Clears the properties and events for the specified module from the cache.</summary>
  /// <param name="module">The `System.Reflection.Module` that represents the module to refresh. Each `System.Type` in this module will be refreshed.</param>
  public static void Refresh(Module module);

  /// <summary>Clears the properties and events for the specified type of component from the cache.</summary>
  /// <param name="type">The `System.Type` of the target component.</param>
  public static void Refresh(Type type);

  /// <summary>Removes an association between two objects.</summary>
  /// <param name="primary">The primary `System.Object`.</param>
  /// <param name="secondary">The secondary `System.Object`.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters are `null`.</exception>
  public static void RemoveAssociation(object primary, object secondary);

  /// <summary>Removes all associations for a primary object.</summary>
  /// <param name="primary">The primary `System.Object` in an association.</param>
  /// <exception cref="T:System.ArgumentNullException">`primary` is `null`.</exception>
  public static void RemoveAssociations(object primary);

  /// <summary>Removes a previously added type description provider that is associated with the specified object.</summary>
  /// <param name="provider">The `System.ComponentModel.TypeDescriptionProvider` to remove.</param>
  /// <param name="instance">An instance of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters are `null`.</exception>
  public static void RemoveProvider(TypeDescriptionProvider provider, object instance);

  /// <summary>Removes a previously added type description provider that is associated with the specified type.</summary>
  /// <param name="provider">The `System.ComponentModel.TypeDescriptionProvider` to remove.</param>
  /// <param name="type">The `System.Type` of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters are `null`.</exception>
  public static void RemoveProvider(TypeDescriptionProvider provider, Type type);

  /// <summary>Removes a previously added type description provider that is associated with the specified object.</summary>
  /// <param name="provider">The `System.ComponentModel.TypeDescriptionProvider` to remove.</param>
  /// <param name="instance">An instance of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters are `null`.</exception>
  public static void RemoveProviderTransparent(TypeDescriptionProvider provider, object instance);

  /// <summary>Removes a previously added type description provider that is associated with the specified type.</summary>
  /// <param name="provider">The `System.ComponentModel.TypeDescriptionProvider` to remove.</param>
  /// <param name="type">The `System.Type` of the target component.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the parameters are `null`.</exception>
  public static void RemoveProviderTransparent(TypeDescriptionProvider provider, Type type);

  /// <summary>Sorts descriptors using the name of the descriptor.</summary>
  /// <param name="infos">An `System.Collections.IList` that contains the descriptors to sort.</param>
  /// <exception cref="T:System.ArgumentNullException">`infos` is `null`.</exception>
  public static void SortDescriptorArray(IList infos);
}
