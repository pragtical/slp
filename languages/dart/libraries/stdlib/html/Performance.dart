import 'dart:html';

/// Use `Performance` from `dart:html` as a class type.
class Performance extends EventTarget {

  /// Declared by `dart:html`. Use `void clearMarks(String? markName);` on `Performance`.
  void clearMarks(String? markName);

  /// Declared by `dart:html`. Use `void clearMeasures(String? measureName);` on `Performance`.
  void clearMeasures(String? measureName);

  /// Declared by `dart:html`. Use `void clearResourceTimings();` on `Performance`.
  void clearResourceTimings();

  /// Declared by `dart:html`. Use `List<PerformanceEntry> getEntries();` on `Performance`.
  List<PerformanceEntry> getEntries();

  /// Declared by `dart:html`. Use `List<PerformanceEntry> getEntriesByName(String name, String? entryType);` on `Performance`.
  List<PerformanceEntry> getEntriesByName(String name, String? entryType);

  /// Declared by `dart:html`. Use `List<PerformanceEntry> getEntriesByType(String entryType);` on `Performance`.
  List<PerformanceEntry> getEntriesByType(String entryType);

  /// Declared by `dart:html`. Use `PerformanceEntry? mark(String markName, [ Map? markOptions ]);` on `Performance`.
  PerformanceEntry? mark(String markName, [ Map? markOptions ]);

  /// Declared by `dart:html`. Use `PerformanceMeasure? measure(String measureName, [ dynamic measureOptions_OR_startMark, String? endMark ]);` on `Performance`.
  PerformanceMeasure? measure(String measureName, [ dynamic measureOptions_OR_startMark, String? endMark ]);

  /// Declared by `dart:html`. Use `MemoryInfo? memory;` on `Performance`.
  MemoryInfo? memory;

  /// Declared by `dart:html`. Use `PerformanceNavigation navigation;` on `Performance`.
  PerformanceNavigation navigation;

  /// Declared by `dart:html`. Use `double now();` on `Performance`.
  double now();

  /// Declared by `dart:html`. Use `void setResourceTimingBufferSize(int maxSize);` on `Performance`.
  void setResourceTimingBufferSize(int maxSize);

  /// Checks if this type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `num? timeOrigin;` on `Performance`.
  num? timeOrigin;

  /// Declared by `dart:html`. Use `PerformanceTiming timing;` on `Performance`.
  PerformanceTiming timing;

}
