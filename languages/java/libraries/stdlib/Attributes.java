import java.lang.classfile.Attributes;

/**
 * Attribute mappers for predefined (JVMS 4.7) and JDK-specific nonstandard attributes.
 */
public class Attributes {

  /**
   * The class file attribute name `AnnotationDefault`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_ANNOTATION_DEFAULT;

  /**
   * The class file attribute name `BootstrapMethods`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_BOOTSTRAP_METHODS;

  /**
   * The class file attribute name `CharacterRangeTable`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_CHARACTER_RANGE_TABLE;

  /**
   * The class file attribute name `Code`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_CODE;

  /**
   * The class file attribute name `CompilationID`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_COMPILATION_ID;

  /**
   * The class file attribute name `ConstantValue`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_CONSTANT_VALUE;

  /**
   * The class file attribute name `Deprecated`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_DEPRECATED;

  /**
   * The class file attribute name `EnclosingMethod`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_ENCLOSING_METHOD;

  /**
   * The class file attribute name `Exceptions`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_EXCEPTIONS;

  /**
   * The class file attribute name `InnerClasses`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_INNER_CLASSES;

  /**
   * The class file attribute name `LineNumberTable`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_LINE_NUMBER_TABLE;

  /**
   * The class file attribute name `LocalVariableTable`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_LOCAL_VARIABLE_TABLE;

  /**
   * The class file attribute name `LocalVariableTypeTable`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_LOCAL_VARIABLE_TYPE_TABLE;

  /**
   * The class file attribute name `MethodParameters`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_METHOD_PARAMETERS;

  /**
   * The class file attribute name `Module`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_MODULE;

  /**
   * The class file attribute name `ModuleHashes`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_MODULE_HASHES;

  /**
   * The class file attribute name `ModuleMainClass`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_MODULE_MAIN_CLASS;

  /**
   * The class file attribute name `ModulePackages`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_MODULE_PACKAGES;

  /**
   * The class file attribute name `ModuleResolution`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_MODULE_RESOLUTION;

  /**
   * The class file attribute name `ModuleTarget`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_MODULE_TARGET;

  /**
   * The class file attribute name `NestHost`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_NEST_HOST;

  /**
   * The class file attribute name `NestMembers`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_NEST_MEMBERS;

  /**
   * The class file attribute name `PermittedSubclasses`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_PERMITTED_SUBCLASSES;

  /**
   * The class file attribute name `Record`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_RECORD;

  /**
   * The class file attribute name `RuntimeInvisibleAnnotations`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_RUNTIME_INVISIBLE_ANNOTATIONS;

  /**
   * The class file attribute name `RuntimeInvisibleParameterAnnotations`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_RUNTIME_INVISIBLE_PARAMETER_ANNOTATIONS;

  /**
   * The class file attribute name `RuntimeInvisibleTypeAnnotations`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_RUNTIME_INVISIBLE_TYPE_ANNOTATIONS;

  /**
   * The class file attribute name `RuntimeVisibleAnnotations`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_RUNTIME_VISIBLE_ANNOTATIONS;

  /**
   * The class file attribute name `RuntimeVisibleParameterAnnotations`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_RUNTIME_VISIBLE_PARAMETER_ANNOTATIONS;

  /**
   * The class file attribute name `RuntimeVisibleTypeAnnotations`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_RUNTIME_VISIBLE_TYPE_ANNOTATIONS;

  /**
   * The class file attribute name `Signature`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_SIGNATURE;

  /**
   * The class file attribute name `SourceDebugExtension`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_SOURCE_DEBUG_EXTENSION;

  /**
   * The class file attribute name `SourceFile`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_SOURCE_FILE;

  /**
   * The class file attribute name `SourceID`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_SOURCE_ID;

  /**
   * The class file attribute name `StackMapTable`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_STACK_MAP_TABLE;

  /**
   * The class file attribute name `Synthetic`. Compare it with an attribute's name when inspecting class files.
   */
  public static final String NAME_SYNTHETIC;

  /**
   * Returns the mapper for the `AnnotationDefault` attribute.
   */
  public static AttributeMapper<AnnotationDefaultAttribute> annotationDefault();

  /**
   * Returns the mapper for the `BootstrapMethods` attribute.
   */
  public static AttributeMapper<BootstrapMethodsAttribute> bootstrapMethods();

  /**
   * Returns the mapper for the `CharacterRangeTable` attribute.
   */
  public static AttributeMapper<CharacterRangeTableAttribute> characterRangeTable();

  /**
   * Returns the mapper for the `Code` attribute.
   */
  public static AttributeMapper<CodeAttribute> code();

  /**
   * Returns the mapper for the `CompilationID` attribute.
   */
  public static AttributeMapper<CompilationIDAttribute> compilationId();

  /**
   * Returns the mapper for the `ConstantValue` attribute.
   */
  public static AttributeMapper<ConstantValueAttribute> constantValue();

  /**
   * Returns the mapper for the `Deprecated` attribute.
   */
  public static AttributeMapper<DeprecatedAttribute> deprecated();

  /**
   * Returns the mapper for the `EnclosingMethod` attribute.
   */
  public static AttributeMapper<EnclosingMethodAttribute> enclosingMethod();

  /**
   * Returns the mapper for the `Exceptions` attribute.
   */
  public static AttributeMapper<ExceptionsAttribute> exceptions();

  /**
   * Returns the mapper for the `InnerClasses` attribute.
   */
  public static AttributeMapper<InnerClassesAttribute> innerClasses();

  /**
   * Returns the mapper for the `LineNumberTable` attribute.
   */
  public static AttributeMapper<LineNumberTableAttribute> lineNumberTable();

  /**
   * Returns the mapper for the `LocalVariableTable` attribute.
   */
  public static AttributeMapper<LocalVariableTableAttribute> localVariableTable();

  /**
   * Returns the mapper for the `LocalVariableTypeTable` attribute.
   */
  public static AttributeMapper<LocalVariableTypeTableAttribute> localVariableTypeTable();

  /**
   * Returns the mapper for the `MethodParameters` attribute.
   */
  public static AttributeMapper<MethodParametersAttribute> methodParameters();

  /**
   * Returns the mapper for the `Module` attribute.
   */
  public static AttributeMapper<ModuleAttribute> module();

  /**
   * Returns the mapper for the `ModuleHashes` attribute.
   */
  public static AttributeMapper<ModuleHashesAttribute> moduleHashes();

  /**
   * Returns the mapper for the `ModuleMainClass` attribute.
   */
  public static AttributeMapper<ModuleMainClassAttribute> moduleMainClass();

  /**
   * Returns the mapper for the `ModulePackages` attribute.
   */
  public static AttributeMapper<ModulePackagesAttribute> modulePackages();

  /**
   * Returns the mapper for the `ModuleResolution` attribute.
   */
  public static AttributeMapper<ModuleResolutionAttribute> moduleResolution();

  /**
   * Returns the mapper for the `ModuleTarget` attribute.
   */
  public static AttributeMapper<ModuleTargetAttribute> moduleTarget();

  /**
   * Returns the mapper for the `NestHost` attribute.
   */
  public static AttributeMapper<NestHostAttribute> nestHost();

  /**
   * Returns the mapper for the `NestMembers` attribute.
   */
  public static AttributeMapper<NestMembersAttribute> nestMembers();

  /**
   * Returns the mapper for the `PermittedSubclasses` attribute.
   */
  public static AttributeMapper<PermittedSubclassesAttribute> permittedSubclasses();

  /**
   * Returns the mapper for the `Record` attribute.
   */
  public static AttributeMapper<RecordAttribute> record();

  /**
   * Returns the mapper for the `RuntimeInvisibleAnnotations` attribute.
   */
  public static AttributeMapper<RuntimeInvisibleAnnotationsAttribute> runtimeInvisibleAnnotations();

  /**
   * Returns the mapper for the `RuntimeInvisibleParameterAnnotations` attribute.
   */
  public static AttributeMapper<RuntimeInvisibleParameterAnnotationsAttribute> runtimeInvisibleParameterAnnotations();

  /**
   * Returns the mapper for the `RuntimeInvisibleTypeAnnotations` attribute.
   */
  public static AttributeMapper<RuntimeInvisibleTypeAnnotationsAttribute> runtimeInvisibleTypeAnnotations();

  /**
   * Returns the mapper for the `RuntimeVisibleAnnotations` attribute.
   */
  public static AttributeMapper<RuntimeVisibleAnnotationsAttribute> runtimeVisibleAnnotations();

  /**
   * Returns the mapper for the `RuntimeVisibleParameterAnnotations` attribute.
   */
  public static AttributeMapper<RuntimeVisibleParameterAnnotationsAttribute> runtimeVisibleParameterAnnotations();

  /**
   * Returns the mapper for the `RuntimeVisibleTypeAnnotations` attribute.
   */
  public static AttributeMapper<RuntimeVisibleTypeAnnotationsAttribute> runtimeVisibleTypeAnnotations();

  /**
   * Returns the mapper for the `Signature` attribute.
   */
  public static AttributeMapper<SignatureAttribute> signature();

  /**
   * Returns the mapper for the `SourceDebugExtension` attribute.
   */
  public static AttributeMapper<SourceDebugExtensionAttribute> sourceDebugExtension();

  /**
   * Returns the mapper for the `SourceFile` attribute.
   */
  public static AttributeMapper<SourceFileAttribute> sourceFile();

  /**
   * Returns the mapper for the `SourceID` attribute.
   */
  public static AttributeMapper<SourceIDAttribute> sourceId();

  /**
   * Returns the mapper for the `StackMapTable` attribute.
   */
  public static AttributeMapper<StackMapTableAttribute> stackMapTable();

  /**
   * Returns the mapper for the `Synthetic` attribute.
   */
  public static AttributeMapper<SyntheticAttribute> synthetic();
}

/**
 * The Attributes class maps Manifest attribute names to associated string values.
 */
public class Attributes extends Map, Cloneable {

  /**
   * Constructs a new, empty Attributes object with default size.
   */
  public Attributes();

  /**
   * Constructs a new, empty Attributes object with the specified initial size.
   * @param size the initial number of attributes
   */
  public Attributes(int size);

  /**
   * Constructs a new Attributes object with the same attribute name-value mappings as in the specified Attributes.
   * @param attr the specified Attributes
   */
  public Attributes(Attributes attr);

  /**
   * Returns the value of the specified attribute name, or null if the attribute name was not found.
   * @param name the attribute name
   * @return the value of the specified attribute name, or null if not found.
   */
  public Object get(Object name);

  /**
   * Returns the value of the specified attribute name, specified as a string, or null if the attribute was not found.
   * @param name the attribute name as a string
   * @return the String value of the specified attribute name, or null if not found.
   * @throws IllegalArgumentException if the attribute name is invalid
   */
  public String getValue(String name);

  /**
   * Returns the value of the specified Attributes.Name, or null if the attribute was not found.
   * @param name the Attributes.Name object
   * @return the String value of the specified Attribute.Name, or null if not found.
   */
  public String getValue(Name name);

  /**
   * Associates the specified value with the specified attribute name (key) in this Map.
   * @param name the attribute name
   * @param value the attribute value
   * @return the previous value of the attribute, or null if none
   * @throws ClassCastException if the name is not a Attributes.Name or the value is not a String
   */
  public Object put(Object name, Object value);

  /**
   * Associates the specified value with the specified attribute name, specified as a String.
   * @param name the attribute name as a string
   * @param value the attribute value
   * @return the previous value of the attribute, or null if none
   * @throws IllegalArgumentException if the attribute name is invalid
   */
  public String putValue(String name, String value);

  /**
   * Removes the attribute with the specified name (key) from this Map.
   * @param name attribute name
   * @return the previous value of the attribute, or null if none
   */
  public Object remove(Object name);

  /**
   * Returns true if this Map maps one or more attribute names (keys) to the specified value.
   * @param value the attribute value
   * @return true if this Map maps one or more attribute names to the specified value
   */
  public boolean containsValue(Object value);

  /**
   * Returns true if this Map contains the specified attribute name (key).
   * @param name the attribute name
   * @return true if this Map contains the specified attribute name
   */
  public boolean containsKey(Object name);

  /**
   * Copies all of the attribute name-value mappings from the specified Attributes to this Map.
   * @param attr the Attributes to be stored in this map
   * @throws ClassCastException if attr is not an Attributes
   */
  public void putAll(Map<?, ?> attr);

  /**
   * Removes all attributes from this Map.
   */
  public void clear();

  /**
   * Returns the number of attributes in this Map.
   */
  public int size();

  /**
   * Returns true if this Map contains no attributes.
   */
  public boolean isEmpty();

  /**
   * Returns a Set view of the attribute names (keys) contained in this Map.
   */
  public Set<Object> keySet();

  /**
   * Returns a Collection view of the attribute values contained in this Map.
   */
  public Collection<Object> values();

  /**
   * Returns a Collection view of the attribute name-value mappings contained in this Map.
   */
  public Set<Map.Entry<Object, Object>> entrySet();

  /**
   * Compares the specified object to the underlying `map` for equality.
   * @param o the Object to be compared
   * @return true if the specified Object is equal to this Map
   */
  public boolean equals(Object o);

  /**
   * Returns the hash code value for this Map.
   */
  public int hashCode();

  /**
   * Returns a copy of the Attributes, implemented as follows:
   */
  public Object clone();
}
