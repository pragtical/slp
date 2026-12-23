import 'dart:html';

/// Base interface for all input element types which involve ranges.
class RangeInputElementBase implements InputElementBase {

  /// Declared by `dart:html`. Use `RangeInputElementBase();` on `RangeInputElementBase`.
  RangeInputElementBase();

  /// Declared by `dart:html`. Use `Element? list;` on `RangeInputElementBase`.
  Element? list;

  /// Declared by `dart:html`. Use `String? max;` on `RangeInputElementBase`.
  String? max;

  /// Declared by `dart:html`. Use `String? min;` on `RangeInputElementBase`.
  String? min;

  /// Declared by `dart:html`. Use `String? step;` on `RangeInputElementBase`.
  String? step;

  /// Declared by `dart:html`. Use `void stepDown([ int? n ]);` on `RangeInputElementBase`.
  void stepDown([ int? n ]);

  /// Declared by `dart:html`. Use `void stepUp([ int? n ]);` on `RangeInputElementBase`.
  void stepUp([ int? n ]);

  /// Declared by `dart:html`. Use `num? valueAsNumber;` on `RangeInputElementBase`.
  num? valueAsNumber;

}
