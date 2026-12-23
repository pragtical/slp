import 'dart:html';

/// Use `WorkerPerformance` from `dart:html` as a class type.
class WorkerPerformance extends EventTarget {

  /// Declared by `dart:html`. Use `void clearMarks(String? markName);` on `WorkerPerformance`.
  void clearMarks(String? markName);

  /// Declared by `dart:html`. Use `void clearMeasures(String? measureName);` on `WorkerPerformance`.
  void clearMeasures(String? measureName);

  /// Declared by `dart:html`. Use `void clearResourceTimings();` on `WorkerPerformance`.
  void clearResourceTimings();

  /// Declared by `dart:html`. Use `List<PerformanceEntry> getEntries();` on `WorkerPerformance`.
  List<PerformanceEntry> getEntries();

  /// Declared by `dart:html`. Use `List<PerformanceEntry> getEntriesByName(String name, String? entryType);` on `WorkerPerformance`.
  List<PerformanceEntry> getEntriesByName(String name, String? entryType);

  /// Declared by `dart:html`. Use `List<PerformanceEntry> getEntriesByType(String entryType);` on `WorkerPerformance`.
  List<PerformanceEntry> getEntriesByType(String entryType);

  /// Declared by `dart:html`. Use `void mark(String markName);` on `WorkerPerformance`.
  void mark(String markName);

  /// Declared by `dart:html`. Use `void measure(String measureName, String? startMark, String? endMark);` on `WorkerPerformance`.
  void measure(String measureName, String? startMark, String? endMark);

  /// Declared by `dart:html`. Use `MemoryInfo? memory;` on `WorkerPerformance`.
  MemoryInfo? memory;

  /// Declared by `dart:html`. Use `double now();` on `WorkerPerformance`.
  double now();

  /// Declared by `dart:html`. Use `void setResourceTimingBufferSize(int maxSize);` on `WorkerPerformance`.
  void setResourceTimingBufferSize(int maxSize);

  /// Declared by `dart:html`. Use `num? timeOrigin;` on `WorkerPerformance`.
  num? timeOrigin;

}
