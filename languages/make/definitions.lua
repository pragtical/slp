return {
  ["operators"] = {},
  ["sigils"] = { "$" },
  ["version"] = 1,
  ["language"] = "Makefile",
  ["files"] = { "/Makefile$", "/makefile$", "%.mk$" },
  ["words"] = {
    ["directive"] = "include define endef ifdef ifndef ifeq ifneq else endif export unexport override private vpath",
    ["target"] = ".PHONY .DEFAULT .SUFFIXES .PRECIOUS .INTERMEDIATE .NOTPARALLEL .ONESHELL",
    ["variable"] = "CC CXX CFLAGS CXXFLAGS CPPFLAGS LDFLAGS LDLIBS AR RM MAKE SHELL CURDIR MAKEFLAGS",
  },
}
