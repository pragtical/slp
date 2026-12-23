## A container that arranges its child controls in a grid layout.
class GridContainer extends Container:

  ## The number of columns in the `GridContainer`. If modified, `GridContainer` reorders its Control-derived children to accommodate the new layout.
  var columns: int
