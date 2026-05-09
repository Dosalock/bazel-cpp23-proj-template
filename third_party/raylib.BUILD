load("@rules_cc//cc:defs.bzl", "cc_library")

cc_library(
    name = "raylib",
    srcs = [
        "src/raudio.c",
        "src/rcore.c",
        "src/rmodels.c",
        "src/rshapes.c",
        "src/rtext.c",
        "src/rtextures.c",
        "src/utils.c",
        "src/rglfw.c",
    ],
    hdrs = glob([
        "src/**/*.h",
        "src/platforms/*.c",
        "src/external/*.c",
        "src/external/glfw/**/*.c",
    ]),
    includes = ["src", "src/external/glfw/include", "src/external/glfw/src"],
    defines = ["PLATFORM_DESKTOP", "_GNU_SOURCE"],
    linkopts = select({
        "@platforms//os:linux": ["-lGL", "-lm", "-lpthread", "-ldl", "-lrt", "-lX11", "-lXrandr", "-lXinerama", "-lXi", "-lXcursor"],
        "@platforms//os:windows": ["-luser32", "-lgdi32", "-lwinmm", "-lshell32"],
        "@platforms//os:macos": ["-framework OpenGL", "-framework Cocoa", "-framework IOKit", "-framework CoreAudio", "-framework CoreVideo"],
        "//conditions:default": [],
    }),
    visibility = ["//visibility:public"],
)