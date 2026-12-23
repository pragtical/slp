import 'dart:svg';

/// Use `PointList` from `dart:svg` as a class type.
class PointList {

  /// Declared by `dart:svg`. Use `Point appendItem(Point newItem);` on `PointList`.
  Point appendItem(Point newItem);

  /// Declared by `dart:svg`. Use `void clear();` on `PointList`.
  void clear();

  /// Declared by `dart:svg`. Use `Point getItem(int index);` on `PointList`.
  Point getItem(int index);

  /// Declared by `dart:svg`. Use `Point initialize(Point newItem);` on `PointList`.
  Point initialize(Point newItem);

  /// Declared by `dart:svg`. Use `Point insertItemBefore(Point newItem, int index);` on `PointList`.
  Point insertItemBefore(Point newItem, int index);

  /// Declared by `dart:svg`. Use `int? length;` on `PointList`.
  int? length;

  /// Declared by `dart:svg`. Use `int? numberOfItems;` on `PointList`.
  int? numberOfItems;

  /// Declared by `dart:svg`. Use `Point removeItem(int index);` on `PointList`.
  Point removeItem(int index);

  /// Declared by `dart:svg`. Use `Point replaceItem(Point newItem, int index);` on `PointList`.
  Point replaceItem(Point newItem, int index);

}
