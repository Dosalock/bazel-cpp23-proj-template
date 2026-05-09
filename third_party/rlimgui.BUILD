load("@rules_cc//cc:defs.bzl", "cc_library")

cc_library(
    name = "rlimgui",
    srcs = ["rlImGui.cpp"],
    hdrs = glob([
        "*.h",
        "extras/**/*.h", # This picks up IconsFontAwesome6.h
    ]),
    includes = ["."],
    defines = ["IsTextureValid=IsTextureReady"],
    deps = [
        "@imgui//:imgui",
        "@raylib//:raylib",
    ],
    visibility = ["//visibility:public"],
)