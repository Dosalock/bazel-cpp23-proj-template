load("@rules_cc//cc:defs.bzl", "cc_library")

cc_library(
    name = "entt",
    hdrs = glob([
        "**/*.hpp",
        "**/*.h",
    ]),
    includes = ["single_include", "src", "include", "."],
    visibility = ["//visibility:public"],
)