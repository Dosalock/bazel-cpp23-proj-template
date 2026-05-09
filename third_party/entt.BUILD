load("@rules_cc//cc:defs.bzl", "cc_library")

cc_library(
    name = "entt",
    hdrs = glob([
        "**/*.hpp",
        "**/*.h",
    ]),
    includes = ["src", "include", "."], 
    visibility = ["//visibility:public"],
)