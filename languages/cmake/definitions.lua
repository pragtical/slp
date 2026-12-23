return {
  ["operators"] = {},
  ["version"] = 1,
  ["language"] = "CMake",
  ["files"] = {
    "%.cmake$",
    "%.cmake%.in$",
    "/CMakeLists%.txt$",
    "^CMakeLists%.txt$",
    "/CMakeLists%.txt%.in$",
    "^CMakeLists%.txt%.in$",
  },
  ["words"] = {
    ["keyword"] = "if elseif else endif foreach endforeach function endfunction macro endmacro while endwhile return break continue",
    ["literal"] = "ON OFF TRUE FALSE",
    ["variable"] = "CMAKE_CURRENT_SOURCE_DIR CMAKE_CURRENT_BINARY_DIR CMAKE_SOURCE_DIR CMAKE_BINARY_DIR CMAKE_BUILD_TYPE PROJECT_NAME",
  },
}
