## Boolean matrix.
class BitMap extends Resource:

  ## Returns an image of the same size as the bitmap and with an `Image.Format` of type `Image.FORMAT_L8`. `true` bits of the bitmap are being converted into white pixels, and `false` bits into black.
  func convert_to_image() -> Image: pass

  ## Creates a bitmap with the specified size, filled with `false`.
  func create(size: Vector2i) -> void: pass

  ## Creates a bitmap that matches the given image dimensions, every element of the bitmap is set to `false` if the alpha value of the image at that position is equal to `threshold` or less, and `true` in other case.
  func create_from_image_alpha(image: Image, threshold: float = 0.1) -> void: pass

  ## Returns bitmap's value at the specified position.
  func get_bit(x: int, y: int) -> bool: pass

  ## Returns bitmap's value at the specified position.
  func get_bitv(position: Vector2i) -> bool: pass

  ## Returns bitmap's dimensions.
  func get_size() -> Vector2i: pass

  ## Returns the number of bitmap elements that are set to `true`.
  func get_true_bit_count() -> int: pass

  ## Applies morphological dilation or erosion to the bitmap. If `pixels` is positive, dilation is applied to the bitmap. If `pixels` is negative, erosion is applied to the bitmap. `rect` defines the area where the morphological operation is applied. Pixels located outside the `rect` are unaffected by `grow_mask`.
  func grow_mask(pixels: int, rect: Rect2i) -> void: pass

  ## Creates an `Array` of polygons covering a rectangular portion of the bitmap. It uses a marching squares algorithm, followed by Ramer-Douglas-Peucker (RDP) reduction of the number of vertices. Each polygon is described as a `PackedVector2Array` of its vertices.
  func opaque_to_polygons(rect: Rect2i, epsilon: float = 2.0) -> PackedVector2Array[]: pass

  ## Resizes the image to `new_size`.
  func resize(new_size: Vector2i) -> void: pass

  ## Sets the bitmap's element at the specified position, to the specified value.
  func set_bit(x: int, y: int, bit: bool) -> void: pass

  ## Sets a rectangular portion of the bitmap to the specified value.
  func set_bit_rect(rect: Rect2i, bit: bool) -> void: pass

  ## Sets the bitmap's element at the specified position, to the specified value.
  func set_bitv(position: Vector2i, bit: bool) -> void: pass
