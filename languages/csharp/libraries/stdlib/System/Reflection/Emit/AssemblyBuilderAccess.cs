using System.Reflection.Emit;

/// <summary>Defines the access modes for a dynamic assembly.</summary>
public enum AssemblyBuilderAccess {

  /// <summary>The dynamic assembly can be executed, but not saved.</summary>
  Run,

  /// <summary>The dynamic assembly will be automatically unloaded and its memory reclaimed, when it's no longer accessible.</summary>
  RunAndCollect,
}
