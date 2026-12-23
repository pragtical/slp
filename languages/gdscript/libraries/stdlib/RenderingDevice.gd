## Abstraction for working with modern low-level graphics APIs.
class RenderingDevice extends Object:

  ## This method does nothing.
  func barrier(from: int = 32767, to: int = 32767) -> void: pass

  ## Builds the `blas`.
  func blas_build(blas: RID) -> int: pass

  ## Creates a new Bottom-Level Acceleration Structure (BLAS). It can be accessed with the RID that is returned.
  func blas_create(geometries: RDAccelerationStructureGeometry[], flags: int) -> RID: pass

  ## Clears the contents of the `buffer`, clearing `size_bytes` bytes, starting at `offset`.
  func buffer_clear(buffer: RID, offset: int, size_bytes: int) -> int: pass

  ## Copies `size` bytes from the `src_buffer` at `src_offset` into `dst_buffer` at `dst_offset`.
  func buffer_copy(src_buffer: RID, dst_buffer: RID, src_offset: int, dst_offset: int, size: int) -> int: pass

  ## Returns a copy of the data of the specified `buffer`, optionally `offset_bytes` and `size_bytes` can be set to copy only a portion of the buffer.
  func buffer_get_data(buffer: RID, offset_bytes: int = 0, size_bytes: int = 0) -> PackedByteArray: pass

  ## Asynchronous version of `buffer_get_data`. RenderingDevice will call `callback` in a certain amount of frames with the data the buffer had at the time of the request.
  func buffer_get_data_async(buffer: RID, callback: Callable, offset_bytes: int = 0, size_bytes: int = 0) -> int: pass

  ## Returns the address of the given `buffer` which can be passed to shaders in any way to access underlying data. Buffer must have been created with this feature enabled.
  func buffer_get_device_address(buffer: RID) -> int: pass

  ## Updates a region of `size_bytes` bytes, starting at `offset`, in the buffer, with the specified `data`.
  func buffer_update(buffer: RID, offset: int, size_bytes: int, data: PackedByteArray) -> int: pass

  ## Creates a timestamp marker with the specified `name`. This is used for performance reporting with the `get_captured_timestamp_cpu_time`, `get_captured_timestamp_gpu_time` and `get_captured_timestamp_name` methods.
  func capture_timestamp(name: String) -> void: pass

  ## Raises a Vulkan compute barrier in the specified `compute_list`.
  func compute_list_add_barrier(compute_list: int) -> void: pass

  ## Starts a list of compute commands created with the `compute_*` methods. The returned value should be passed to other `compute_list_*` functions.
  func compute_list_begin() -> int: pass

  ## Tells the GPU what compute pipeline to use when processing the compute list. If the shader has changed since the last time this function was called, Godot will unbind all descriptor sets and will re-bind them inside `compute_list_dispatch`.
  func compute_list_bind_compute_pipeline(compute_list: int, compute_pipeline: RID) -> void: pass

  ## Binds the `uniform_set` to this `compute_list`. Godot ensures that all textures in the uniform set have the correct Vulkan access masks. If Godot had to change access masks of textures, it will raise a Vulkan image memory barrier.
  func compute_list_bind_uniform_set(compute_list: int, uniform_set: RID, set_index: int) -> void: pass

  ## Submits the compute list for processing on the GPU. This is the compute equivalent to `draw_list_draw`.
  func compute_list_dispatch(compute_list: int, x_groups: int, y_groups: int, z_groups: int) -> void: pass

  ## Submits the compute list for processing on the GPU with the given group counts stored in the `buffer` at `offset`. Buffer must have been created with `STORAGE_BUFFER_USAGE_DISPATCH_INDIRECT` flag.
  func compute_list_dispatch_indirect(compute_list: int, buffer: RID, offset: int) -> void: pass

  ## Finishes a list of compute commands created with the `compute_*` methods.
  func compute_list_end() -> void: pass

  ## Sets the push constant data to `buffer` for the specified `compute_list`. The shader determines how this binary data is used. The buffer's size in bytes must also be specified in `size_bytes` (this can be obtained by calling the `PackedByteArray.size` method on the passed `buffer`).
  func compute_list_set_push_constant(compute_list: int, buffer: PackedByteArray, size_bytes: int) -> void: pass

  ## Creates a new compute pipeline. It can be accessed with the RID that is returned.
  func compute_pipeline_create(shader: RID, specialization_constants: RDPipelineSpecializationConstant[] = []) -> RID: pass

  ## Returns `true` if the compute pipeline specified by the `compute_pipeline` RID is valid, `false` otherwise.
  func compute_pipeline_is_valid(compute_pipeline: RID) -> bool: pass

  ## Create a new local `RenderingDevice`. This is most useful for performing compute operations on the GPU independently from the rest of the engine.
  func create_local_device() -> RenderingDevice: pass

  ## Create a command buffer debug label region that can be displayed in third-party tools such as [url=https://renderdoc.org/]RenderDoc[/url]. All regions must be ended with a `draw_command_end_label` call. When viewed from the linear series of submissions to a single queue, calls to `draw_command_begin_label` and `draw_command_end_label` must be matched and balanced.
  func draw_command_begin_label(name: String, color: Color) -> void: pass

  ## Ends the command buffer debug label region started by a `draw_command_begin_label` call.
  func draw_command_end_label() -> void: pass

  ## This method does nothing.
  func draw_command_insert_label(name: String, color: Color) -> void: pass

  ## Starts a list of raster drawing commands created with the `draw_*` methods. The returned value should be passed to other `draw_list_*` functions.
  func draw_list_begin(framebuffer: RID, draw_flags: int = 0, clear_color_values: PackedColorArray = PackedColorArray(), clear_depth_value: float = 1.0, clear_stencil_value: int = 0, region: Rect2 = Rect2(0, 0, 0, 0), breadcrumb: int = 0) -> int: pass

  ## High-level variant of `draw_list_begin`, with the parameters automatically being adjusted for drawing onto the window specified by the `screen` ID.
  func draw_list_begin_for_screen(screen: int = 0, clear_color: Color = Color(0, 0, 0, 1)) -> int: pass

  ## This method does nothing and always returns an empty `PackedInt64Array`.
  func draw_list_begin_split(framebuffer: RID, splits: int, initial_color_action: int, final_color_action: int, initial_depth_action: int, final_depth_action: int, clear_color_values: PackedColorArray = PackedColorArray(), clear_depth: float = 1.0, clear_stencil: int = 0, region: Rect2 = Rect2(0, 0, 0, 0), storage_textures: RID[] = []) -> PackedInt64Array: pass

  ## Binds `index_array` to the specified `draw_list`.
  func draw_list_bind_index_array(draw_list: int, index_array: RID) -> void: pass

  ## Binds `render_pipeline` to the specified `draw_list`.
  func draw_list_bind_render_pipeline(draw_list: int, render_pipeline: RID) -> void: pass

  ## Binds `uniform_set` to the specified `draw_list`. A `set_index` must also be specified, which is an identifier starting from `0` that must match the one expected by the draw list.
  func draw_list_bind_uniform_set(draw_list: int, uniform_set: RID, set_index: int) -> void: pass

  ## Binds `vertex_array` to the specified `draw_list`.
  func draw_list_bind_vertex_array(draw_list: int, vertex_array: RID) -> void: pass

  ## Binds a set of `vertex_buffers` directly to the specified `draw_list` using `vertex_format` without creating a vertex array RID. Provide the number of vertices in `vertex_count`; optional per-buffer byte `offsets` may also be supplied.
  func draw_list_bind_vertex_buffers_format(draw_list: int, vertex_format: int, vertex_count: int, vertex_buffers: RID[], offsets: PackedInt64Array = PackedInt64Array()) -> void: pass

  ## Removes and disables the scissor rectangle for the specified `draw_list`. See also `draw_list_enable_scissor`.
  func draw_list_disable_scissor(draw_list: int) -> void: pass

  ## Submits `draw_list` for rendering on the GPU. This is the raster equivalent to `compute_list_dispatch`.
  func draw_list_draw(draw_list: int, use_indices: bool, instances: int, procedural_vertex_count: int = 0) -> void: pass

  ## Submits `draw_list` for rendering on the GPU with the given parameters stored in the `buffer` at `offset`. Parameters being integers: vertex count, instance count, first vertex, first instance. And when using indices: index count, instance count, first index, vertex offset, first instance. Buffer must have been created with `STORAGE_BUFFER_USAGE_DISPATCH_INDIRECT` flag.
  func draw_list_draw_indirect(draw_list: int, use_indices: bool, buffer: RID, offset: int = 0, draw_count: int = 1, stride: int = 0) -> void: pass

  ## Creates a scissor rectangle and enables it for the specified `draw_list`. Scissor rectangles are used for clipping by discarding fragments that fall outside a specified rectangular portion of the screen. See also `draw_list_disable_scissor`.
  func draw_list_enable_scissor(draw_list: int, rect: Rect2 = Rect2(0, 0, 0, 0)) -> void: pass

  ## Finishes a list of raster drawing commands created with the `draw_*` methods.
  func draw_list_end() -> void: pass

  ## Sets blend constants for the specified `draw_list` to `color`. Blend constants are used only if the graphics pipeline is created with `DYNAMIC_STATE_BLEND_CONSTANTS` flag set.
  func draw_list_set_blend_constants(draw_list: int, color: Color) -> void: pass

  ## Sets the push constant data to `buffer` for the specified `draw_list`. The shader determines how this binary data is used. The buffer's size in bytes must also be specified in `size_bytes` (this can be obtained by calling the `PackedByteArray.size` method on the passed `buffer`).
  func draw_list_set_push_constant(draw_list: int, buffer: PackedByteArray, size_bytes: int) -> void: pass

  ## Switches to the next draw pass.
  func draw_list_switch_to_next_pass() -> int: pass

  ## This method does nothing and always returns an empty `PackedInt64Array`.
  func draw_list_switch_to_next_pass_split(splits: int) -> PackedInt64Array: pass

  ## Creates a new framebuffer. It can be accessed with the RID that is returned.
  func framebuffer_create(textures: RID[], validate_with_format: int = -1, view_count: int = 1) -> RID: pass

  ## Creates a new empty framebuffer. It can be accessed with the RID that is returned.
  func framebuffer_create_empty(size: Vector2i, samples: int = 0, validate_with_format: int = -1) -> RID: pass

  ## Creates a new multipass framebuffer. It can be accessed with the RID that is returned.
  func framebuffer_create_multipass(textures: RID[], passes: RDFramebufferPass[], validate_with_format: int = -1, view_count: int = 1) -> RID: pass

  ## Creates a new framebuffer format with the specified `attachments` and `view_count`. Returns the new framebuffer's unique framebuffer format ID.
  func framebuffer_format_create(attachments: RDAttachmentFormat[], view_count: int = 1) -> int: pass

  ## Creates a new empty framebuffer format with the specified number of `samples` and returns its ID.
  func framebuffer_format_create_empty(samples: int = 0) -> int: pass

  ## Creates a multipass framebuffer format with the specified `attachments`, `passes` and `view_count` and returns its ID. If `view_count` is greater than or equal to `2`, enables multiview which is used for VR rendering. This requires support for the Vulkan multiview extension.
  func framebuffer_format_create_multipass(attachments: RDAttachmentFormat[], passes: RDFramebufferPass[], view_count: int = 1) -> int: pass

  ## Returns the number of texture samples used for the given framebuffer `format` ID (returned by `framebuffer_get_format`).
  func framebuffer_format_get_texture_samples(format: int, render_pass: int = 0) -> int: pass

  ## Returns the format ID of the framebuffer specified by the `framebuffer` RID. This ID is guaranteed to be unique for the same formats and does not need to be freed.
  func framebuffer_get_format(framebuffer: RID) -> int: pass

  ## Returns `true` if the framebuffer specified by the `framebuffer` RID is valid, `false` otherwise.
  func framebuffer_is_valid(framebuffer: RID) -> bool: pass

  ## Tries to free an object in the RenderingDevice. To avoid memory leaks, this should be called after using an object as memory management does not occur automatically when using RenderingDevice directly.
  func free_rid(rid: RID) -> void: pass

  ## This method does nothing.
  func full_barrier() -> void: pass

  ## Returns the timestamp in CPU time for the rendering step specified by `index` (in microseconds since the engine started). See also `get_captured_timestamp_gpu_time` and `capture_timestamp`.
  func get_captured_timestamp_cpu_time(index: int) -> int: pass

  ## Returns the timestamp in GPU time for the rendering step specified by `index` (in nanoseconds since the engine started). See also `get_captured_timestamp_cpu_time` and `capture_timestamp`.
  func get_captured_timestamp_gpu_time(index: int) -> int: pass

  ## Returns the timestamp's name for the rendering step specified by `index`. See also `capture_timestamp`.
  func get_captured_timestamp_name(index: int) -> String: pass

  ## Returns the total number of timestamps (rendering steps) available for profiling.
  func get_captured_timestamps_count() -> int: pass

  ## Returns the index of the last frame rendered that has rendering timestamps available for querying.
  func get_captured_timestamps_frame() -> int: pass

  ## Returns how many allocations the GPU has performed for internal driver structures.
  func get_device_allocation_count() -> int: pass

  ## Same as `get_device_allocation_count` but filtered for a given object type.
  func get_device_allocs_by_object_type(type: int) -> int: pass

  ## Same as `get_device_total_memory` but filtered for a given object type.
  func get_device_memory_by_object_type(type: int) -> int: pass

  ## Returns the name of the video adapter (e.g. "GeForce GTX 1080/PCIe/SSE2"). Equivalent to `RenderingServer.get_video_adapter_name`. See also `get_device_vendor_name`.
  func get_device_name() -> String: pass

  ## Returns the universally unique identifier for the pipeline cache. This is used to cache shader files on disk, which avoids shader recompilations on subsequent engine runs. This UUID varies depending on the graphics card model, but also the driver version. Therefore, updating graphics drivers will invalidate the shader cache.
  func get_device_pipeline_cache_uuid() -> String: pass

  ## Returns how much bytes the GPU is using.
  func get_device_total_memory() -> int: pass

  ## Returns the vendor of the video adapter (e.g. "NVIDIA Corporation"). Equivalent to `RenderingServer.get_video_adapter_vendor`. See also `get_device_name`.
  func get_device_vendor_name() -> String: pass

  ## Returns how many allocations the GPU driver has performed for internal driver structures.
  func get_driver_allocation_count() -> int: pass

  ## Same as `get_driver_allocation_count` but filtered for a given object type.
  func get_driver_allocs_by_object_type(type: int) -> int: pass

  ## Returns string report in CSV format using the following methods:
  func get_driver_and_device_memory_report() -> String: pass

  ## Same as `get_driver_total_memory` but filtered for a given object type.
  func get_driver_memory_by_object_type(type: int) -> int: pass

  ## Returns the unique identifier of the driver `resource` for the specified `rid`. Some driver resource types ignore the specified `rid`. `index` is always ignored but must be specified anyway.
  func get_driver_resource(resource: int, rid: RID, index: int) -> int: pass

  ## Returns how much bytes the GPU driver is using for internal driver structures.
  func get_driver_total_memory() -> int: pass

  ## Returns the frame count kept by the graphics API. Higher values result in higher input lag, but with more consistent throughput. For the main `RenderingDevice`, frames are cycled (usually 3 with triple-buffered V-Sync enabled). However, local `RenderingDevice`s only have 1 frame.
  func get_frame_delay() -> int: pass

  ## Returns the memory usage in bytes corresponding to the given `type`. When using Vulkan, these statistics are calculated by [url=https://github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator]Vulkan Memory Allocator[/url].
  func get_memory_usage(type: int) -> int: pass

  ## Returns a string with a performance report from the past frame. Updates every frame.
  func get_perf_report() -> String: pass

  ## Returns the name of the type of object for the given `type_index`. This value must be in range `[0; get_tracked_object_type_count - 1]`. If `get_tracked_object_type_count` is 0, then type argument is ignored and always returns the same string.
  func get_tracked_object_name(type_index: int) -> String: pass

  ## Returns how many types of trackable objects there are.
  func get_tracked_object_type_count() -> int: pass

  ## Returns `true` if the `feature` is supported by the GPU.
  func has_feature(feature: int) -> bool: pass

  ## Creates a new hit shader binding table (SBT). It can be accessed with the RID that is returned.
  func hit_sbt_create(raytracing_pipeline: RID, initial_hit_group_capacity: int) -> RID: pass

  ## Allocates a contiguous range of SBT entries from `hit_sbt`.
  func hit_sbt_range_alloc(hit_sbt: RID, hit_group_count: int) -> int: pass

  ## Frees a hit SBT range previously allocated with `hit_sbt_range_alloc`.
  func hit_sbt_range_free(hit_sbt: RID, range: int) -> int: pass

  ## Updates the contents of a hit SBT range.
  func hit_sbt_range_update(hit_sbt: RID, range: int, offset: int, hit_group_indices: PackedInt32Array) -> int: pass

  ## Sets a new `raytracing_pipeline` for `hit_sbt`.
  func hit_sbt_set_pipeline(hit_sbt: RID, raytracing_pipeline: RID) -> int: pass

  ## Creates a new index array. It can be accessed with the RID that is returned.
  func index_array_create(index_buffer: RID, index_offset: int, index_count: int) -> RID: pass

  ## Creates a new index buffer. It can be accessed with the RID that is returned.
  func index_buffer_create(size_indices: int, format: int, data: PackedByteArray = PackedByteArray(), use_restart_indices: bool = false, creation_bits: int = 0) -> RID: pass

  ## Returns the value of the specified `limit`. This limit varies depending on the current graphics hardware (and sometimes the driver version). If the given limit is exceeded, rendering errors will occur.
  func limit_get(limit: int) -> int: pass

  ## Starts a list of raytracing commands. The returned value should be passed to other `raytracing_list_*` functions.
  func raytracing_list_begin() -> int: pass

  ## Binds `raytracing_pipeline` to the specified `raytracing_list`.
  func raytracing_list_bind_raytracing_pipeline(raytracing_list: int, raytracing_pipeline: RID) -> void: pass

  ## Binds the `uniform_set` to this `raytracing_list`.
  func raytracing_list_bind_uniform_set(raytracing_list: int, uniform_set: RID, set_index: int) -> void: pass

  ## Finishes a list of raytracing commands created with the `raytracing_*` methods.
  func raytracing_list_end() -> void: pass

  ## Sets the push constant data to `buffer` for the specified `raytracing_list`. The shader determines how this binary data is used. The buffer's size in bytes must also be specified in `size_bytes` (this can be obtained by calling the `PackedByteArray.size` method on the passed `buffer`).
  func raytracing_list_set_push_constant(raytracing_list: int, buffer: PackedByteArray, size_bytes: int) -> void: pass

  ## Initializes a raytracing dispatch for `raytracing_list`, launching `width` × `height` × `depth` rays.
  func raytracing_list_trace_rays(raytracing_list: int, raygen_shader_index: int, hit_sbt: RID, width: int, height: int, depth: int) -> void: pass

  ## Creates a new raytracing pipeline. It can be accessed with the RID that is returned.
  func raytracing_pipeline_create(raygen_shaders: RDPipelineShader[], miss_shaders: RDPipelineShader[], hit_groups: RDHitGroup[], max_trace_recursion_depth: int) -> RID: pass

  ## Returns `true` if the raytracing pipeline specified by the `raytracing_pipeline` RID is valid, `false` otherwise.
  func raytracing_pipeline_is_valid(raytracing_pipeline: RID) -> bool: pass

  ## Creates a new render pipeline. It can be accessed with the RID that is returned.
  func render_pipeline_create(shader: RID, framebuffer_format: int, vertex_format: int, primitive: int, rasterization_state: RDPipelineRasterizationState, multisample_state: RDPipelineMultisampleState, stencil_state: RDPipelineDepthStencilState, color_blend_state: RDPipelineColorBlendState, dynamic_state_flags: int = 0, for_render_pass: int = 0, specialization_constants: RDPipelineSpecializationConstant[] = []) -> RID: pass

  ## Returns `true` if the render pipeline specified by the `render_pipeline` RID is valid, `false` otherwise.
  func render_pipeline_is_valid(render_pipeline: RID) -> bool: pass

  ## Creates a new sampler. It can be accessed with the RID that is returned.
  func sampler_create(state: RDSamplerState) -> RID: pass

  ## Returns `true` if implementation supports using a texture of `format` with the given `sampler_filter`.
  func sampler_is_format_supported_for_filter(format: int, sampler_filter: int) -> bool: pass

  ## Returns the framebuffer format of the given screen.
  func screen_get_framebuffer_format(screen: int = 0) -> int: pass

  ## Returns the window height matching the graphics API context for the given window ID (in pixels). Despite the parameter being named `screen`, this returns the window size. See also `screen_get_width`.
  func screen_get_height(screen: int = 0) -> int: pass

  ## Returns the window width matching the graphics API context for the given window ID (in pixels). Despite the parameter being named `screen`, this returns the window size. See also `screen_get_height`.
  func screen_get_width(screen: int = 0) -> int: pass

  ## Sets the resource name for `id` to `name`. This is used for debugging with third-party tools such as [url=https://renderdoc.org/]RenderDoc[/url].
  func set_resource_name(id: RID, name: String) -> void: pass

  ## Compiles a binary shader from `spirv_data` and returns the compiled binary data as a `PackedByteArray`. This compiled shader is specific to the GPU model and driver version used; it will not work on different GPU models or even different driver versions. See also `shader_compile_spirv_from_source`.
  func shader_compile_binary_from_spirv(spirv_data: RDShaderSPIRV, name: String = "") -> PackedByteArray: pass

  ## Compiles a SPIR-V from the shader source code in `shader_source` and returns the SPIR-V as an `RDShaderSPIRV`. This intermediate language shader is portable across different GPU models and driver versions, but cannot be run directly by GPUs until compiled into a binary shader using `shader_compile_binary_from_spirv`.
  func shader_compile_spirv_from_source(shader_source: RDShaderSource, allow_cache: bool = true) -> RDShaderSPIRV: pass

  ## Creates a new shader instance from a binary compiled shader. It can be accessed with the RID that is returned.
  func shader_create_from_bytecode(binary_data: PackedByteArray, placeholder_rid: RID = RID()) -> RID: pass

  ## Creates a new shader instance from SPIR-V intermediate code. It can be accessed with the RID that is returned.
  func shader_create_from_spirv(spirv_data: RDShaderSPIRV, name: String = "") -> RID: pass

  ## Create a placeholder RID by allocating an RID without initializing it for use in `shader_create_from_bytecode`. This allows you to create an RID for a shader and pass it around, but defer compiling the shader to a later time.
  func shader_create_placeholder() -> RID: pass

  ## Returns the internal vertex input mask. Internally, the vertex input mask is an unsigned integer consisting of the locations (specified in GLSL via. `layout(location = ...)`) of the input variables (specified in GLSL by the `in` keyword).
  func shader_get_vertex_input_attribute_mask(shader: RID) -> int: pass

  ## Creates a [url=https://vkguide.dev/docs/chapter-4/storage_buffers/]storage buffer[/url] with the specified `data` and `usage`. It can be accessed with the RID that is returned.
  func storage_buffer_create(size_bytes: int, data: PackedByteArray = PackedByteArray(), usage: int = 0, creation_bits: int = 0) -> RID: pass

  ## Pushes the frame setup and draw command buffers then marks the local device as currently processing (which allows calling `sync`).
  func submit() -> void: pass

  ## Forces a synchronization between the CPU and GPU, which may be required in certain cases. Only call this when needed, as CPU-GPU synchronization has a performance cost.
  func sync() -> void: pass

  ## Creates a new texture buffer. It can be accessed with the RID that is returned.
  func texture_buffer_create(size_bytes: int, format: int, data: PackedByteArray = PackedByteArray()) -> RID: pass

  ## Clears the specified `texture` by replacing all of its pixels with the specified `color`. `base_mipmap` and `mipmap_count` determine which mipmaps of the texture are affected by this clear operation, while `base_layer` and `layer_count` determine which layers of a 3D texture (or texture array) are affected by this clear operation. For 2D textures (which only have one layer by design), `base_layer` must be `0` and `layer_count` must be `1`.
  func texture_clear(texture: RID, color: Color, base_mipmap: int, mipmap_count: int, base_layer: int, layer_count: int) -> int: pass

  ## Copies the `from_texture` to `to_texture` with the specified `from_pos`, `to_pos` and `size` coordinates. For 2-dimensional textures, `from_pos` and `to_pos` must have a Z axis of `0`, and `size` must have a Z axis of `1`. Source and destination mipmaps/layers must also be specified, with these parameters being `0` for textures without mipmaps or single-layer textures. Returns [constant @GlobalScope.OK] if the texture copy was successful or [constant @GlobalScope.ERR_INVALID_PARAMETER] otherwise.
  func texture_copy(from_texture: RID, to_texture: RID, from_pos: Vector3, to_pos: Vector3, size: Vector3, src_mipmap: int, dst_mipmap: int, src_layer: int, dst_layer: int) -> int: pass

  ## Creates a new texture. It can be accessed with the RID that is returned.
  func texture_create(format: RDTextureFormat, view: RDTextureView, data: PackedByteArray[] = []) -> RID: pass

  ## Returns an RID for an existing `image` (`VkImage`) with the given `type`, `format`, `samples`, `usage_flags`, `width`, `height`, `depth`, `layers`, and `mipmaps`. This can be used to allow Godot to render onto foreign images.
  func texture_create_from_extension(type: int, format: int, samples: int, usage_flags: int, image: int, width: int, height: int, depth: int, layers: int, mipmaps: int = 1) -> RID: pass

  ## Creates a shared texture using the specified `view` and the texture information from `with_texture`.
  func texture_create_shared(view: RDTextureView, with_texture: RID) -> RID: pass

  ## Creates a shared texture using the specified `view` and the texture information from `with_texture`'s `layer` and `mipmap`. The number of included mipmaps from the original texture can be controlled using the `mipmaps` parameter. The `layers` parameter controls the number of included layers from the original texture for 2D texture arrays, and must be `0` for all other texture types. If `layers` is `0` for a 2D texture array, `layer` must also be `0`, and all available layers will be included. Only relevant for textures with multiple layers, such as 3D textures, texture arrays and cubemaps. For single-layer textures, use `texture_create_shared`.
  func texture_create_shared_from_slice(view: RDTextureView, with_texture: RID, layer: int, mipmap: int, mipmaps: int = 1, slice_type: int = 0, layers: int = 0) -> RID: pass

  ## Returns the `texture` data for the specified `layer` as raw binary data. For 2D textures (which only have one layer), `layer` must be `0`.
  func texture_get_data(texture: RID, layer: int) -> PackedByteArray: pass

  ## Asynchronous version of `texture_get_data`. RenderingDevice will call `callback` in a certain amount of frames with the data the texture had at the time of the request.
  func texture_get_data_async(texture: RID, layer: int, callback: Callable) -> int: pass

  ## Returns the data format used to create this texture.
  func texture_get_format(texture: RID) -> RDTextureFormat: pass

  ## Returns the internal graphics handle for this texture object. For use when communicating with third-party APIs mostly with GDExtension.
  func texture_get_native_handle(texture: RID) -> int: pass

  ## Returns the sample count that `texture_create` will use for `format`. This is `RDTextureFormat.samples` if the driver supports that sample count for the format and usage, otherwise the nearest lower supported sample count. Use this to know the actual sample count in advance, for example when choosing a matching sample count for shaders or pipelines.
  func texture_get_nearest_supported_samples(format: RDTextureFormat) -> int: pass

  ## Returns `true` if the `texture` is discardable, `false` otherwise. See `RDTextureFormat` or `texture_set_discardable`.
  func texture_is_discardable(texture: RID) -> bool: pass

  ## Returns `true` if the specified `format` is supported for the given `usage_flags`, `false` otherwise.
  func texture_is_format_supported_for_usage(format: int, usage_flags: int) -> bool: pass

  ## Returns `true` if the `texture` is shared, `false` otherwise. See `RDTextureView`.
  func texture_is_shared(texture: RID) -> bool: pass

  ## Returns `true` if the `texture` is valid, `false` otherwise.
  func texture_is_valid(texture: RID) -> bool: pass

  ## Resolves the `from_texture` texture onto `to_texture` with multisample antialiasing enabled. This must be used when rendering a framebuffer for MSAA to work. Returns [constant @GlobalScope.OK] if successful, [constant @GlobalScope.ERR_INVALID_PARAMETER] otherwise.
  func texture_resolve_multisample(from_texture: RID, to_texture: RID) -> int: pass

  ## Updates the discardable property of `texture`.
  func texture_set_discardable(texture: RID, discardable: bool) -> void: pass

  ## Updates texture data with new data, replacing the previous data in place. The updated texture data must have the same dimensions and format. For 2D textures (which only have one layer), `layer` must be `0`. Returns [constant @GlobalScope.OK] if the update was successful, [constant @GlobalScope.ERR_INVALID_PARAMETER] otherwise.
  func texture_update(texture: RID, layer: int, data: PackedByteArray) -> int: pass

  ## Builds the `tlas`. The contents of previous builds are discarded.
  func tlas_build(tlas: RID, instances: RDAccelerationStructureInstance[]) -> int: pass

  ## Creates a new Top-Level Acceleration Structure (TLAS). It can be accessed with the RID that is returned.
  func tlas_create(max_instance_count: int, flags: int) -> RID: pass

  ## Creates a new uniform buffer. It can be accessed with the RID that is returned.
  func uniform_buffer_create(size_bytes: int, data: PackedByteArray = PackedByteArray(), creation_bits: int = 0) -> RID: pass

  ## Creates a new uniform set. It can be accessed with the RID that is returned.
  func uniform_set_create(uniforms: RDUniform[], shader: RID, shader_set: int) -> RID: pass

  ## Checks if the `uniform_set` is valid, i.e. is owned.
  func uniform_set_is_valid(uniform_set: RID) -> bool: pass

  ## Creates a vertex array based on the specified buffers. Optionally, `offsets` (in bytes) may be defined for each buffer.
  func vertex_array_create(vertex_count: int, vertex_format: int, src_buffers: RID[], offsets: PackedInt64Array = PackedInt64Array()) -> RID: pass

  ## Creates a new vertex buffer. It can be accessed with the RID that is returned.
  func vertex_buffer_create(size_bytes: int, data: PackedByteArray = PackedByteArray(), creation_bits: int = 0) -> RID: pass

  ## Creates a new vertex format with the specified `vertex_descriptions`. Returns a unique vertex format ID corresponding to the newly created vertex format.
  func vertex_format_create(vertex_descriptions: RDVertexAttribute[]) -> int: pass

  ## Rendering device type does not match any of the other enum values or is unknown.
  const DEVICE_TYPE_OTHER = 0

  ## Rendering device is an integrated GPU, which is typically (but not always) slower than dedicated GPUs (`DEVICE_TYPE_DISCRETE_GPU`). On Android and iOS, the rendering device type is always considered to be `DEVICE_TYPE_INTEGRATED_GPU`.
  const DEVICE_TYPE_INTEGRATED_GPU = 1

  ## Rendering device is a dedicated GPU, which is typically (but not always) faster than integrated GPUs (`DEVICE_TYPE_INTEGRATED_GPU`).
  const DEVICE_TYPE_DISCRETE_GPU = 2

  ## Rendering device is an emulated GPU in a virtual environment. This is typically much slower than the host GPU, which means the expected performance level on a dedicated GPU will be roughly equivalent to `DEVICE_TYPE_INTEGRATED_GPU`. Virtual machine GPU passthrough (such as VFIO) will not report the device type as `DEVICE_TYPE_VIRTUAL_GPU`. Instead, the host GPU's device type will be reported as if the GPU was not emulated.
  const DEVICE_TYPE_VIRTUAL_GPU = 3

  ## Rendering device is provided by software emulation (such as Lavapipe or [url=https://github.com/google/swiftshader]SwiftShader[/url]). This is the slowest kind of rendering device available; it's typically much slower than `DEVICE_TYPE_INTEGRATED_GPU`.
  const DEVICE_TYPE_CPU = 4

  ## Represents the size of the `DeviceType` enum.
  const DEVICE_TYPE_MAX = 5

  ## Specific device object based on a physical device (`rid` parameter is ignored).
  const DRIVER_RESOURCE_LOGICAL_DEVICE = 0

  ## Physical device the specific logical device is based on (`rid` parameter is ignored).
  const DRIVER_RESOURCE_PHYSICAL_DEVICE = 1

  ## Top-most graphics API entry object (`rid` parameter is ignored).
  const DRIVER_RESOURCE_TOPMOST_OBJECT = 2

  ## The main graphics-compute command queue (`rid` parameter is ignored).
  const DRIVER_RESOURCE_COMMAND_QUEUE = 3

  ## The specific family the main queue belongs to (`rid` parameter is ignored).
  const DRIVER_RESOURCE_QUEUE_FAMILY = 4

  ## - Vulkan: `VkImage`.
  const DRIVER_RESOURCE_TEXTURE = 5

  ## The view of an owned or shared texture.
  const DRIVER_RESOURCE_TEXTURE_VIEW = 6

  ## The native id of the data format of the texture.
  const DRIVER_RESOURCE_TEXTURE_DATA_FORMAT = 7

  ## - Vulkan: `VkSampler`.
  const DRIVER_RESOURCE_SAMPLER = 8

  ## - Vulkan: `VkDescriptorSet`.
  const DRIVER_RESOURCE_UNIFORM_SET = 9

  ## Buffer of any kind of (storage, vertex, etc.).
  const DRIVER_RESOURCE_BUFFER = 10

  ## - Vulkan: `VkPipeline`.
  const DRIVER_RESOURCE_COMPUTE_PIPELINE = 11

  ## - Vulkan: `VkPipeline`.
  const DRIVER_RESOURCE_RENDER_PIPELINE = 12
  ## Request the native vulkan device handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_DEVICE = 0
  ## Request the native vulkan physical device handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_PHYSICAL_DEVICE = 1
  ## Request the native vulkan instance handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_INSTANCE = 2
  ## Request the native vulkan queue handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_QUEUE = 3
  ## Request the native vulkan queue family index handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_QUEUE_FAMILY_INDEX = 4
  ## Request the native vulkan image handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_IMAGE = 5
  ## Request the native vulkan image view handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_IMAGE_VIEW = 6
  ## Request the native vulkan image native texture format handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_IMAGE_NATIVE_TEXTURE_FORMAT = 7
  ## Request the native vulkan sampler handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_SAMPLER = 8
  ## Request the native vulkan descriptor set handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_DESCRIPTOR_SET = 9
  ## Request the native vulkan buffer handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_BUFFER = 10
  ## Request the native vulkan compute pipeline handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_COMPUTE_PIPELINE = 11
  ## Request the native vulkan render pipeline handle with `RenderingDevice.get_driver_resource()`. The handle belongs to the graphics driver.
  const DRIVER_RESOURCE_VULKAN_RENDER_PIPELINE = 12

  ## 4-bit-per-channel red/green channel data format, packed into 8 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R4G4_UNORM_PACK8 = 0

  ## 4-bit-per-channel red/green/blue/alpha channel data format, packed into 16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R4G4B4A4_UNORM_PACK16 = 1

  ## 4-bit-per-channel blue/green/red/alpha channel data format, packed into 16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_B4G4R4A4_UNORM_PACK16 = 2

  ## Red/green/blue channel data format with 5 bits of red, 6 bits of green and 5 bits of blue, packed into 16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R5G6B5_UNORM_PACK16 = 3

  ## Blue/green/red channel data format with 5 bits of blue, 6 bits of green and 5 bits of red, packed into 16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_B5G6R5_UNORM_PACK16 = 4

  ## Red/green/blue/alpha channel data format with 5 bits of red, 6 bits of green, 5 bits of blue and 1 bit of alpha, packed into 16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R5G5B5A1_UNORM_PACK16 = 5

  ## Blue/green/red/alpha channel data format with 5 bits of blue, 6 bits of green, 5 bits of red and 1 bit of alpha, packed into 16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_B5G5R5A1_UNORM_PACK16 = 6

  ## Alpha/red/green/blue channel data format with 1 bit of alpha, 5 bits of red, 6 bits of green and 5 bits of blue, packed into 16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_A1R5G5B5_UNORM_PACK16 = 7

  ## 8-bit-per-channel unsigned floating-point red channel data format with normalized value. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R8_UNORM = 8

  ## 8-bit-per-channel signed floating-point red channel data format with normalized value. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_R8_SNORM = 9

  ## 8-bit-per-channel unsigned floating-point red channel data format with scaled value (value is converted from integer to float). Values are in the `[0.0, 255.0]` range.
  const DATA_FORMAT_R8_USCALED = 10

  ## 8-bit-per-channel signed floating-point red channel data format with scaled value (value is converted from integer to float). Values are in the `[-127.0, 127.0]` range.
  const DATA_FORMAT_R8_SSCALED = 11

  ## 8-bit-per-channel unsigned integer red channel data format. Values are in the `[0, 255]` range.
  const DATA_FORMAT_R8_UINT = 12

  ## 8-bit-per-channel signed integer red channel data format. Values are in the `[-127, 127]` range.
  const DATA_FORMAT_R8_SINT = 13

  ## 8-bit-per-channel unsigned floating-point red channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R8_SRGB = 14

  ## 8-bit-per-channel unsigned floating-point red/green channel data format with normalized value. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R8G8_UNORM = 15

  ## 8-bit-per-channel signed floating-point red/green channel data format with normalized value. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_R8G8_SNORM = 16

  ## 8-bit-per-channel unsigned floating-point red/green channel data format with scaled value (value is converted from integer to float). Values are in the `[0.0, 255.0]` range.
  const DATA_FORMAT_R8G8_USCALED = 17

  ## 8-bit-per-channel signed floating-point red/green channel data format with scaled value (value is converted from integer to float). Values are in the `[-127.0, 127.0]` range.
  const DATA_FORMAT_R8G8_SSCALED = 18

  ## 8-bit-per-channel unsigned integer red/green channel data format. Values are in the `[0, 255]` range.
  const DATA_FORMAT_R8G8_UINT = 19

  ## 8-bit-per-channel signed integer red/green channel data format. Values are in the `[-127, 127]` range.
  const DATA_FORMAT_R8G8_SINT = 20

  ## 8-bit-per-channel unsigned floating-point red/green channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R8G8_SRGB = 21

  ## 8-bit-per-channel unsigned floating-point red/green/blue channel data format with normalized value. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R8G8B8_UNORM = 22

  ## 8-bit-per-channel signed floating-point red/green/blue channel data format with normalized value. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_R8G8B8_SNORM = 23

  ## 8-bit-per-channel unsigned floating-point red/green/blue channel data format with scaled value (value is converted from integer to float). Values are in the `[0.0, 255.0]` range.
  const DATA_FORMAT_R8G8B8_USCALED = 24

  ## 8-bit-per-channel signed floating-point red/green/blue channel data format with scaled value (value is converted from integer to float). Values are in the `[-127.0, 127.0]` range.
  const DATA_FORMAT_R8G8B8_SSCALED = 25

  ## 8-bit-per-channel unsigned integer red/green/blue channel data format. Values are in the `[0, 255]` range.
  const DATA_FORMAT_R8G8B8_UINT = 26

  ## 8-bit-per-channel signed integer red/green/blue channel data format. Values are in the `[-127, 127]` range.
  const DATA_FORMAT_R8G8B8_SINT = 27

  ## 8-bit-per-channel unsigned floating-point red/green/blue channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R8G8B8_SRGB = 28

  ## 8-bit-per-channel unsigned floating-point blue/green/red channel data format with normalized value. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_B8G8R8_UNORM = 29

  ## 8-bit-per-channel signed floating-point blue/green/red channel data format with normalized value. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_B8G8R8_SNORM = 30

  ## 8-bit-per-channel unsigned floating-point blue/green/red channel data format with scaled value (value is converted from integer to float). Values are in the `[0.0, 255.0]` range.
  const DATA_FORMAT_B8G8R8_USCALED = 31

  ## 8-bit-per-channel signed floating-point blue/green/red channel data format with scaled value (value is converted from integer to float). Values are in the `[-127.0, 127.0]` range.
  const DATA_FORMAT_B8G8R8_SSCALED = 32

  ## 8-bit-per-channel unsigned integer blue/green/red channel data format. Values are in the `[0, 255]` range.
  const DATA_FORMAT_B8G8R8_UINT = 33

  ## 8-bit-per-channel signed integer blue/green/red channel data format. Values are in the `[-127, 127]` range.
  const DATA_FORMAT_B8G8R8_SINT = 34

  ## 8-bit-per-channel unsigned floating-point blue/green/red data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_B8G8R8_SRGB = 35

  ## 8-bit-per-channel unsigned floating-point red/green/blue/alpha channel data format with normalized value. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R8G8B8A8_UNORM = 36

  ## 8-bit-per-channel signed floating-point red/green/blue/alpha channel data format with normalized value. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_R8G8B8A8_SNORM = 37

  ## 8-bit-per-channel unsigned floating-point red/green/blue/alpha channel data format with scaled value (value is converted from integer to float). Values are in the `[0.0, 255.0]` range.
  const DATA_FORMAT_R8G8B8A8_USCALED = 38

  ## 8-bit-per-channel signed floating-point red/green/blue/alpha channel data format with scaled value (value is converted from integer to float). Values are in the `[-127.0, 127.0]` range.
  const DATA_FORMAT_R8G8B8A8_SSCALED = 39

  ## 8-bit-per-channel unsigned integer red/green/blue/alpha channel data format. Values are in the `[0, 255]` range.
  const DATA_FORMAT_R8G8B8A8_UINT = 40

  ## 8-bit-per-channel signed integer red/green/blue/alpha channel data format. Values are in the `[-127, 127]` range.
  const DATA_FORMAT_R8G8B8A8_SINT = 41

  ## 8-bit-per-channel unsigned floating-point red/green/blue/alpha channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R8G8B8A8_SRGB = 42

  ## 8-bit-per-channel unsigned floating-point blue/green/red/alpha channel data format with normalized value. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_B8G8R8A8_UNORM = 43

  ## 8-bit-per-channel signed floating-point blue/green/red/alpha channel data format with normalized value. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_B8G8R8A8_SNORM = 44

  ## 8-bit-per-channel unsigned floating-point blue/green/red/alpha channel data format with scaled value (value is converted from integer to float). Values are in the `[0.0, 255.0]` range.
  const DATA_FORMAT_B8G8R8A8_USCALED = 45

  ## 8-bit-per-channel signed floating-point blue/green/red/alpha channel data format with scaled value (value is converted from integer to float). Values are in the `[-127.0, 127.0]` range.
  const DATA_FORMAT_B8G8R8A8_SSCALED = 46

  ## 8-bit-per-channel unsigned integer blue/green/red/alpha channel data format. Values are in the `[0, 255]` range.
  const DATA_FORMAT_B8G8R8A8_UINT = 47

  ## 8-bit-per-channel signed integer blue/green/red/alpha channel data format. Values are in the `[-127, 127]` range.
  const DATA_FORMAT_B8G8R8A8_SINT = 48

  ## 8-bit-per-channel unsigned floating-point blue/green/red/alpha channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_B8G8R8A8_SRGB = 49

  ## 8-bit-per-channel unsigned floating-point alpha/red/green/blue channel data format with normalized value, packed in 32 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_A8B8G8R8_UNORM_PACK32 = 50

  ## 8-bit-per-channel signed floating-point alpha/red/green/blue channel data format with normalized value, packed in 32 bits. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_A8B8G8R8_SNORM_PACK32 = 51

  ## 8-bit-per-channel unsigned floating-point alpha/red/green/blue channel data format with scaled value (value is converted from integer to float), packed in 32 bits. Values are in the `[0.0, 255.0]` range.
  const DATA_FORMAT_A8B8G8R8_USCALED_PACK32 = 52

  ## 8-bit-per-channel signed floating-point alpha/red/green/blue channel data format with scaled value (value is converted from integer to float), packed in 32 bits. Values are in the `[-127.0, 127.0]` range.
  const DATA_FORMAT_A8B8G8R8_SSCALED_PACK32 = 53

  ## 8-bit-per-channel unsigned integer alpha/red/green/blue channel data format, packed in 32 bits. Values are in the `[0, 255]` range.
  const DATA_FORMAT_A8B8G8R8_UINT_PACK32 = 54

  ## 8-bit-per-channel signed integer alpha/red/green/blue channel data format, packed in 32 bits. Values are in the `[-127, 127]` range.
  const DATA_FORMAT_A8B8G8R8_SINT_PACK32 = 55

  ## 8-bit-per-channel unsigned floating-point alpha/red/green/blue channel data format with normalized value and nonlinear sRGB encoding, packed in 32 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_A8B8G8R8_SRGB_PACK32 = 56

  ## Unsigned floating-point alpha/red/green/blue channel data format with normalized value, packed in 32 bits. Format contains 2 bits of alpha, 10 bits of red, 10 bits of green and 10 bits of blue. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_A2R10G10B10_UNORM_PACK32 = 57

  ## Signed floating-point alpha/red/green/blue channel data format with normalized value, packed in 32 bits. Format contains 2 bits of alpha, 10 bits of red, 10 bits of green and 10 bits of blue. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_A2R10G10B10_SNORM_PACK32 = 58

  ## Unsigned floating-point alpha/red/green/blue channel data format with normalized value, packed in 32 bits. Format contains 2 bits of alpha, 10 bits of red, 10 bits of green and 10 bits of blue. Values are in the `[0.0, 1023.0]` range for red/green/blue and `[0.0, 3.0]` for alpha.
  const DATA_FORMAT_A2R10G10B10_USCALED_PACK32 = 59

  ## Signed floating-point alpha/red/green/blue channel data format with normalized value, packed in 32 bits. Format contains 2 bits of alpha, 10 bits of red, 10 bits of green and 10 bits of blue. Values are in the `[-511.0, 511.0]` range for red/green/blue and `[-1.0, 1.0]` for alpha.
  const DATA_FORMAT_A2R10G10B10_SSCALED_PACK32 = 60

  ## Unsigned integer alpha/red/green/blue channel data format with normalized value, packed in 32 bits. Format contains 2 bits of alpha, 10 bits of red, 10 bits of green and 10 bits of blue. Values are in the `[0, 1023]` range for red/green/blue and `[0, 3]` for alpha.
  const DATA_FORMAT_A2R10G10B10_UINT_PACK32 = 61

  ## Signed integer alpha/red/green/blue channel data format with normalized value, packed in 32 bits. Format contains 2 bits of alpha, 10 bits of red, 10 bits of green and 10 bits of blue. Values are in the `[-511, 511]` range for red/green/blue and `[-1, 1]` for alpha.
  const DATA_FORMAT_A2R10G10B10_SINT_PACK32 = 62

  ## Unsigned floating-point alpha/blue/green/red channel data format with normalized value, packed in 32 bits. Format contains 2 bits of alpha, 10 bits of blue, 10 bits of green and 10 bits of red. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_A2B10G10R10_UNORM_PACK32 = 63

  ## Signed floating-point alpha/blue/green/red channel data format with normalized value, packed in 32 bits. Format contains 2 bits of alpha, 10 bits of blue, 10 bits of green and 10 bits of red. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_A2B10G10R10_SNORM_PACK32 = 64

  ## Unsigned floating-point alpha/blue/green/red channel data format with normalized value, packed in 32 bits. Format contains 2 bits of alpha, 10 bits of blue, 10 bits of green and 10 bits of red. Values are in the `[0.0, 1023.0]` range for blue/green/red and `[0.0, 3.0]` for alpha.
  const DATA_FORMAT_A2B10G10R10_USCALED_PACK32 = 65

  ## Signed floating-point alpha/blue/green/red channel data format with normalized value, packed in 32 bits. Format contains 2 bits of alpha, 10 bits of blue, 10 bits of green and 10 bits of red. Values are in the `[-511.0, 511.0]` range for blue/green/red and `[-1.0, 1.0]` for alpha.
  const DATA_FORMAT_A2B10G10R10_SSCALED_PACK32 = 66

  ## Unsigned integer alpha/blue/green/red channel data format with normalized value, packed in 32 bits. Format contains 2 bits of alpha, 10 bits of blue, 10 bits of green and 10 bits of red. Values are in the `[0, 1023]` range for blue/green/red and `[0, 3]` for alpha.
  const DATA_FORMAT_A2B10G10R10_UINT_PACK32 = 67

  ## Signed integer alpha/blue/green/red channel data format with normalized value, packed in 32 bits. Format contains 2 bits of alpha, 10 bits of blue, 10 bits of green and 10 bits of red. Values are in the `[-511, 511]` range for blue/green/red and `[-1, 1]` for alpha.
  const DATA_FORMAT_A2B10G10R10_SINT_PACK32 = 68

  ## 16-bit-per-channel unsigned floating-point red channel data format with normalized value. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R16_UNORM = 69

  ## 16-bit-per-channel signed floating-point red channel data format with normalized value. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_R16_SNORM = 70

  ## 16-bit-per-channel unsigned floating-point red channel data format with scaled value (value is converted from integer to float). Values are in the `[0.0, 65535.0]` range.
  const DATA_FORMAT_R16_USCALED = 71

  ## 16-bit-per-channel signed floating-point red channel data format with scaled value (value is converted from integer to float). Values are in the `[-32767.0, 32767.0]` range.
  const DATA_FORMAT_R16_SSCALED = 72

  ## 16-bit-per-channel unsigned integer red channel data format. Values are in the `[0.0, 65535]` range.
  const DATA_FORMAT_R16_UINT = 73

  ## 16-bit-per-channel signed integer red channel data format. Values are in the `[-32767, 32767]` range.
  const DATA_FORMAT_R16_SINT = 74

  ## 16-bit-per-channel signed floating-point red channel data format with the value stored as-is.
  const DATA_FORMAT_R16_SFLOAT = 75

  ## 16-bit-per-channel unsigned floating-point red/green channel data format with normalized value. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R16G16_UNORM = 76

  ## 16-bit-per-channel signed floating-point red/green channel data format with normalized value. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_R16G16_SNORM = 77

  ## 16-bit-per-channel unsigned floating-point red/green channel data format with scaled value (value is converted from integer to float). Values are in the `[0.0, 65535.0]` range.
  const DATA_FORMAT_R16G16_USCALED = 78

  ## 16-bit-per-channel signed floating-point red/green channel data format with scaled value (value is converted from integer to float). Values are in the `[-32767.0, 32767.0]` range.
  const DATA_FORMAT_R16G16_SSCALED = 79

  ## 16-bit-per-channel unsigned integer red/green channel data format. Values are in the `[0.0, 65535]` range.
  const DATA_FORMAT_R16G16_UINT = 80

  ## 16-bit-per-channel signed integer red/green channel data format. Values are in the `[-32767, 32767]` range.
  const DATA_FORMAT_R16G16_SINT = 81

  ## 16-bit-per-channel signed floating-point red/green channel data format with the value stored as-is.
  const DATA_FORMAT_R16G16_SFLOAT = 82

  ## 16-bit-per-channel unsigned floating-point red/green/blue channel data format with normalized value. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R16G16B16_UNORM = 83

  ## 16-bit-per-channel signed floating-point red/green/blue channel data format with normalized value. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_R16G16B16_SNORM = 84

  ## 16-bit-per-channel unsigned floating-point red/green/blue channel data format with scaled value (value is converted from integer to float). Values are in the `[0.0, 65535.0]` range.
  const DATA_FORMAT_R16G16B16_USCALED = 85

  ## 16-bit-per-channel signed floating-point red/green/blue channel data format with scaled value (value is converted from integer to float). Values are in the `[-32767.0, 32767.0]` range.
  const DATA_FORMAT_R16G16B16_SSCALED = 86

  ## 16-bit-per-channel unsigned integer red/green/blue channel data format. Values are in the `[0.0, 65535]` range.
  const DATA_FORMAT_R16G16B16_UINT = 87

  ## 16-bit-per-channel signed integer red/green/blue channel data format. Values are in the `[-32767, 32767]` range.
  const DATA_FORMAT_R16G16B16_SINT = 88

  ## 16-bit-per-channel signed floating-point red/green/blue channel data format with the value stored as-is.
  const DATA_FORMAT_R16G16B16_SFLOAT = 89

  ## 16-bit-per-channel unsigned floating-point red/green/blue/alpha channel data format with normalized value. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R16G16B16A16_UNORM = 90

  ## 16-bit-per-channel signed floating-point red/green/blue/alpha channel data format with normalized value. Values are in the `[-1.0, 1.0]` range.
  const DATA_FORMAT_R16G16B16A16_SNORM = 91

  ## 16-bit-per-channel unsigned floating-point red/green/blue/alpha channel data format with scaled value (value is converted from integer to float). Values are in the `[0.0, 65535.0]` range.
  const DATA_FORMAT_R16G16B16A16_USCALED = 92

  ## 16-bit-per-channel signed floating-point red/green/blue/alpha channel data format with scaled value (value is converted from integer to float). Values are in the `[-32767.0, 32767.0]` range.
  const DATA_FORMAT_R16G16B16A16_SSCALED = 93

  ## 16-bit-per-channel unsigned integer red/green/blue/alpha channel data format. Values are in the `[0.0, 65535]` range.
  const DATA_FORMAT_R16G16B16A16_UINT = 94

  ## 16-bit-per-channel signed integer red/green/blue/alpha channel data format. Values are in the `[-32767, 32767]` range.
  const DATA_FORMAT_R16G16B16A16_SINT = 95

  ## 16-bit-per-channel signed floating-point red/green/blue/alpha channel data format with the value stored as-is.
  const DATA_FORMAT_R16G16B16A16_SFLOAT = 96

  ## 32-bit-per-channel unsigned integer red channel data format. Values are in the `[0, 2^32 - 1]` range.
  const DATA_FORMAT_R32_UINT = 97

  ## 32-bit-per-channel signed integer red channel data format. Values are in the `[2^31 + 1, 2^31 - 1]` range.
  const DATA_FORMAT_R32_SINT = 98

  ## 32-bit-per-channel signed floating-point red channel data format with the value stored as-is.
  const DATA_FORMAT_R32_SFLOAT = 99

  ## 32-bit-per-channel unsigned integer red/green channel data format. Values are in the `[0, 2^32 - 1]` range.
  const DATA_FORMAT_R32G32_UINT = 100

  ## 32-bit-per-channel signed integer red/green channel data format. Values are in the `[2^31 + 1, 2^31 - 1]` range.
  const DATA_FORMAT_R32G32_SINT = 101

  ## 32-bit-per-channel signed floating-point red/green channel data format with the value stored as-is.
  const DATA_FORMAT_R32G32_SFLOAT = 102

  ## 32-bit-per-channel unsigned integer red/green/blue channel data format. Values are in the `[0, 2^32 - 1]` range.
  const DATA_FORMAT_R32G32B32_UINT = 103

  ## 32-bit-per-channel signed integer red/green/blue channel data format. Values are in the `[2^31 + 1, 2^31 - 1]` range.
  const DATA_FORMAT_R32G32B32_SINT = 104

  ## 32-bit-per-channel signed floating-point red/green/blue channel data format with the value stored as-is.
  const DATA_FORMAT_R32G32B32_SFLOAT = 105

  ## 32-bit-per-channel unsigned integer red/green/blue/alpha channel data format. Values are in the `[0, 2^32 - 1]` range.
  const DATA_FORMAT_R32G32B32A32_UINT = 106

  ## 32-bit-per-channel signed integer red/green/blue/alpha channel data format. Values are in the `[2^31 + 1, 2^31 - 1]` range.
  const DATA_FORMAT_R32G32B32A32_SINT = 107

  ## 32-bit-per-channel signed floating-point red/green/blue/alpha channel data format with the value stored as-is.
  const DATA_FORMAT_R32G32B32A32_SFLOAT = 108

  ## 64-bit-per-channel unsigned integer red channel data format. Values are in the `[0, 2^64 - 1]` range.
  const DATA_FORMAT_R64_UINT = 109

  ## 64-bit-per-channel signed integer red channel data format. Values are in the `[2^63 + 1, 2^63 - 1]` range.
  const DATA_FORMAT_R64_SINT = 110

  ## 64-bit-per-channel signed floating-point red channel data format with the value stored as-is.
  const DATA_FORMAT_R64_SFLOAT = 111

  ## 64-bit-per-channel unsigned integer red/green channel data format. Values are in the `[0, 2^64 - 1]` range.
  const DATA_FORMAT_R64G64_UINT = 112

  ## 64-bit-per-channel signed integer red/green channel data format. Values are in the `[2^63 + 1, 2^63 - 1]` range.
  const DATA_FORMAT_R64G64_SINT = 113

  ## 64-bit-per-channel signed floating-point red/green channel data format with the value stored as-is.
  const DATA_FORMAT_R64G64_SFLOAT = 114

  ## 64-bit-per-channel unsigned integer red/green/blue channel data format. Values are in the `[0, 2^64 - 1]` range.
  const DATA_FORMAT_R64G64B64_UINT = 115

  ## 64-bit-per-channel signed integer red/green/blue channel data format. Values are in the `[2^63 + 1, 2^63 - 1]` range.
  const DATA_FORMAT_R64G64B64_SINT = 116

  ## 64-bit-per-channel signed floating-point red/green/blue channel data format with the value stored as-is.
  const DATA_FORMAT_R64G64B64_SFLOAT = 117

  ## 64-bit-per-channel unsigned integer red/green/blue/alpha channel data format. Values are in the `[0, 2^64 - 1]` range.
  const DATA_FORMAT_R64G64B64A64_UINT = 118

  ## 64-bit-per-channel signed integer red/green/blue/alpha channel data format. Values are in the `[2^63 + 1, 2^63 - 1]` range.
  const DATA_FORMAT_R64G64B64A64_SINT = 119

  ## 64-bit-per-channel signed floating-point red/green/blue/alpha channel data format with the value stored as-is.
  const DATA_FORMAT_R64G64B64A64_SFLOAT = 120

  ## Unsigned floating-point blue/green/red data format with the value stored as-is, packed in 32 bits. The format's precision is 10 bits of blue channel, 11 bits of green channel and 11 bits of red channel.
  const DATA_FORMAT_B10G11R11_UFLOAT_PACK32 = 121

  ## Unsigned floating-point exposure/blue/green/red data format with the value stored as-is, packed in 32 bits. The format's precision is 5 bits of exposure, 9 bits of blue channel, 9 bits of green channel and 9 bits of red channel.
  const DATA_FORMAT_E5B9G9R9_UFLOAT_PACK32 = 122

  ## 16-bit unsigned floating-point depth data format with normalized value. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_D16_UNORM = 123

  ## 24-bit unsigned floating-point depth data format with normalized value, plus 8 unused bits, packed in 32 bits. Values for depth are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_X8_D24_UNORM_PACK32 = 124

  ## 32-bit signed floating-point depth data format with the value stored as-is.
  const DATA_FORMAT_D32_SFLOAT = 125

  ## 8-bit unsigned integer stencil data format.
  const DATA_FORMAT_S8_UINT = 126

  ## 16-bit unsigned floating-point depth data format with normalized value, plus 8 bits of stencil in unsigned integer format. Values for depth are in the `[0.0, 1.0]` range. Values for stencil are in the `[0, 255]` range.
  const DATA_FORMAT_D16_UNORM_S8_UINT = 127

  ## 24-bit unsigned floating-point depth data format with normalized value, plus 8 bits of stencil in unsigned integer format. Values for depth are in the `[0.0, 1.0]` range. Values for stencil are in the `[0, 255]` range.
  const DATA_FORMAT_D24_UNORM_S8_UINT = 128

  ## 32-bit signed floating-point depth data format with the value stored as-is, plus 8 bits of stencil in unsigned integer format. Values for stencil are in the `[0, 255]` range.
  const DATA_FORMAT_D32_SFLOAT_S8_UINT = 129

  ## VRAM-compressed unsigned red/green/blue channel data format with normalized value. Values are in the `[0.0, 1.0]` range. The format's precision is 5 bits of red channel, 6 bits of green channel and 5 bits of blue channel. Using BC1 texture compression (also known as S3TC DXT1).
  const DATA_FORMAT_BC1_RGB_UNORM_BLOCK = 130

  ## VRAM-compressed unsigned red/green/blue channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range. The format's precision is 5 bits of red channel, 6 bits of green channel, and 5 bits of blue channel. Using BC1 texture compression (also known as S3TC DXT1).
  const DATA_FORMAT_BC1_RGB_SRGB_BLOCK = 131

  ## VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value. Values are in the `[0.0, 1.0]` range. The format's precision is 5 bits of red channel, 6 bits of green channel, 5 bits of blue channel and 1 bit of alpha channel. Using BC1 texture compression (also known as S3TC DXT1).
  const DATA_FORMAT_BC1_RGBA_UNORM_BLOCK = 132

  ## VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range. The format's precision is 5 bits of red channel, 6 bits of green channel, 5 bits of blue channel, and 1 bit of alpha channel. Using BC1 texture compression (also known as S3TC DXT1).
  const DATA_FORMAT_BC1_RGBA_SRGB_BLOCK = 133

  ## VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value. Values are in the `[0.0, 1.0]` range. The format's precision is 5 bits of red channel, 6 bits of green channel, 5 bits of blue channel and 4 bits of alpha channel. Using BC2 texture compression (also known as S3TC DXT3).
  const DATA_FORMAT_BC2_UNORM_BLOCK = 134

  ## VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range. The format's precision is 5 bits of red channel, 6 bits of green channel, 5 bits of blue channel, and 4 bits of alpha channel. Using BC2 texture compression (also known as S3TC DXT3).
  const DATA_FORMAT_BC2_SRGB_BLOCK = 135

  ## VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value. Values are in the `[0.0, 1.0]` range. The format's precision is 5 bits of red channel, 6 bits of green channel, 5 bits of blue channel and 8 bits of alpha channel. Using BC3 texture compression (also known as S3TC DXT5).
  const DATA_FORMAT_BC3_UNORM_BLOCK = 136

  ## VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range. The format's precision is 5 bits of red channel, 6 bits of green channel, 5 bits of blue channel, and 8 bits of alpha channel. Using BC3 texture compression (also known as S3TC DXT5).
  const DATA_FORMAT_BC3_SRGB_BLOCK = 137

  ## VRAM-compressed unsigned red channel data format with normalized value. Values are in the `[0.0, 1.0]` range. The format's precision is 8 bits of red channel. Using BC4 texture compression.
  const DATA_FORMAT_BC4_UNORM_BLOCK = 138

  ## VRAM-compressed signed red channel data format with normalized value. Values are in the `[-1.0, 1.0]` range. The format's precision is 8 bits of red channel. Using BC4 texture compression.
  const DATA_FORMAT_BC4_SNORM_BLOCK = 139

  ## VRAM-compressed unsigned red/green channel data format with normalized value. Values are in the `[0.0, 1.0]` range. The format's precision is 8 bits of red channel and 8 bits of green channel. Using BC5 texture compression (also known as S3TC RGTC).
  const DATA_FORMAT_BC5_UNORM_BLOCK = 140

  ## VRAM-compressed signed red/green channel data format with normalized value. Values are in the `[-1.0, 1.0]` range. The format's precision is 8 bits of red channel and 8 bits of green channel. Using BC5 texture compression (also known as S3TC RGTC).
  const DATA_FORMAT_BC5_SNORM_BLOCK = 141

  ## VRAM-compressed unsigned red/green/blue channel data format with the floating-point value stored as-is. The format's precision is between 10 and 13 bits for the red/green/blue channels. Using BC6H texture compression (also known as BPTC HDR).
  const DATA_FORMAT_BC6H_UFLOAT_BLOCK = 142

  ## VRAM-compressed signed red/green/blue channel data format with the floating-point value stored as-is. The format's precision is between 10 and 13 bits for the red/green/blue channels. Using BC6H texture compression (also known as BPTC HDR).
  const DATA_FORMAT_BC6H_SFLOAT_BLOCK = 143

  ## VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value. Values are in the `[0.0, 1.0]` range. The format's precision is between 4 and 7 bits for the red/green/blue channels and between 0 and 8 bits for the alpha channel. Also known as BPTC LDR.
  const DATA_FORMAT_BC7_UNORM_BLOCK = 144

  ## VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range. The format's precision is between 4 and 7 bits for the red/green/blue channels and between 0 and 8 bits for the alpha channel. Also known as BPTC LDR.
  const DATA_FORMAT_BC7_SRGB_BLOCK = 145

  ## VRAM-compressed unsigned red/green/blue channel data format with normalized value. Values are in the `[0.0, 1.0]` range. Using ETC2 texture compression.
  const DATA_FORMAT_ETC2_R8G8B8_UNORM_BLOCK = 146

  ## VRAM-compressed unsigned red/green/blue channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range. Using ETC2 texture compression.
  const DATA_FORMAT_ETC2_R8G8B8_SRGB_BLOCK = 147

  ## VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value. Values are in the `[0.0, 1.0]` range. Red/green/blue use 8 bit of precision each, with alpha using 1 bit of precision. Using ETC2 texture compression.
  const DATA_FORMAT_ETC2_R8G8B8A1_UNORM_BLOCK = 148

  ## VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range. Red/green/blue use 8 bit of precision each, with alpha using 1 bit of precision. Using ETC2 texture compression.
  const DATA_FORMAT_ETC2_R8G8B8A1_SRGB_BLOCK = 149

  ## VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value. Values are in the `[0.0, 1.0]` range. Red/green/blue use 8 bits of precision each, with alpha using 8 bits of precision. Using ETC2 texture compression.
  const DATA_FORMAT_ETC2_R8G8B8A8_UNORM_BLOCK = 150

  ## VRAM-compressed unsigned red/green/blue/alpha channel data format with normalized value and nonlinear sRGB encoding. Values are in the `[0.0, 1.0]` range. Red/green/blue use 8 bits of precision each, with alpha using 8 bits of precision. Using ETC2 texture compression.
  const DATA_FORMAT_ETC2_R8G8B8A8_SRGB_BLOCK = 151

  ## 11-bit VRAM-compressed unsigned red channel data format with normalized value. Values are in the `[0.0, 1.0]` range. Using ETC2 texture compression.
  const DATA_FORMAT_EAC_R11_UNORM_BLOCK = 152

  ## 11-bit VRAM-compressed signed red channel data format with normalized value. Values are in the `[-1.0, 1.0]` range. Using ETC2 texture compression.
  const DATA_FORMAT_EAC_R11_SNORM_BLOCK = 153

  ## 11-bit VRAM-compressed unsigned red/green channel data format with normalized value. Values are in the `[0.0, 1.0]` range. Using ETC2 texture compression.
  const DATA_FORMAT_EAC_R11G11_UNORM_BLOCK = 154

  ## 11-bit VRAM-compressed signed red/green channel data format with normalized value. Values are in the `[-1.0, 1.0]` range. Using ETC2 texture compression.
  const DATA_FORMAT_EAC_R11G11_SNORM_BLOCK = 155

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 4×4 blocks (highest quality). Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_4x4_UNORM_BLOCK = 156

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 4×4 blocks (highest quality). Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_4x4_SRGB_BLOCK = 157

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 5×4 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_5x4_UNORM_BLOCK = 158

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 5×4 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_5x4_SRGB_BLOCK = 159

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 5×5 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_5x5_UNORM_BLOCK = 160

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 5×5 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_5x5_SRGB_BLOCK = 161

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 6×5 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_6x5_UNORM_BLOCK = 162

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 6×5 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_6x5_SRGB_BLOCK = 163

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 6×6 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_6x6_UNORM_BLOCK = 164

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 6×6 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_6x6_SRGB_BLOCK = 165

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 8×5 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_8x5_UNORM_BLOCK = 166

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 8×5 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_8x5_SRGB_BLOCK = 167

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 8×6 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_8x6_UNORM_BLOCK = 168

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 8×6 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_8x6_SRGB_BLOCK = 169

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 8×8 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_8x8_UNORM_BLOCK = 170

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 8×8 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_8x8_SRGB_BLOCK = 171

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 10×5 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_10x5_UNORM_BLOCK = 172

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 10×5 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_10x5_SRGB_BLOCK = 173

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 10×6 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_10x6_UNORM_BLOCK = 174

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 10×6 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_10x6_SRGB_BLOCK = 175

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 10×8 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_10x8_UNORM_BLOCK = 176

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 10×8 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_10x8_SRGB_BLOCK = 177

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 10×10 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_10x10_UNORM_BLOCK = 178

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 10×10 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_10x10_SRGB_BLOCK = 179

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 12×10 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_12x10_UNORM_BLOCK = 180

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 12×10 blocks. Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_12x10_SRGB_BLOCK = 181

  ## VRAM-compressed unsigned floating-point data format with normalized value, packed in 12 blocks (lowest quality). Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_12x12_UNORM_BLOCK = 182

  ## VRAM-compressed unsigned floating-point data format with normalized value and nonlinear sRGB encoding, packed in 12 blocks (lowest quality). Values are in the `[0.0, 1.0]` range. Using ASTC compression.
  const DATA_FORMAT_ASTC_12x12_SRGB_BLOCK = 183

  ## 8-bit-per-channel unsigned floating-point green/blue/red channel data format with normalized value. Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G8B8G8R8_422_UNORM = 184

  ## 8-bit-per-channel unsigned floating-point blue/green/red channel data format with normalized value. Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_B8G8R8G8_422_UNORM = 185

  ## 8-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, stored across 3 separate planes (green + blue + red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal and vertical resolution (i.e. 2×2 adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G8_B8_R8_3PLANE_420_UNORM = 186

  ## 8-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, stored across 2 separate planes (green + blue/red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal and vertical resolution (i.e. 2×2 adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G8_B8R8_2PLANE_420_UNORM = 187

  ## 8-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, stored across 2 separate planes (green + blue + red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G8_B8_R8_3PLANE_422_UNORM = 188

  ## 8-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, stored across 2 separate planes (green + blue/red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G8_B8R8_2PLANE_422_UNORM = 189

  ## 8-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, stored across 3 separate planes. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_G8_B8_R8_3PLANE_444_UNORM = 190

  ## 10-bit-per-channel unsigned floating-point red channel data with normalized value, plus 6 unused bits, packed in 16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R10X6_UNORM_PACK16 = 191

  ## 10-bit-per-channel unsigned floating-point red/green channel data with normalized value, plus 6 unused bits after each channel, packed in 2×16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R10X6G10X6_UNORM_2PACK16 = 192

  ## 10-bit-per-channel unsigned floating-point red/green/blue/alpha channel data with normalized value, plus 6 unused bits after each channel, packed in 4×16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R10X6G10X6B10X6A10X6_UNORM_4PACK16 = 193

  ## 10-bit-per-channel unsigned floating-point green/blue/green/red channel data with normalized value, plus 6 unused bits after each channel, packed in 4×16 bits. Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel). The green channel is listed twice, but contains different values to allow it to be represented at full resolution.
  const DATA_FORMAT_G10X6B10X6G10X6R10X6_422_UNORM_4PACK16 = 194

  ## 10-bit-per-channel unsigned floating-point blue/green/red/green channel data with normalized value, plus 6 unused bits after each channel, packed in 4×16 bits. Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel). The green channel is listed twice, but contains different values to allow it to be represented at full resolution.
  const DATA_FORMAT_B10X6G10X6R10X6G10X6_422_UNORM_4PACK16 = 195

  ## 10-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Packed in 3×16 bits and stored across 2 separate planes (green + blue + red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal and vertical resolution (i.e. 2×2 adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G10X6_B10X6_R10X6_3PLANE_420_UNORM_3PACK16 = 196

  ## 10-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Packed in 3×16 bits and stored across 2 separate planes (green + blue/red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal and vertical resolution (i.e. 2×2 adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G10X6_B10X6R10X6_2PLANE_420_UNORM_3PACK16 = 197

  ## 10-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Packed in 3×16 bits and stored across 3 separate planes (green + blue + red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G10X6_B10X6_R10X6_3PLANE_422_UNORM_3PACK16 = 198

  ## 10-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Packed in 3×16 bits and stored across 3 separate planes (green + blue/red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G10X6_B10X6R10X6_2PLANE_422_UNORM_3PACK16 = 199

  ## 10-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Packed in 3×16 bits and stored across 3 separate planes (green + blue + red). Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_G10X6_B10X6_R10X6_3PLANE_444_UNORM_3PACK16 = 200

  ## 12-bit-per-channel unsigned floating-point red channel data with normalized value, plus 6 unused bits, packed in 16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R12X4_UNORM_PACK16 = 201

  ## 12-bit-per-channel unsigned floating-point red/green channel data with normalized value, plus 6 unused bits after each channel, packed in 2×16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R12X4G12X4_UNORM_2PACK16 = 202

  ## 12-bit-per-channel unsigned floating-point red/green/blue/alpha channel data with normalized value, plus 6 unused bits after each channel, packed in 4×16 bits. Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_R12X4G12X4B12X4A12X4_UNORM_4PACK16 = 203

  ## 12-bit-per-channel unsigned floating-point green/blue/green/red channel data with normalized value, plus 6 unused bits after each channel, packed in 4×16 bits. Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel). The green channel is listed twice, but contains different values to allow it to be represented at full resolution.
  const DATA_FORMAT_G12X4B12X4G12X4R12X4_422_UNORM_4PACK16 = 204

  ## 12-bit-per-channel unsigned floating-point blue/green/red/green channel data with normalized value, plus 6 unused bits after each channel, packed in 4×16 bits. Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel). The green channel is listed twice, but contains different values to allow it to be represented at full resolution.
  const DATA_FORMAT_B12X4G12X4R12X4G12X4_422_UNORM_4PACK16 = 205

  ## 12-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Packed in 3×16 bits and stored across 2 separate planes (green + blue + red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal and vertical resolution (i.e. 2×2 adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G12X4_B12X4_R12X4_3PLANE_420_UNORM_3PACK16 = 206

  ## 12-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Packed in 3×16 bits and stored across 2 separate planes (green + blue/red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal and vertical resolution (i.e. 2×2 adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G12X4_B12X4R12X4_2PLANE_420_UNORM_3PACK16 = 207

  ## 12-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Packed in 3×16 bits and stored across 3 separate planes (green + blue + red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G12X4_B12X4_R12X4_3PLANE_422_UNORM_3PACK16 = 208

  ## 12-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Packed in 3×16 bits and stored across 3 separate planes (green + blue/red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G12X4_B12X4R12X4_2PLANE_422_UNORM_3PACK16 = 209

  ## 12-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Packed in 3×16 bits and stored across 3 separate planes (green + blue + red). Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_G12X4_B12X4_R12X4_3PLANE_444_UNORM_3PACK16 = 210

  ## 16-bit-per-channel unsigned floating-point green/blue/red channel data format with normalized value. Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G16B16G16R16_422_UNORM = 211

  ## 16-bit-per-channel unsigned floating-point blue/green/red channel data format with normalized value. Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_B16G16R16G16_422_UNORM = 212

  ## 16-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Stored across 2 separate planes (green + blue + red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal and vertical resolution (i.e. 2×2 adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G16_B16_R16_3PLANE_420_UNORM = 213

  ## 16-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Stored across 2 separate planes (green + blue/red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal and vertical resolution (i.e. 2×2 adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G16_B16R16_2PLANE_420_UNORM = 214

  ## 16-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Stored across 3 separate planes (green + blue + red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G16_B16_R16_3PLANE_422_UNORM = 215

  ## 16-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Stored across 3 separate planes (green + blue/red). Values are in the `[0.0, 1.0]` range. Blue and red channel data is stored at halved horizontal resolution (i.e. 2 horizontally adjacent pixels will share the same value for the blue/red channel).
  const DATA_FORMAT_G16_B16R16_2PLANE_422_UNORM = 216

  ## 16-bit-per-channel unsigned floating-point green/blue/red channel data with normalized value, plus 6 unused bits after each channel. Stored across 3 separate planes (green + blue + red). Values are in the `[0.0, 1.0]` range.
  const DATA_FORMAT_G16_B16_R16_3PLANE_444_UNORM = 217
  ## Use the astc 4x4 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_4x4_SFLOAT_BLOCK = 218
  ## Use the astc 5x4 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_5x4_SFLOAT_BLOCK = 219
  ## Use the astc 5x5 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_5x5_SFLOAT_BLOCK = 220
  ## Use the astc 6x5 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_6x5_SFLOAT_BLOCK = 221
  ## Use the astc 6x6 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_6x6_SFLOAT_BLOCK = 222
  ## Use the astc 8x5 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_8x5_SFLOAT_BLOCK = 223
  ## Use the astc 8x6 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_8x6_SFLOAT_BLOCK = 224
  ## Use the astc 8x8 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_8x8_SFLOAT_BLOCK = 225
  ## Use the astc 10x5 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_10x5_SFLOAT_BLOCK = 226
  ## Use the astc 10x6 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_10x6_SFLOAT_BLOCK = 227
  ## Use the astc 10x8 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_10x8_SFLOAT_BLOCK = 228
  ## Use the astc 10x10 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_10x10_SFLOAT_BLOCK = 229
  ## Use the astc 12x10 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_12x10_SFLOAT_BLOCK = 230
  ## Use the astc 12x12 sfloat block texture format. Check device support before creating a texture with this format.
  const DATA_FORMAT_ASTC_12x12_SFLOAT_BLOCK = 231

  ## Represents the size of the `DataFormat` enum.
  const DATA_FORMAT_MAX = 232

  ## Vertex shader barrier mask.
  const BARRIER_MASK_VERTEX = 1

  ## Fragment shader barrier mask.
  const BARRIER_MASK_FRAGMENT = 8

  ## Compute barrier mask.
  const BARRIER_MASK_COMPUTE = 2

  ## Transfer barrier mask.
  const BARRIER_MASK_TRANSFER = 4

  ## Raster barrier mask (vertex and fragment). Equivalent to `BARRIER_MASK_VERTEX | BARRIER_MASK_FRAGMENT`.
  const BARRIER_MASK_RASTER = 9

  ## Barrier mask for all types (vertex, fragment, compute, transfer).
  const BARRIER_MASK_ALL_BARRIERS = 32767

  ## No barrier for any type.
  const BARRIER_MASK_NO_BARRIER = 32768

  ## 1-dimensional texture.
  const TEXTURE_TYPE_1D = 0

  ## 2-dimensional texture.
  const TEXTURE_TYPE_2D = 1

  ## 3-dimensional texture.
  const TEXTURE_TYPE_3D = 2

  ## `Cubemap` texture.
  const TEXTURE_TYPE_CUBE = 3

  ## Array of 1-dimensional textures.
  const TEXTURE_TYPE_1D_ARRAY = 4

  ## Array of 2-dimensional textures.
  const TEXTURE_TYPE_2D_ARRAY = 5

  ## Array of `Cubemap` textures.
  const TEXTURE_TYPE_CUBE_ARRAY = 6

  ## Represents the size of the `TextureType` enum.
  const TEXTURE_TYPE_MAX = 7

  ## Perform 1 texture sample (this is the fastest but lowest-quality for antialiasing).
  const TEXTURE_SAMPLES_1 = 0

  ## Perform 2 texture samples.
  const TEXTURE_SAMPLES_2 = 1

  ## Perform 4 texture samples.
  const TEXTURE_SAMPLES_4 = 2

  ## Perform 8 texture samples. Not supported on mobile GPUs (including Apple Silicon).
  const TEXTURE_SAMPLES_8 = 3

  ## Perform 16 texture samples. Not supported on mobile GPUs and many desktop GPUs.
  const TEXTURE_SAMPLES_16 = 4

  ## Perform 32 texture samples. Not supported on most GPUs.
  const TEXTURE_SAMPLES_32 = 5

  ## Perform 64 texture samples (this is the slowest but highest-quality for antialiasing). Not supported on most GPUs.
  const TEXTURE_SAMPLES_64 = 6

  ## Represents the size of the `TextureSamples` enum.
  const TEXTURE_SAMPLES_MAX = 7

  ## Texture can be sampled.
  const TEXTURE_USAGE_SAMPLING_BIT = 1

  ## Texture can be used as a color attachment in a framebuffer.
  const TEXTURE_USAGE_COLOR_ATTACHMENT_BIT = 2

  ## Texture can be used as a depth/stencil attachment in a framebuffer.
  const TEXTURE_USAGE_DEPTH_STENCIL_ATTACHMENT_BIT = 4

  ## Texture can be used as a depth/stencil resolve attachment in a framebuffer.
  const TEXTURE_USAGE_DEPTH_RESOLVE_ATTACHMENT_BIT = 4096

  ## Texture can be used as a [url=https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#descriptorsets-storageimage]storage image[/url].
  const TEXTURE_USAGE_STORAGE_BIT = 8

  ## Texture can be used as a [url=https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#descriptorsets-storageimage]storage image[/url] with support for atomic operations.
  const TEXTURE_USAGE_STORAGE_ATOMIC_BIT = 16

  ## Texture can be read back on the CPU using `texture_get_data` faster than without this bit, since it is always kept in the system memory.
  const TEXTURE_USAGE_CPU_READ_BIT = 32

  ## Texture can be updated using `texture_update`.
  const TEXTURE_USAGE_CAN_UPDATE_BIT = 64

  ## Texture can be a source for `texture_copy`.
  const TEXTURE_USAGE_CAN_COPY_FROM_BIT = 128

  ## Texture can be a destination for `texture_copy`.
  const TEXTURE_USAGE_CAN_COPY_TO_BIT = 256

  ## Texture can be used as a [url=https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#descriptorsets-inputattachment]input attachment[/url] in a framebuffer.
  const TEXTURE_USAGE_INPUT_ATTACHMENT_BIT = 512

  ## Return the sampled value as-is.
  const TEXTURE_SWIZZLE_IDENTITY = 0

  ## Always return `0.0` when sampling.
  const TEXTURE_SWIZZLE_ZERO = 1

  ## Always return `1.0` when sampling.
  const TEXTURE_SWIZZLE_ONE = 2

  ## Sample the red color channel.
  const TEXTURE_SWIZZLE_R = 3

  ## Sample the green color channel.
  const TEXTURE_SWIZZLE_G = 4

  ## Sample the blue color channel.
  const TEXTURE_SWIZZLE_B = 5

  ## Sample the alpha channel.
  const TEXTURE_SWIZZLE_A = 6

  ## Represents the size of the `TextureSwizzle` enum.
  const TEXTURE_SWIZZLE_MAX = 7

  ## 2-dimensional texture slice.
  const TEXTURE_SLICE_2D = 0

  ## Cubemap texture slice.
  const TEXTURE_SLICE_CUBEMAP = 1

  ## 3-dimensional texture slice.
  const TEXTURE_SLICE_3D = 2

  ## 2-dimensional texture array slice.
  const TEXTURE_SLICE_2D_ARRAY = 3

  ## Nearest-neighbor sampler filtering. Sampling at higher resolutions than the source will result in a pixelated look.
  const SAMPLER_FILTER_NEAREST = 0

  ## Bilinear sampler filtering. Sampling at higher resolutions than the source will result in a blurry look.
  const SAMPLER_FILTER_LINEAR = 1

  ## Sample with repeating enabled.
  const SAMPLER_REPEAT_MODE_REPEAT = 0

  ## Sample with mirrored repeating enabled. When sampling outside the `[0.0, 1.0]` range, return a mirrored version of the sampler. This mirrored version is mirrored again if sampling further away, with the pattern repeating indefinitely.
  const SAMPLER_REPEAT_MODE_MIRRORED_REPEAT = 1

  ## Sample with repeating disabled. When sampling outside the `[0.0, 1.0]` range, return the color of the last pixel on the edge.
  const SAMPLER_REPEAT_MODE_CLAMP_TO_EDGE = 2

  ## Sample with repeating disabled. When sampling outside the `[0.0, 1.0]` range, return the specified `RDSamplerState.border_color`.
  const SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER = 3

  ## Sample with mirrored repeating enabled, but only once. When sampling in the `[-1.0, 0.0]` range, return a mirrored version of the sampler. When sampling outside the `[-1.0, 1.0]` range, return the color of the last pixel on the edge.
  const SAMPLER_REPEAT_MODE_MIRROR_CLAMP_TO_EDGE = 4

  ## Represents the size of the `SamplerRepeatMode` enum.
  const SAMPLER_REPEAT_MODE_MAX = 5

  ## Return a floating-point transparent black color when sampling outside the `[0.0, 1.0]` range. Only effective if the sampler repeat mode is `SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER`.
  const SAMPLER_BORDER_COLOR_FLOAT_TRANSPARENT_BLACK = 0

  ## Return an integer transparent black color when sampling outside the `[0.0, 1.0]` range. Only effective if the sampler repeat mode is `SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER`.
  const SAMPLER_BORDER_COLOR_INT_TRANSPARENT_BLACK = 1

  ## Return a floating-point opaque black color when sampling outside the `[0.0, 1.0]` range. Only effective if the sampler repeat mode is `SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER`.
  const SAMPLER_BORDER_COLOR_FLOAT_OPAQUE_BLACK = 2

  ## Return an integer opaque black color when sampling outside the `[0.0, 1.0]` range. Only effective if the sampler repeat mode is `SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER`.
  const SAMPLER_BORDER_COLOR_INT_OPAQUE_BLACK = 3

  ## Return a floating-point opaque white color when sampling outside the `[0.0, 1.0]` range. Only effective if the sampler repeat mode is `SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER`.
  const SAMPLER_BORDER_COLOR_FLOAT_OPAQUE_WHITE = 4

  ## Return an integer opaque white color when sampling outside the `[0.0, 1.0]` range. Only effective if the sampler repeat mode is `SAMPLER_REPEAT_MODE_CLAMP_TO_BORDER`.
  const SAMPLER_BORDER_COLOR_INT_OPAQUE_WHITE = 5

  ## Represents the size of the `SamplerBorderColor` enum.
  const SAMPLER_BORDER_COLOR_MAX = 6

  ## Vertex attribute addressing is a function of the vertex. This is used to specify the rate at which vertex attributes are pulled from buffers.
  const VERTEX_FREQUENCY_VERTEX = 0

  ## Vertex attribute addressing is a function of the instance index. This is used to specify the rate at which vertex attributes are pulled from buffers.
  const VERTEX_FREQUENCY_INSTANCE = 1

  ## Index buffer in 16-bit unsigned integer format. This limits the maximum index that can be specified to `65535`.
  const INDEX_BUFFER_FORMAT_UINT16 = 0

  ## Index buffer in 32-bit unsigned integer format. This limits the maximum index that can be specified to `4294967295`.
  const INDEX_BUFFER_FORMAT_UINT32 = 1
  ## Select storage buffer usage dispatch indirect in `StorageBufferUsage`. Compare against the named constant when interpreting the returned setting.
  const STORAGE_BUFFER_USAGE_DISPATCH_INDIRECT = 1

  ## Optionally, set this flag if you wish to use `buffer_get_device_address` functionality. You must first check the GPU supports it:
  const BUFFER_CREATION_DEVICE_ADDRESS_BIT = 1

  ## Set this flag so that it is created as storage. This is useful if Compute Shaders need access (for reading or writing) to the buffer, e.g. skeletal animations are processed in Compute Shaders which need access to vertex buffers, to be later consumed by vertex shaders as part of the regular rasterization pipeline.
  const BUFFER_CREATION_AS_STORAGE_BIT = 2

  ## Allows usage of this buffer as input data for an acceleration structure build operation. You must first check that the GPU supports it:
  const BUFFER_CREATION_ACCELERATION_STRUCTURE_BUILD_INPUT_READ_ONLY_BIT = 8

  ## Allows the acceleration structure to be updated after it has been built.
  const ACCELERATION_STRUCTURE_ALLOW_UPDATE_BIT = 1

  ## Allows the acceleration structure to be compacted to reduce memory usage after it has been built.
  const ACCELERATION_STRUCTURE_ALLOW_COMPACTION_BIT = 2

  ## Prioritizes ray traversal performance over build performance when building the acceleration structure.
  const ACCELERATION_STRUCTURE_PREFER_FAST_TRACE_BIT = 4

  ## Prioritizes build performance over ray traversal performance when building the acceleration structure.
  const ACCELERATION_STRUCTURE_PREFER_FAST_BUILD_BIT = 8

  ## Reduces the memory usage of the acceleration structure, potentially at the cost of reduced ray traversal performance.
  const ACCELERATION_STRUCTURE_LOW_MEMORY_BIT = 16

  ## An opaque geometry does not invoke the any hit shaders.
  const ACCELERATION_STRUCTURE_GEOMETRY_OPAQUE_BIT = 1

  ## This geometry only calls the any hit shader a single time for each primitive.
  const ACCELERATION_STRUCTURE_GEOMETRY_NO_DUPLICATE_ANY_HIT_INVOCATION_BIT = 2

  ## Disables triangle face culling for this instance during ray traversal.
  const ACCELERATION_STRUCTURE_INSTANCE_TRIANGLE_FACING_CULL_DISABLE_BIT = 1

  ## Flips the triangle facing direction for this instance during ray traversal.
  const ACCELERATION_STRUCTURE_INSTANCE_TRIANGLE_FLIP_FACING_BIT = 2

  ## Forces all geometries in this instance to be treated as opaque, preventing any hit shaders from being invoked.
  const ACCELERATION_STRUCTURE_INSTANCE_FORCE_OPAQUE_BIT = 4

  ## Forces all geometries in this instance to be treated as non-opaque, allowing any hit shaders to be invoked.
  const ACCELERATION_STRUCTURE_INSTANCE_FORCE_NO_OPAQUE_BIT = 8

  ## Sampler uniform.
  const UNIFORM_TYPE_SAMPLER = 0

  ## Sampler uniform with a texture.
  const UNIFORM_TYPE_SAMPLER_WITH_TEXTURE = 1

  ## Texture uniform.
  const UNIFORM_TYPE_TEXTURE = 2

  ## Image uniform.
  const UNIFORM_TYPE_IMAGE = 3

  ## Texture buffer uniform.
  const UNIFORM_TYPE_TEXTURE_BUFFER = 4

  ## Sampler uniform with a texture buffer.
  const UNIFORM_TYPE_SAMPLER_WITH_TEXTURE_BUFFER = 5

  ## Image buffer uniform.
  const UNIFORM_TYPE_IMAGE_BUFFER = 6

  ## Uniform buffer uniform.
  const UNIFORM_TYPE_UNIFORM_BUFFER = 7

  ## [url=https://vkguide.dev/docs/chapter-4/storage_buffers/]Storage buffer[/url] uniform.
  const UNIFORM_TYPE_STORAGE_BUFFER = 8

  ## Input attachment uniform.
  const UNIFORM_TYPE_INPUT_ATTACHMENT = 9

  ## Same as UNIFORM_TYPE_UNIFORM_BUFFER but for buffers created with BUFFER_CREATION_DYNAMIC_PERSISTENT_BIT.
  const UNIFORM_TYPE_UNIFORM_BUFFER_DYNAMIC = 10

  ## Same as UNIFORM_TYPE_STORAGE_BUFFER but for buffers created with BUFFER_CREATION_DYNAMIC_PERSISTENT_BIT.
  const UNIFORM_TYPE_STORAGE_BUFFER_DYNAMIC = 11

  ## Acceleration structure uniform.
  const UNIFORM_TYPE_ACCELERATION_STRUCTURE = 12

  ## Represents the size of the `UniformType` enum.
  const UNIFORM_TYPE_MAX = 13

  ## Point rendering primitive (with constant size, regardless of distance from camera).
  const RENDER_PRIMITIVE_POINTS = 0

  ## Line list rendering primitive. Lines are drawn separated from each other.
  const RENDER_PRIMITIVE_LINES = 1

  ## [url=https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#drawing-line-lists-with-adjacency]Line list rendering primitive with adjacency.[/url]
  const RENDER_PRIMITIVE_LINES_WITH_ADJACENCY = 2

  ## Line strip rendering primitive. Lines drawn are connected to the previous vertex.
  const RENDER_PRIMITIVE_LINESTRIPS = 3

  ## [url=https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#drawing-line-strips-with-adjacency]Line strip rendering primitive with adjacency.[/url]
  const RENDER_PRIMITIVE_LINESTRIPS_WITH_ADJACENCY = 4

  ## Triangle list rendering primitive. Triangles are drawn separated from each other.
  const RENDER_PRIMITIVE_TRIANGLES = 5

  ## [url=https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#drawing-triangle-lists-with-adjacency]Triangle list rendering primitive with adjacency.[/url]
  const RENDER_PRIMITIVE_TRIANGLES_WITH_ADJACENCY = 6

  ## Triangle strip rendering primitive. Triangles drawn are connected to the previous triangle.
  const RENDER_PRIMITIVE_TRIANGLE_STRIPS = 7

  ## [url=https://registry.khronos.org/vulkan/specs/1.3-extensions/html/vkspec.html#drawing-triangle-strips-with-adjacency]Triangle strip rendering primitive with adjacency.[/url]
  const RENDER_PRIMITIVE_TRIANGLE_STRIPS_WITH_AJACENCY = 8

  ## Triangle strip rendering primitive with primitive restart enabled. Triangles drawn are connected to the previous triangle, but a primitive restart index can be specified before drawing to create a second triangle strip after the specified index.
  const RENDER_PRIMITIVE_TRIANGLE_STRIPS_WITH_RESTART_INDEX = 9

  ## Tessellation patch rendering primitive. Only useful with tessellation shaders, which can be used to deform these patches.
  const RENDER_PRIMITIVE_TESSELATION_PATCH = 10

  ## Represents the size of the `RenderPrimitive` enum.
  const RENDER_PRIMITIVE_MAX = 11

  ## Do not use polygon front face or backface culling.
  const POLYGON_CULL_DISABLED = 0

  ## Use polygon frontface culling (faces pointing towards the camera are hidden).
  const POLYGON_CULL_FRONT = 1

  ## Use polygon backface culling (faces pointing away from the camera are hidden).
  const POLYGON_CULL_BACK = 2

  ## Clockwise winding order to determine which face of a polygon is its front face.
  const POLYGON_FRONT_FACE_CLOCKWISE = 0

  ## Counter-clockwise winding order to determine which face of a polygon is its front face.
  const POLYGON_FRONT_FACE_COUNTER_CLOCKWISE = 1

  ## Keep the current stencil value.
  const STENCIL_OP_KEEP = 0

  ## Set the stencil value to `0`.
  const STENCIL_OP_ZERO = 1

  ## Replace the existing stencil value with the new one.
  const STENCIL_OP_REPLACE = 2

  ## Increment the existing stencil value and clamp to the maximum representable unsigned value if reached. Stencil bits are considered as an unsigned integer.
  const STENCIL_OP_INCREMENT_AND_CLAMP = 3

  ## Decrement the existing stencil value and clamp to the minimum value if reached. Stencil bits are considered as an unsigned integer.
  const STENCIL_OP_DECREMENT_AND_CLAMP = 4

  ## Bitwise-invert the existing stencil value.
  const STENCIL_OP_INVERT = 5

  ## Increment the stencil value and wrap around to `0` if reaching the maximum representable unsigned. Stencil bits are considered as an unsigned integer.
  const STENCIL_OP_INCREMENT_AND_WRAP = 6

  ## Decrement the stencil value and wrap around to the maximum representable unsigned if reaching the minimum. Stencil bits are considered as an unsigned integer.
  const STENCIL_OP_DECREMENT_AND_WRAP = 7

  ## Represents the size of the `StencilOperation` enum.
  const STENCIL_OP_MAX = 8

  ## "Never" comparison (opposite of `COMPARE_OP_ALWAYS`).
  const COMPARE_OP_NEVER = 0

  ## "Less than" comparison.
  const COMPARE_OP_LESS = 1

  ## "Equal" comparison.
  const COMPARE_OP_EQUAL = 2

  ## "Less than or equal" comparison.
  const COMPARE_OP_LESS_OR_EQUAL = 3

  ## "Greater than" comparison.
  const COMPARE_OP_GREATER = 4

  ## "Not equal" comparison.
  const COMPARE_OP_NOT_EQUAL = 5

  ## "Greater than or equal" comparison.
  const COMPARE_OP_GREATER_OR_EQUAL = 6

  ## "Always" comparison (opposite of `COMPARE_OP_NEVER`).
  const COMPARE_OP_ALWAYS = 7

  ## Represents the size of the `CompareOperator` enum.
  const COMPARE_OP_MAX = 8

  ## Clear logic operation (result is always `0`). See also `LOGIC_OP_SET`.
  const LOGIC_OP_CLEAR = 0

  ## AND logic operation.
  const LOGIC_OP_AND = 1

  ## AND logic operation with the destination operand being inverted. See also `LOGIC_OP_AND_INVERTED`.
  const LOGIC_OP_AND_REVERSE = 2

  ## Copy logic operation (keeps the source value as-is). See also `LOGIC_OP_COPY_INVERTED` and `LOGIC_OP_NO_OP`.
  const LOGIC_OP_COPY = 3

  ## AND logic operation with the source operand being inverted. See also `LOGIC_OP_AND_REVERSE`.
  const LOGIC_OP_AND_INVERTED = 4

  ## No-op logic operation (keeps the destination value as-is). See also `LOGIC_OP_COPY`.
  const LOGIC_OP_NO_OP = 5

  ## Exclusive or (XOR) logic operation.
  const LOGIC_OP_XOR = 6

  ## OR logic operation.
  const LOGIC_OP_OR = 7

  ## Not-OR (NOR) logic operation.
  const LOGIC_OP_NOR = 8

  ## Not-XOR (XNOR) logic operation.
  const LOGIC_OP_EQUIVALENT = 9

  ## Invert logic operation.
  const LOGIC_OP_INVERT = 10

  ## OR logic operation with the destination operand being inverted. See also `LOGIC_OP_OR_REVERSE`.
  const LOGIC_OP_OR_REVERSE = 11

  ## NOT logic operation (inverts the value). See also `LOGIC_OP_COPY`.
  const LOGIC_OP_COPY_INVERTED = 12

  ## OR logic operation with the source operand being inverted. See also `LOGIC_OP_OR_REVERSE`.
  const LOGIC_OP_OR_INVERTED = 13

  ## Not-AND (NAND) logic operation.
  const LOGIC_OP_NAND = 14

  ## SET logic operation (result is always `1`). See also `LOGIC_OP_CLEAR`.
  const LOGIC_OP_SET = 15

  ## Represents the size of the `LogicOperation` enum.
  const LOGIC_OP_MAX = 16

  ## Constant `0.0` blend factor.
  const BLEND_FACTOR_ZERO = 0

  ## Constant `1.0` blend factor.
  const BLEND_FACTOR_ONE = 1

  ## Color blend factor is `source color`. Alpha blend factor is `source alpha`.
  const BLEND_FACTOR_SRC_COLOR = 2

  ## Color blend factor is `1.0 - source color`. Alpha blend factor is `1.0 - source alpha`.
  const BLEND_FACTOR_ONE_MINUS_SRC_COLOR = 3

  ## Color blend factor is `destination color`. Alpha blend factor is `destination alpha`.
  const BLEND_FACTOR_DST_COLOR = 4

  ## Color blend factor is `1.0 - destination color`. Alpha blend factor is `1.0 - destination alpha`.
  const BLEND_FACTOR_ONE_MINUS_DST_COLOR = 5

  ## Color and alpha blend factor is `source alpha`.
  const BLEND_FACTOR_SRC_ALPHA = 6

  ## Color and alpha blend factor is `1.0 - source alpha`.
  const BLEND_FACTOR_ONE_MINUS_SRC_ALPHA = 7

  ## Color and alpha blend factor is `destination alpha`.
  const BLEND_FACTOR_DST_ALPHA = 8

  ## Color and alpha blend factor is `1.0 - destination alpha`.
  const BLEND_FACTOR_ONE_MINUS_DST_ALPHA = 9

  ## Color blend factor is `blend constant color`. Alpha blend factor is `blend constant alpha` (see `draw_list_set_blend_constants`).
  const BLEND_FACTOR_CONSTANT_COLOR = 10

  ## Color blend factor is `1.0 - blend constant color`. Alpha blend factor is `1.0 - blend constant alpha` (see `draw_list_set_blend_constants`).
  const BLEND_FACTOR_ONE_MINUS_CONSTANT_COLOR = 11

  ## Color and alpha blend factor is `blend constant alpha` (see `draw_list_set_blend_constants`).
  const BLEND_FACTOR_CONSTANT_ALPHA = 12

  ## Color and alpha blend factor is `1.0 - blend constant alpha` (see `draw_list_set_blend_constants`).
  const BLEND_FACTOR_ONE_MINUS_CONSTANT_ALPHA = 13

  ## Color blend factor is `min(source alpha, 1.0 - destination alpha)`. Alpha blend factor is `1.0`.
  const BLEND_FACTOR_SRC_ALPHA_SATURATE = 14

  ## Color blend factor is `second source color`. Alpha blend factor is `second source alpha`. Only relevant for dual-source blending.
  const BLEND_FACTOR_SRC1_COLOR = 15

  ## Color blend factor is `1.0 - second source color`. Alpha blend factor is `1.0 - second source alpha`. Only relevant for dual-source blending.
  const BLEND_FACTOR_ONE_MINUS_SRC1_COLOR = 16

  ## Color and alpha blend factor is `second source alpha`. Only relevant for dual-source blending.
  const BLEND_FACTOR_SRC1_ALPHA = 17

  ## Color and alpha blend factor is `1.0 - second source alpha`. Only relevant for dual-source blending.
  const BLEND_FACTOR_ONE_MINUS_SRC1_ALPHA = 18

  ## Represents the size of the `BlendFactor` enum.
  const BLEND_FACTOR_MAX = 19

  ## Additive blending operation (`source + destination`).
  const BLEND_OP_ADD = 0

  ## Subtractive blending operation (`source - destination`).
  const BLEND_OP_SUBTRACT = 1

  ## Reverse subtractive blending operation (`destination - source`).
  const BLEND_OP_REVERSE_SUBTRACT = 2

  ## Minimum blending operation (keep the lowest value of the two).
  const BLEND_OP_MINIMUM = 3

  ## Maximum blending operation (keep the highest value of the two).
  const BLEND_OP_MAXIMUM = 4

  ## Represents the size of the `BlendOperation` enum.
  const BLEND_OP_MAX = 5

  ## Allows dynamically changing the width of rendering lines.
  const DYNAMIC_STATE_LINE_WIDTH = 1

  ## Allows dynamically changing the depth bias.
  const DYNAMIC_STATE_DEPTH_BIAS = 2
  ## Select dynamic state blend constants in `PipelineDynamicStateFlags`. Compare against the named constant when interpreting the returned setting.
  const DYNAMIC_STATE_BLEND_CONSTANTS = 4
  ## Select dynamic state depth bounds in `PipelineDynamicStateFlags`. Compare against the named constant when interpreting the returned setting.
  const DYNAMIC_STATE_DEPTH_BOUNDS = 8
  ## Select dynamic state stencil compare mask in `PipelineDynamicStateFlags`. Compare against the named constant when interpreting the returned setting.
  const DYNAMIC_STATE_STENCIL_COMPARE_MASK = 16
  ## Select dynamic state stencil write mask in `PipelineDynamicStateFlags`. Compare against the named constant when interpreting the returned setting.
  const DYNAMIC_STATE_STENCIL_WRITE_MASK = 32
  ## Select dynamic state stencil reference in `PipelineDynamicStateFlags`. Compare against the named constant when interpreting the returned setting.
  const DYNAMIC_STATE_STENCIL_REFERENCE = 64

  ## Load the previous contents of the framebuffer.
  const INITIAL_ACTION_LOAD = 0

  ## Clear the whole framebuffer or its specified region.
  const INITIAL_ACTION_CLEAR = 1

  ## Ignore the previous contents of the framebuffer. This is the fastest option if you'll overwrite all of the pixels and don't need to read any of them.
  const INITIAL_ACTION_DISCARD = 2

  ## Represents the size of the `InitialAction` enum.
  const INITIAL_ACTION_MAX = 3
  ## Select initial action clear region in `InitialAction`. Compare against the named constant when interpreting the returned setting.
  const INITIAL_ACTION_CLEAR_REGION = 1
  ## Select initial action clear region continue in `InitialAction`. Compare against the named constant when interpreting the returned setting.
  const INITIAL_ACTION_CLEAR_REGION_CONTINUE = 1
  ## Select initial action keep in `InitialAction`. Compare against the named constant when interpreting the returned setting.
  const INITIAL_ACTION_KEEP = 0
  ## Select initial action drop in `InitialAction`. Compare against the named constant when interpreting the returned setting.
  const INITIAL_ACTION_DROP = 2
  ## Select initial action continue in `InitialAction`. Compare against the named constant when interpreting the returned setting.
  const INITIAL_ACTION_CONTINUE = 0

  ## Store the result of the draw list in the framebuffer. This is generally what you want to do.
  const FINAL_ACTION_STORE = 0

  ## Discard the contents of the framebuffer. This is the fastest option if you don't need to use the results of the draw list.
  const FINAL_ACTION_DISCARD = 1

  ## Represents the size of the `FinalAction` enum.
  const FINAL_ACTION_MAX = 2
  ## Select final action read in `FinalAction`. Compare against the named constant when interpreting the returned setting.
  const FINAL_ACTION_READ = 0
  ## Select final action continue in `FinalAction`. Compare against the named constant when interpreting the returned setting.
  const FINAL_ACTION_CONTINUE = 0

  ## Vertex shader stage. This can be used to manipulate vertices from a shader (but not create new vertices).
  const SHADER_STAGE_VERTEX = 0

  ## Fragment shader stage (called "pixel shader" in Direct3D). This can be used to manipulate pixels from a shader.
  const SHADER_STAGE_FRAGMENT = 1

  ## Tessellation control shader stage. This can be used to create additional geometry from a shader.
  const SHADER_STAGE_TESSELATION_CONTROL = 2

  ## Tessellation evaluation shader stage. This can be used to create additional geometry from a shader.
  const SHADER_STAGE_TESSELATION_EVALUATION = 3

  ## Compute shader stage. This can be used to run arbitrary computing tasks in a shader, performing them on the GPU instead of the CPU.
  const SHADER_STAGE_COMPUTE = 4

  ## Ray generation shader stage. This can be used to generate primary rays.
  const SHADER_STAGE_RAYGEN = 5

  ## Any hit shader stage. Invoked when ray intersections are not opaque. This can be used to specify what happens when a ray hits any of the geometry in the scene.
  const SHADER_STAGE_ANY_HIT = 6

  ## Closest hit shader stage. This can be used to specify what happens when a ray hits the closest geometry in the scene.
  const SHADER_STAGE_CLOSEST_HIT = 7

  ## Miss shader stage. This can be used to specify what happens if a ray does not hit anything in the scene.
  const SHADER_STAGE_MISS = 8

  ## Intersection shader stage. The intersection shader for triangles is built-in. This can be used to compute ray intersections with primitives that are not triangles.
  const SHADER_STAGE_INTERSECTION = 9

  ## Represents the size of the `ShaderStage` enum.
  const SHADER_STAGE_MAX = 10

  ## Vertex shader stage bit (see also `SHADER_STAGE_VERTEX`).
  const SHADER_STAGE_VERTEX_BIT = 1

  ## Fragment shader stage bit (see also `SHADER_STAGE_FRAGMENT`).
  const SHADER_STAGE_FRAGMENT_BIT = 2

  ## Tessellation control shader stage bit (see also `SHADER_STAGE_TESSELATION_CONTROL`).
  const SHADER_STAGE_TESSELATION_CONTROL_BIT = 4

  ## Tessellation evaluation shader stage bit (see also `SHADER_STAGE_TESSELATION_EVALUATION`).
  const SHADER_STAGE_TESSELATION_EVALUATION_BIT = 8

  ## Compute shader stage bit (see also `SHADER_STAGE_COMPUTE`).
  const SHADER_STAGE_COMPUTE_BIT = 16

  ## Ray generation shader stage bit (see also `SHADER_STAGE_RAYGEN`).
  const SHADER_STAGE_RAYGEN_BIT = 32

  ## Any hit shader stage bit (see also `SHADER_STAGE_ANY_HIT`).
  const SHADER_STAGE_ANY_HIT_BIT = 64

  ## Closest hit shader stage bit (see also `SHADER_STAGE_CLOSEST_HIT`).
  const SHADER_STAGE_CLOSEST_HIT_BIT = 128

  ## Miss shader stage bit (see also `SHADER_STAGE_MISS`).
  const SHADER_STAGE_MISS_BIT = 256

  ## Intersection shader stage bit (see also `SHADER_STAGE_INTERSECTION`).
  const SHADER_STAGE_INTERSECTION_BIT = 512

  ## Khronos' GLSL shading language (used natively by OpenGL and Vulkan). This is the language used for core Godot shaders.
  const SHADER_LANGUAGE_GLSL = 0

  ## Microsoft's High-Level Shading Language (used natively by Direct3D, but can also be used in Vulkan).
  const SHADER_LANGUAGE_HLSL = 1

  ## Boolean specialization constant.
  const PIPELINE_SPECIALIZATION_CONSTANT_TYPE_BOOL = 0

  ## Integer specialization constant.
  const PIPELINE_SPECIALIZATION_CONSTANT_TYPE_INT = 1

  ## Floating-point specialization constant.
  const PIPELINE_SPECIALIZATION_CONSTANT_TYPE_FLOAT = 2

  ## Support for MetalFX spatial upscaling.
  const SUPPORTS_METALFX_SPATIAL = 3

  ## Support for MetalFX temporal upscaling.
  const SUPPORTS_METALFX_TEMPORAL = 4

  ## Features support for buffer device address extension.
  const SUPPORTS_BUFFER_DEVICE_ADDRESS = 6

  ## Support for 32-bit image atomic operations.
  const SUPPORTS_IMAGE_ATOMIC_32_BIT = 7

  ## Support for ray query extension.
  const SUPPORTS_RAY_QUERY = 11

  ## Support for raytracing pipeline extension.
  const SUPPORTS_RAYTRACING_PIPELINE = 12

  ## Support for high dynamic range (HDR) output.
  const SUPPORTS_HDR_OUTPUT = 13

  ## Support for rasterization rate maps. The current implementation targets Metal on Apple platforms. This allows for foveated rendering, which is used by the visionOS XR module.
  const SUPPORTS_RASTERIZATION_RATE_MAP = 14

  ## Maximum number of uniform sets that can be bound at a given time.
  const LIMIT_MAX_BOUND_UNIFORM_SETS = 0

  ## Maximum number of color framebuffer attachments that can be used at a given time.
  const LIMIT_MAX_FRAMEBUFFER_COLOR_ATTACHMENTS = 1

  ## Maximum number of textures that can be used per uniform set.
  const LIMIT_MAX_TEXTURES_PER_UNIFORM_SET = 2

  ## Maximum number of samplers that can be used per uniform set.
  const LIMIT_MAX_SAMPLERS_PER_UNIFORM_SET = 3

  ## Maximum number of [url=https://vkguide.dev/docs/chapter-4/storage_buffers/]storage buffers[/url] per uniform set.
  const LIMIT_MAX_STORAGE_BUFFERS_PER_UNIFORM_SET = 4

  ## Maximum number of storage images per uniform set.
  const LIMIT_MAX_STORAGE_IMAGES_PER_UNIFORM_SET = 5

  ## Maximum number of uniform buffers per uniform set.
  const LIMIT_MAX_UNIFORM_BUFFERS_PER_UNIFORM_SET = 6

  ## Maximum index for an indexed draw command.
  const LIMIT_MAX_DRAW_INDEXED_INDEX = 7

  ## Maximum height of a framebuffer (in pixels).
  const LIMIT_MAX_FRAMEBUFFER_HEIGHT = 8

  ## Maximum width of a framebuffer (in pixels).
  const LIMIT_MAX_FRAMEBUFFER_WIDTH = 9

  ## Maximum number of texture array layers.
  const LIMIT_MAX_TEXTURE_ARRAY_LAYERS = 10

  ## Maximum supported 1-dimensional texture size (in pixels on a single axis).
  const LIMIT_MAX_TEXTURE_SIZE_1D = 11

  ## Maximum supported 2-dimensional texture size (in pixels on a single axis).
  const LIMIT_MAX_TEXTURE_SIZE_2D = 12

  ## Maximum supported 3-dimensional texture size (in pixels on a single axis).
  const LIMIT_MAX_TEXTURE_SIZE_3D = 13

  ## Maximum supported cubemap texture size (in pixels on a single axis of a single face).
  const LIMIT_MAX_TEXTURE_SIZE_CUBE = 14

  ## Maximum number of textures per shader stage.
  const LIMIT_MAX_TEXTURES_PER_SHADER_STAGE = 15

  ## Maximum number of samplers per shader stage.
  const LIMIT_MAX_SAMPLERS_PER_SHADER_STAGE = 16

  ## Maximum number of [url=https://vkguide.dev/docs/chapter-4/storage_buffers/]storage buffers[/url] per shader stage.
  const LIMIT_MAX_STORAGE_BUFFERS_PER_SHADER_STAGE = 17

  ## Maximum number of storage images per shader stage.
  const LIMIT_MAX_STORAGE_IMAGES_PER_SHADER_STAGE = 18

  ## Maximum number of uniform buffers per uniform set.
  const LIMIT_MAX_UNIFORM_BUFFERS_PER_SHADER_STAGE = 19

  ## Maximum size of a push constant. A lot of devices are limited to 128 bytes, so try to avoid exceeding 128 bytes in push constants to ensure compatibility even if your GPU is reporting a higher value.
  const LIMIT_MAX_PUSH_CONSTANT_SIZE = 20

  ## Maximum size of a uniform buffer.
  const LIMIT_MAX_UNIFORM_BUFFER_SIZE = 21

  ## Maximum vertex input attribute offset.
  const LIMIT_MAX_VERTEX_INPUT_ATTRIBUTE_OFFSET = 22

  ## Maximum number of vertex input attributes.
  const LIMIT_MAX_VERTEX_INPUT_ATTRIBUTES = 23

  ## Maximum number of vertex input bindings.
  const LIMIT_MAX_VERTEX_INPUT_BINDINGS = 24

  ## Maximum vertex input binding stride.
  const LIMIT_MAX_VERTEX_INPUT_BINDING_STRIDE = 25

  ## Minimum uniform buffer offset alignment.
  const LIMIT_MIN_UNIFORM_BUFFER_OFFSET_ALIGNMENT = 26

  ## Maximum shared memory size for compute shaders.
  const LIMIT_MAX_COMPUTE_SHARED_MEMORY_SIZE = 27

  ## Maximum number of workgroups for compute shaders on the X axis.
  const LIMIT_MAX_COMPUTE_WORKGROUP_COUNT_X = 28

  ## Maximum number of workgroups for compute shaders on the Y axis.
  const LIMIT_MAX_COMPUTE_WORKGROUP_COUNT_Y = 29

  ## Maximum number of workgroups for compute shaders on the Z axis.
  const LIMIT_MAX_COMPUTE_WORKGROUP_COUNT_Z = 30

  ## Maximum number of workgroup invocations for compute shaders.
  const LIMIT_MAX_COMPUTE_WORKGROUP_INVOCATIONS = 31

  ## Maximum workgroup size for compute shaders on the X axis.
  const LIMIT_MAX_COMPUTE_WORKGROUP_SIZE_X = 32

  ## Maximum workgroup size for compute shaders on the Y axis.
  const LIMIT_MAX_COMPUTE_WORKGROUP_SIZE_Y = 33

  ## Maximum workgroup size for compute shaders on the Z axis.
  const LIMIT_MAX_COMPUTE_WORKGROUP_SIZE_Z = 34

  ## Maximum viewport width (in pixels).
  const LIMIT_MAX_VIEWPORT_DIMENSIONS_X = 35

  ## Maximum viewport height (in pixels).
  const LIMIT_MAX_VIEWPORT_DIMENSIONS_Y = 36

  ## Returns the smallest value for [member ProjectSettings.rendering/scaling_3d/scale] when using the MetalFX temporal upscaler.
  const LIMIT_METALFX_TEMPORAL_SCALER_MIN_SCALE = 46

  ## Returns the largest value for [member ProjectSettings.rendering/scaling_3d/scale] when using the MetalFX temporal upscaler.
  const LIMIT_METALFX_TEMPORAL_SCALER_MAX_SCALE = 47

  ## Memory taken by textures.
  const MEMORY_TEXTURES = 0

  ## Memory taken by buffers.
  const MEMORY_BUFFERS = 1

  ## Total memory taken. This is greater than the sum of `MEMORY_TEXTURES` and `MEMORY_BUFFERS`, as it also includes miscellaneous memory usage.
  const MEMORY_TOTAL = 2

  ## Returned by functions that return an ID if a value is invalid.
  const INVALID_ID = -1

  ## Returned by functions that return a format ID if a value is invalid.
  const INVALID_FORMAT_ID = -1

  ## No breadcrumb marker will be added.
  const NONE = 0

  ## During a GPU crash in dev or debug mode, Godot's error message will include `"REFLECTION_PROBES"` for added context as to when the crash occurred.
  const REFLECTION_PROBES = 65536

  ## During a GPU crash in dev or debug mode, Godot's error message will include `"SKY_PASS"` for added context as to when the crash occurred.
  const SKY_PASS = 131072

  ## During a GPU crash in dev or debug mode, Godot's error message will include `"LIGHTMAPPER_PASS"` for added context as to when the crash occurred.
  const LIGHTMAPPER_PASS = 196608

  ## During a GPU crash in dev or debug mode, Godot's error message will include `"SHADOW_PASS_DIRECTIONAL"` for added context as to when the crash occurred.
  const SHADOW_PASS_DIRECTIONAL = 262144

  ## During a GPU crash in dev or debug mode, Godot's error message will include `"SHADOW_PASS_CUBE"` for added context as to when the crash occurred.
  const SHADOW_PASS_CUBE = 327680

  ## During a GPU crash in dev or debug mode, Godot's error message will include `"OPAQUE_PASS"` for added context as to when the crash occurred.
  const OPAQUE_PASS = 393216

  ## During a GPU crash in dev or debug mode, Godot's error message will include `"ALPHA_PASS"` for added context as to when the crash occurred.
  const ALPHA_PASS = 458752

  ## During a GPU crash in dev or debug mode, Godot's error message will include `"TRANSPARENT_PASS"` for added context as to when the crash occurred.
  const TRANSPARENT_PASS = 524288

  ## During a GPU crash in dev or debug mode, Godot's error message will include `"POST_PROCESSING_PASS"` for added context as to when the crash occurred.
  const POST_PROCESSING_PASS = 589824

  ## During a GPU crash in dev or debug mode, Godot's error message will include `"BLIT_PASS"` for added context as to when the crash occurred.
  const BLIT_PASS = 655360

  ## During a GPU crash in dev or debug mode, Godot's error message will include `"UI_PASS"` for added context as to when the crash occurred.
  const UI_PASS = 720896

  ## During a GPU crash in dev or debug mode, Godot's error message will include `"DEBUG_PASS"` for added context as to when the crash occurred.
  const DEBUG_PASS = 786432

  ## Do not clear or ignore any attachments.
  const DRAW_DEFAULT_ALL = 0

  ## Clear the first color attachment.
  const DRAW_CLEAR_COLOR_0 = 1

  ## Clear the second color attachment.
  const DRAW_CLEAR_COLOR_1 = 2

  ## Clear the third color attachment.
  const DRAW_CLEAR_COLOR_2 = 4

  ## Clear the fourth color attachment.
  const DRAW_CLEAR_COLOR_3 = 8

  ## Clear the fifth color attachment.
  const DRAW_CLEAR_COLOR_4 = 16

  ## Clear the sixth color attachment.
  const DRAW_CLEAR_COLOR_5 = 32

  ## Clear the seventh color attachment.
  const DRAW_CLEAR_COLOR_6 = 64

  ## Clear the eighth color attachment.
  const DRAW_CLEAR_COLOR_7 = 128

  ## Mask for clearing all color attachments.
  const DRAW_CLEAR_COLOR_MASK = 255

  ## Clear all color attachments.
  const DRAW_CLEAR_COLOR_ALL = 255

  ## Ignore the previous contents of the first color attachment.
  const DRAW_IGNORE_COLOR_0 = 256

  ## Ignore the previous contents of the second color attachment.
  const DRAW_IGNORE_COLOR_1 = 512

  ## Ignore the previous contents of the third color attachment.
  const DRAW_IGNORE_COLOR_2 = 1024

  ## Ignore the previous contents of the fourth color attachment.
  const DRAW_IGNORE_COLOR_3 = 2048

  ## Ignore the previous contents of the fifth color attachment.
  const DRAW_IGNORE_COLOR_4 = 4096

  ## Ignore the previous contents of the sixth color attachment.
  const DRAW_IGNORE_COLOR_5 = 8192

  ## Ignore the previous contents of the seventh color attachment.
  const DRAW_IGNORE_COLOR_6 = 16384

  ## Ignore the previous contents of the eighth color attachment.
  const DRAW_IGNORE_COLOR_7 = 32768

  ## Mask for ignoring all the previous contents of the color attachments.
  const DRAW_IGNORE_COLOR_MASK = 65280

  ## Ignore the previous contents of all color attachments.
  const DRAW_IGNORE_COLOR_ALL = 65280

  ## Clear the depth attachment.
  const DRAW_CLEAR_DEPTH = 65536

  ## Ignore the previous contents of the depth attachment.
  const DRAW_IGNORE_DEPTH = 131072

  ## Clear the stencil attachment.
  const DRAW_CLEAR_STENCIL = 262144

  ## Ignore the previous contents of the stencil attachment.
  const DRAW_IGNORE_STENCIL = 524288

  ## Clear all attachments.
  const DRAW_CLEAR_ALL = 327935

  ## Ignore the previous contents of all attachments.
  const DRAW_IGNORE_ALL = 720640
